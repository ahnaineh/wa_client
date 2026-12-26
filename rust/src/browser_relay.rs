//! How a call's sound and pictures leave a browser: through an `RTCPeerConnection`.
//!
//! WhatsApp's relays speak DTLS, SCTP and one data channel over UDP. A page has no UDP, but it
//! can have the browser build that stack. The relay takes part in no negotiation, so the answer
//! to the browser's offer is written here, from what WhatsApp's server says about the relay.
//! After the browser client of whatsapp-rust (github.com/oxidezap/client, MIT, © João Lucas).
use async_trait::async_trait;
use bytes::Bytes;
use futures::future::{Either, select};
use js_sys::{Reflect, Uint8Array};
use std::{io, net::SocketAddr, pin::pin, sync::Arc, time::Duration};
use wacore::voip::demux::{RelayPacketKind, classify_relay_packet};
use wacore::voip_control::transport::RelayDisconnectReason;
use wasm_bindgen::{JsCast, prelude::*};
use wasm_bindgen_futures::JsFuture;
use web_sys::{RtcDataChannel, RtcDataChannelState, RtcPeerConnection, RtcSdpType, RtcSessionDescriptionInit};
use whatsapp_rust::async_channel::{Receiver, Sender, bounded};
use whatsapp_rust::voip::{RelayEndpointParams, RelayResult, RelayTransport, RelayTransportError, RelayTransportEvent, RelayTransportFactory, RelayTransportProvider};
use whatsapp_rust::wacore;

/// The certificate every WhatsApp relay presents. A browser insists on knowing it beforehand.
const FINGERPRINT: &str = "F9:CA:0C:98:A3:CC:71:D6:42:CE:5A:E2:53:D2:15:20:D3:1B:BA:D8:57:A4:F0:AF:BE:0B:FB:F3:6B:0C:A0:68";
const PATIENCE: Duration = Duration::from_secs(12);
/// Unsent bytes above which sound and pictures are dropped. The engine drops pictures long before.
const STUCK: u32 = 512 * 1024;

type Connected = (Arc<dyn RelayTransport>, Receiver<RelayTransportEvent>);

fn failed(what: &str, why: &JsValue) -> RelayTransportError {
    let why = Reflect::get(why, &"message".into()).ok().and_then(|m| m.as_string()).unwrap_or_else(|| format!("{why:?}"));
    problem(format!("{what}: {why}"))
}

fn problem(text: String) -> RelayTransportError {
    RelayTransportError::adapter(io::Error::other(text))
}

/// Makes connections to relays. `fingerprint` is for tests.
pub struct BrowserRelays {
    pub fingerprint: Option<String>,
}

#[async_trait(?Send)]
impl RelayTransportProvider for BrowserRelays {
    async fn factory(&self, relay: &RelayEndpointParams) -> RelayResult<Arc<dyn RelayTransportFactory>> {
        if !Reflect::has(&js_sys::global(), &"RTCPeerConnection".into()).unwrap_or(false) {
            return Err(problem("this browser has no WebRTC, so it cannot make calls".into()));
        }
        Ok(Arc::new(Dialer { relay: relay.clone(), fingerprint: self.fingerprint.clone().unwrap_or_else(|| FINGERPRINT.into()) }))
    }
}

#[derive(Clone)]
struct Dialer {
    relay: RelayEndpointParams,
    fingerprint: String,
}

#[async_trait(?Send)]
impl RelayTransportFactory for Dialer {
    async fn connect(&self) -> RelayResult<Connected> {
        match select(pin!(self.dial()), pin!(gloo_timers::future::sleep(PATIENCE))).await {
            Either::Left((result, _)) => result,
            Either::Right(_) => Err(problem("the relay did not answer".into())),
        }
    }
}

impl Dialer {
    async fn dial(&self) -> RelayResult<Connected> {
        let config = web_sys::RtcConfiguration::new();
        config.set_ice_servers(&js_sys::Array::new());
        let connection = RtcPeerConnection::new_with_configuration(&config).map_err(|e| failed("WebRTC", &e))?;
        let options = web_sys::RtcDataChannelInit::new();
        options.set_negotiated(true);
        options.set_id(0);
        // Late sound is worthless, so nothing is sent twice or waited for.
        options.set_ordered(false);
        options.set_max_retransmits(0);
        let channel = connection.create_data_channel_with_data_channel_dict("pre-negotiated", &options);
        channel.set_binary_type(web_sys::RtcDataChannelType::Arraybuffer);

        let (events, received) = bounded(256);
        let (opened, open) = bounded(1);
        // From here on, dropping it closes the connection.
        let transport = Channel { _callbacks: Callbacks::new(&channel, events, opened), connection, channel, dialer: self.clone() };

        let connection = &transport.connection;
        let offer = JsFuture::from(connection.create_offer()).await.map_err(|e| failed("WebRTC offer", &e))?;
        let offer = Reflect::get(&offer, &"sdp".into()).ok().and_then(|sdp| sdp.as_string()).unwrap_or_default();
        let description = |kind, sdp: &str| {
            let description = RtcSessionDescriptionInit::new(kind);
            description.set_sdp(sdp);
            description
        };
        JsFuture::from(connection.set_local_description(&description(RtcSdpType::Offer, &offer))).await.map_err(|e| failed("WebRTC offer", &e))?;
        JsFuture::from(connection.set_remote_description(&description(RtcSdpType::Answer, &self.answer(&offer)))).await.map_err(|e| failed("WebRTC answer", &e))?;
        if !open.recv().await.unwrap_or(false) {
            return Err(problem("the relay closed the connection".into()));
        }
        Ok((Arc::new(transport), received))
    }

    /// What the relay would answer if it could.
    fn answer(&self, offer: &str) -> String {
        let (ip, port) = (self.relay.addr.ip(), self.relay.addr.port());
        let family = if self.relay.addr.is_ipv4() { "IP4" } else { "IP6" };
        let mid = offer.lines().find_map(|line| line.strip_prefix("a=mid:")).unwrap_or("0").trim();
        [
            "v=0",
            &format!("o=- 0 0 IN {family} {ip}"),
            "s=-",
            "t=0 0",
            &format!("a=group:BUNDLE {mid}"),
            &format!("m=application {port} UDP/DTLS/SCTP webrtc-datachannel"),
            &format!("c=IN {family} {ip}"),
            &format!("a=mid:{mid}"),
            "a=ice-lite",
            &format!("a=ice-ufrag:{}", self.relay.ice_ufrag),
            &format!("a=ice-pwd:{}", self.relay.ice_pwd),
            &format!("a=fingerprint:sha-256 {}", self.fingerprint),
            "a=setup:passive",
            "a=sctp-port:5000",
            "a=max-message-size:262144",
            &format!("a=candidate:1 1 udp 2130706431 {ip} {port} typ host"),
            "a=end-of-candidates",
            "",
        ]
        .join("\r\n")
    }
}

/// Kept alive as long as the browser may call them.
struct Callbacks {
    channel: RtcDataChannel,
    _message: Closure<dyn FnMut(web_sys::MessageEvent)>,
    _open: Closure<dyn FnMut()>,
    _close: Closure<dyn FnMut()>,
}

impl Callbacks {
    fn new(channel: &RtcDataChannel, events: Sender<RelayTransportEvent>, opened: Sender<bool>) -> Self {
        let on_open = Closure::<dyn FnMut()>::new({
            let opened = opened.clone();
            move || {
                let _ = opened.try_send(true);
            }
        });
        let on_close = Closure::<dyn FnMut()>::new({
            let events = events.clone();
            move || {
                let _ = opened.try_send(false);
                let _ = events.force_send(RelayTransportEvent::Disconnected(RelayDisconnectReason::Closed));
            }
        });
        let mut dropped = 0;
        let on_message = Closure::<dyn FnMut(_)>::new(move |event: web_sys::MessageEvent| {
            let packet = Bytes::from(Uint8Array::new(&event.data()).to_vec());
            // Losing one of these ends the call or freezes the picture; the oldest sound does not.
            let vital = matches!(classify_relay_packet(&packet), RelayPacketKind::Stun | RelayPacketKind::Rtcp);
            if dropped > 0 && events.try_send(RelayTransportEvent::InboundDropped(dropped)).is_ok() {
                dropped = 0;
            }
            let packet = RelayTransportEvent::PacketReceived(packet);
            if vital {
                dropped += u32::from(matches!(events.force_send(packet), Ok(Some(_))));
            } else {
                dropped += u32::from(events.try_send(packet).is_err());
            }
        });
        channel.set_onopen(Some(on_open.as_ref().unchecked_ref()));
        channel.set_onclose(Some(on_close.as_ref().unchecked_ref()));
        channel.set_onerror(Some(on_close.as_ref().unchecked_ref()));
        channel.set_onmessage(Some(on_message.as_ref().unchecked_ref()));
        Self { channel: channel.clone(), _message: on_message, _open: on_open, _close: on_close }
    }
}

impl Drop for Callbacks {
    fn drop(&mut self) {
        self.channel.set_onopen(None);
        self.channel.set_onclose(None);
        self.channel.set_onerror(None);
        self.channel.set_onmessage(None);
    }
}

struct Channel {
    _callbacks: Callbacks,
    connection: RtcPeerConnection,
    channel: RtcDataChannel,
    dialer: Dialer,
}

impl Drop for Channel {
    fn drop(&mut self) {
        // A connection that is only dropped lives on in the browser.
        self.close();
    }
}

impl Channel {
    fn close(&self) {
        self.channel.close();
        self.connection.close();
    }
}

#[async_trait(?Send)]
impl RelayTransport for Channel {
    async fn send(&self, data: Bytes) -> RelayResult<()> {
        if self.channel.ready_state() != RtcDataChannelState::Open {
            return Err(problem("the connection to the relay is closed".into()));
        }
        if self.channel.buffered_amount() > STUCK && matches!(classify_relay_packet(&data), RelayPacketKind::Rtp) {
            return Ok(());
        }
        self.channel.send_with_u8_array(&data).map_err(|e| failed("sending to the relay", &e))
    }

    fn send_backlog(&self) -> usize {
        self.channel.buffered_amount() as usize
    }

    async fn disconnect(&self) {
        self.close();
    }

    async fn reconnect(&self, addr: SocketAddr) -> RelayResult<Connected> {
        let mut dialer = self.dialer.clone();
        dialer.relay.addr = addr;
        dialer.connect().await
    }
}

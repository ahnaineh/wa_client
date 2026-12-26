use crate::api::error::{WaErrorKind, WaException};
use crate::api::events::WaEvent;
use crate::api::{business::Business, calls::Calls, channels::Channels, chats::Chats, communities::Communities, contacts::Contacts, groups::Groups, labels::Labels, messages::Messages, profile::Profile, status::StatusFeed};
use crate::calls::CallBook;
use crate::convert::*;
use crate::dispatch::{self, Listeners, Queue};
use crate::engine::{Engine, OneThread, spawn};
use crate::frb_generated::StreamSink;
use crate::storage;
use flutter_rust_bridge::frb;
use std::sync::{Arc, Mutex};
use std::time::Duration;
use whatsapp_rust::handshake::NoiseCertPolicy;
use whatsapp_rust::wacore::net::HttpClient;
use whatsapp_rust::wacore::store::DevicePropsOverride;
use whatsapp_rust::pair_code::PairCodeOptions;
use whatsapp_rust::{async_channel, prelude::*};

/// How a client behaves. Only `storage` is needed.
#[frb]
#[derive(Debug, Clone)]
pub struct WaConfig {
    /// Where the login lives: the path of a database file, or a name in a browser.
    /// One client at a time may use it.
    pub storage: String,
    /// What the phone shows in its list of linked devices. Set when linking.
    pub device_name: Option<String>,
    /// The icon in that list.
    #[frb(default = "DeviceKind.chrome")]
    pub device_kind: DeviceKind,
    /// What the phone sends after linking.
    #[frb(default = "HistoryAmount.recent")]
    pub history: HistoryAmount,
    /// Go online as soon as the client connects. Your phone stays quiet while you are online.
    #[frb(default = true)]
    pub appear_online: bool,
    /// Another server, for tests.
    pub test_server: Option<TestServer>,
}

#[derive(Debug, Clone)]
pub struct TestServer {
    pub url: String,
    /// Takes the place of `https:/` in every media address.
    pub media_url: Option<String>,
    /// The SHA-256 fingerprint of the certificate its call relays use, which browsers check.
    pub relay_fingerprint: Option<String>,
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum DeviceKind {
    Chrome,
    Firefox,
    Safari,
    Edge,
    Desktop,
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum HistoryAmount {
    /// The phone sends nothing.
    None,
    /// The latest chats.
    Recent,
    /// Everything the phone is willing to send, up to about a year.
    Full,
}

fn http(client: Arc<dyn HttpClient>, test_url: Option<String>) -> Arc<dyn HttpClient> {
    match test_url {
        Some(to) => Arc::new(crate::test_http::Redirected { client, to }),
        None => client,
    }
}

/// Your account, once linked.
#[frb(dart_metadata = ("freezed"))]
#[derive(Debug, Clone)]
pub struct Me {
    /// Your phone number, as in `123@s.whatsapp.net`.
    pub id: String,
    /// Your private id, as in `123@lid`, which groups use.
    pub lid: Option<String>,
    pub name: String,
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum LogLevel {
    Error,
    Warning,
    Info,
    Debug,
}

#[frb(dart_code = r#"
  @override
  String toString() => '${level.name} $source: $text';
"#)]
#[derive(Debug, Clone)]
pub struct LogLine {
    pub level: LogLevel,
    pub source: String,
    pub text: String,
}

struct Logger(Mutex<Option<OneThread<StreamSink<LogLine>>>>);
static LOGGER: Logger = Logger(Mutex::new(None));

impl log::Log for Logger {
    fn enabled(&self, _: &log::Metadata) -> bool {
        true
    }
    fn log(&self, record: &log::Record) {
        let level = match record.level() {
            log::Level::Error => LogLevel::Error,
            log::Level::Warn => LogLevel::Warning,
            log::Level::Info => LogLevel::Info,
            _ => LogLevel::Debug,
        };
        if let Some(sink) = &*self.0.lock().unwrap() {
            let _ = sink.add(LogLine { level, source: record.target().into(), text: record.args().to_string() });
        }
    }
    fn flush(&self) {}
}

/// What the client does inside, to find out why something fails. A second call replaces the first.
#[frb(sync)]
pub fn logs(level: LogLevel, lines: StreamSink<LogLine>) {
    *LOGGER.0.lock().unwrap() = Some(OneThread(lines));
    let _ = log::set_logger(&LOGGER);
    log::set_max_level(match level {
        LogLevel::Error => log::LevelFilter::Error,
        LogLevel::Warning => log::LevelFilter::Warn,
        LogLevel::Info => log::LevelFilter::Info,
        LogLevel::Debug => log::LevelFilter::Debug,
    });
}

// Async, because a browser cannot start the bridge's worker threads.
#[frb(init)]
pub async fn init() {
    #[cfg(target_arch = "wasm32")]
    crate::browser::install();
}

/// A WhatsApp account, linked to a phone like WhatsApp Web.
///
/// Open it, listen to [WaClient.events], then [WaClient.connect].
#[frb(opaque)]
pub struct WaClient {
    engine: Engine,
    // Taken by `connect`.
    bot: OneThread<Mutex<Option<Bot>>>,
    listeners: Arc<Listeners>,
    calls: Arc<CallBook>,
    stopped: async_channel::Receiver<()>,
    has_stopped: async_channel::Sender<()>,
    storage: storage::Storage,
    /// Closed when no more events will come.
    queue: async_channel::Sender<Arc<Event>>,
    /// Closed when all events were handled.
    handled: async_channel::Receiver<()>,
}

impl WaClient {
    /// Use [WhatsApp.open], which loads the engine first.
    pub async fn open(config: WaConfig) -> Result<WaClient, WaException> {
        let storage = storage::Storage::open(&config.storage).await?;
        let policy = if config.test_server.is_some() { NoiseCertPolicy::DangerSkipCertChainVerify } else { NoiseCertPolicy::Strict };
        let test = config.test_server;
        let (url, media_url) = (test.as_ref().map(|t| t.url.clone()), test.as_ref().and_then(|t| t.media_url.clone()));
        let builder = Bot::builder().with_backend(storage.store().await?);
        #[cfg(not(target_arch = "wasm32"))]
        let builder = {
            let mut transport = whatsapp_rust::transport::TokioWebSocketTransportFactory::new();
            if let Some(url) = url {
                transport = transport.with_url(url);
            }
            builder.with_transport_factory(transport).with_http_client_arc(http(Arc::new(whatsapp_rust::http::UreqHttpClient::new()), media_url))
        };
        #[cfg(target_arch = "wasm32")]
        let builder = builder
            .with_transport_factory(crate::browser::BrowserSocketFactory { url })
            .with_http_client_arc(http(Arc::new(crate::browser::Fetch), media_url))
            .with_runtime(crate::browser::BrowserRuntime);

        use wa::device_props::PlatformType;
        let mut device = DevicePropsOverride::new().with_platform_type(match config.device_kind {
            DeviceKind::Chrome => PlatformType::CHROME,
            DeviceKind::Firefox => PlatformType::FIREFOX,
            DeviceKind::Safari => PlatformType::SAFARI,
            DeviceKind::Edge => PlatformType::EDGE,
            DeviceKind::Desktop => PlatformType::DESKTOP,
        });
        if let Some(name) = config.device_name {
            device = device.with_os(name);
        }
        device.require_full_sync = Some(config.history == HistoryAmount::Full);

        let (queue, events) = async_channel::unbounded();
        let mut builder = builder.with_noise_cert_policy(policy).with_event_handler(Queue(queue.clone())).with_device_props(device);
        if config.history == HistoryAmount::None {
            builder = builder.skip_history_sync();
        }
        if !config.appear_online {
            builder = builder.with_presence_policy(whatsapp_rust::features::PresencePolicy::Manual);
        }
        let bot = builder.build().await?;
        let client = bot.client();
        #[cfg(target_arch = "wasm32")]
        client.set_relay_transport_provider(Arc::new(crate::browser_relay::BrowserRelays { fingerprint: test.and_then(|t| t.relay_fingerprint) }));
        let (listeners, calls) = (Arc::new(Listeners::default()), Arc::new(CallBook::default()));
        let (handling, handled) = async_channel::bounded(1);
        let events = dispatch::run(Arc::downgrade(&client), events, listeners.clone(), calls.clone(), storage.clone());
        spawn(async move {
            events.await;
            drop(handling);
        });
        let (has_stopped, stopped) = async_channel::bounded(1);
        Ok(WaClient { engine: Engine::new(client), bot: OneThread(Mutex::new(Some(bot))), listeners, calls, stopped, has_stopped, storage, queue, handled })
    }

    /// What happens, from now on. Listen before [WaClient.connect]; you may call this several times.
    #[frb(sync)]
    pub fn events(&self, events: StreamSink<WaEvent>) {
        self.listeners.add(events);
    }

    /// Connects, and stays connected until [WaClient.close], [WaClient.logout] or
    /// the phone unlinks this device. The outcome arrives as an event. Call it once; after
    /// [StoppedEvent], close this client and open a new one.
    ///
    /// Without a login it reports QR codes to scan; see also [WaClient.requestPairingCode].
    pub async fn connect(&self) -> Result<(), WaException> {
        let bot = self.bot.lock().unwrap().take();
        let Some(bot) = bot else {
            return Err(WaException::invalid("this client was already connected; open a new one after it stopped"));
        };
        let (listeners, done) = (self.listeners.clone(), self.has_stopped.clone());
        spawn(async move {
            let reason = bot.run().await;
            listeners.send(WaEvent::Stopped { reason: format!("{reason:?}") });
            let _ = done.try_send(());
        });
        Ok(())
    }

    /// Links with a code instead of a QR code: type it on the phone under
    /// "Linked devices" > "Link with phone number". Call it after [WaClient.connect].
    ///
    /// Returns the code to show, such as `ABCD1234`; [PairingCodeEvent] brings it too.
    /// `phoneNumber` may contain spaces, dashes and a plus. `code` is your own choice of eight
    /// letters and digits.
    pub async fn request_pairing_code(&self, phone_number: String, code: Option<String>) -> Result<String, WaException> {
        let digits: String = phone_number.chars().filter(|c| c.is_ascii_digit()).collect();
        self.engine.get()?.wait_for_socket_ready(Duration::from_secs(30)).await?;
        let options = PairCodeOptions { phone_number: digits, custom_code: code, ..Default::default() };
        Ok(self.engine.get()?.pair_with_code(options).await?)
    }

    /// Your account, or nothing before linking.
    #[frb(sync, getter)]
    pub fn me(&self) -> Option<Me> {
        let engine = self.engine.get().ok()?;
        Some(Me { id: plain(&engine.pn()?), lid: engine.lid().as_ref().map(plain), name: engine.push_name() })
    }

    /// Whether requests can be sent right now.
    #[frb(sync, getter)]
    pub fn is_connected(&self) -> bool {
        self.engine.get().is_ok_and(|engine| engine.is_logged_in())
    }

    /// Waits until the client is logged in and ready.
    pub async fn wait_until_connected(&self, timeout_seconds: u32) -> Result<(), WaException> {
        Ok(self.engine.get()?.wait_for_session_ready(Duration::from_secs(timeout_seconds.into())).await?)
    }

    /// Disconnects until [WaClient.resume], without a [DisconnectedEvent]. Use it when a mobile
    /// app goes to the background, unless a call is on.
    pub async fn pause(&self) {
        if let Ok(engine) = self.engine.get() {
            engine.pause().await;
        }
    }

    /// Connects again after [WaClient.pause].
    #[frb(sync)]
    pub fn resume(&self) {
        if let Ok(engine) = self.engine.get() {
            engine.resume();
        }
    }

    /// Drops the connection and makes a new one, for example after the network changed.
    pub async fn reconnect(&self) {
        if let Ok(engine) = self.engine.get() {
            engine.reconnect_immediately().await;
        }
    }

    /// Unlinks this device and stops the client. To link again, close it and open a new one;
    /// the same storage starts fresh.
    pub async fn logout(&self) -> Result<(), WaException> {
        let report = self.engine.get()?.logout().await;
        self.storage.forget().await?;
        self.let_go().await;
        match report.deregistration {
            DeregistrationOutcome::Failed { source } => Err(source.into()),
            DeregistrationOutcome::NotAttempted(_) => {
                Err(WaException { kind: WaErrorKind::NotConnected, message: "the login was deleted here, but the phone still lists this device".into(), code: None })
            }
            _ => Ok(()),
        }
    }

    /// Disconnects and saves everything. The login stays; open a new client to use it.
    pub async fn close(&self) -> Result<(), WaException> {
        let Ok(engine) = self.engine.get() else { return Ok(()) };
        let report = engine.shutdown().await;
        drop(engine);
        self.let_go().await;
        self.storage.close().await?;
        Ok(report.device?)
    }

    /// Waits until the client stopped and its last events were handled, and closes the database.
    async fn let_go(&self) {
        if self.bot.lock().unwrap().take().is_none() {
            let _ = self.stopped.recv().await;
            // For a second caller.
            let _ = self.has_stopped.try_send(());
        }
        self.queue.close();
        let _ = self.handled.recv().await;
        self.engine.release().await;
    }

    /// Sends, changes and downloads messages.
    #[frb(sync, getter)]
    pub fn messages(&self) -> Messages {
        Messages { engine: self.engine.clone() }
    }

    /// Pins, mutes, archives and deletes chats.
    #[frb(sync, getter)]
    pub fn chats(&self) -> Chats {
        Chats { engine: self.engine.clone() }
    }

    /// Looks people up, saves and blocks them.
    #[frb(sync, getter)]
    pub fn contacts(&self) -> Contacts {
        Contacts { engine: self.engine.clone() }
    }

    /// Makes and runs groups.
    #[frb(sync, getter)]
    pub fn groups(&self) -> Groups {
        Groups { engine: self.engine.clone() }
    }

    /// Makes and runs communities.
    #[frb(sync, getter)]
    pub fn communities(&self) -> Communities {
        Communities { engine: self.engine.clone() }
    }

    /// Follows and runs channels.
    #[frb(sync, getter)]
    pub fn channels(&self) -> Channels {
        Channels { engine: self.engine.clone() }
    }

    /// Posts status updates.
    #[frb(sync, getter)]
    pub fn status(&self) -> StatusFeed {
        StatusFeed { engine: self.engine.clone() }
    }

    /// Makes and answers calls.
    #[frb(sync, getter)]
    pub fn calls(&self) -> Calls {
        Calls { engine: self.engine.clone(), book: self.calls.clone() }
    }

    /// Your own name, picture and privacy.
    #[frb(sync, getter)]
    pub fn profile(&self) -> Profile {
        Profile { engine: self.engine.clone() }
    }

    /// Business profiles, catalogs and orders.
    #[frb(sync, getter)]
    pub fn business(&self) -> Business {
        Business { engine: self.engine.clone() }
    }

    /// Labels chats and messages.
    #[frb(sync, getter)]
    pub fn labels(&self) -> Labels {
        Labels { engine: self.engine.clone() }
    }
}

//! What a call needs between the engine and Dart: sound, pictures and events.
use crate::api::calls::*;
use crate::api::error::{Result, WaException};
use crate::convert::*;
use crate::engine::runtime;
use futures::future::{Either, select};
use std::collections::{HashMap, HashSet, VecDeque};
use std::sync::atomic::{AtomicBool, Ordering::Relaxed};
use std::sync::{Arc, Mutex};
use std::time::Duration;
use wacore::runtime::Runtime;
use wacore::time::Instant;
use wacore::types::call::{CallAction, IncomingCall};
use wacore::types::group_call::{GroupCallUpdate, ScreenShareState};
use wacore::voip_control::MediaCloseReason;
use whatsapp_rust::async_channel::{Receiver, Sender, bounded};
use whatsapp_rust::voip::{CallEvent as Heard, CallHandle, TimedVideoFrame, VideoFrame, VideoSource, VideoState, VideoUpgradeToken};
use whatsapp_rust::wacore;

/// Samples in 60 ms, the piece the engine takes.
const PIECE: usize = 960;
/// How much live sound may wait.
const LIVE: usize = 5 * PIECE;
/// How many ended calls [`CallBook`] remembers.
const REMEMBERED: usize = 32;

/// Calls that ring, and why others ended.
#[derive(Default)]
pub struct CallBook {
    offers: Mutex<HashMap<String, Arc<IncomingCall>>>,
    ends: Mutex<VecDeque<(String, CallEnd)>>,
}

impl CallBook {
    pub fn note(&self, call: &IncomingCall) {
        match &call.action {
            CallAction::Offer { call_id, .. } if !call.call_ended => {
                self.offers.lock().unwrap().insert(call_id.clone(), Arc::new(call.clone()));
            }
            CallAction::Reject { call_id, reason, .. } => self.end(call_id, if reason.as_deref() == Some("busy") { CallEnd::Busy } else { CallEnd::Declined }),
            CallAction::Terminate { call_id, reason, .. } => self.end(call_id, if reason.as_deref() == Some("timeout") { CallEnd::NotAnswered } else { CallEnd::HungUpByPeer }),
            _ => {}
        }
    }

    fn end(&self, call_id: &str, reason: CallEnd) {
        self.forget(call_id);
        let mut ends = self.ends.lock().unwrap();
        ends.push_back((call_id.into(), reason));
        if ends.len() > REMEMBERED {
            ends.pop_front();
        }
    }

    pub fn forget(&self, call_id: &str) {
        self.offers.lock().unwrap().remove(call_id);
    }

    pub fn offer(&self, call_id: &str) -> Result<Arc<IncomingCall>> {
        self.offers.lock().unwrap().get(call_id).cloned().ok_or_else(|| WaException::invalid("this call does not ring any more"))
    }

    fn reason(&self, call_id: &str) -> Option<CallEnd> {
        self.ends.lock().unwrap().iter().rev().find(|(id, _)| id == call_id).map(|(_, reason)| *reason)
    }
}

/// Streams in Dart that get the same things.
pub struct Feed<T> {
    listeners: Mutex<Vec<Box<dyn Fn(T) -> bool + Send>>>,
    /// What came before the first listener.
    early: Mutex<Option<Vec<T>>>,
}

impl<T: Clone> Feed<T> {
    fn new(keep_early: bool) -> Self {
        Self { listeners: Mutex::default(), early: Mutex::new(keep_early.then(Vec::new)) }
    }

    pub fn add(&self, listener: impl Fn(T) -> bool + Send + 'static) {
        let mut listeners = self.listeners.lock().unwrap();
        for item in self.early.lock().unwrap().take().unwrap_or_default() {
            listener(item);
        }
        listeners.push(Box::new(listener));
    }

    fn send(&self, item: T) {
        let mut listeners = self.listeners.lock().unwrap();
        if let Some(early) = &mut *self.early.lock().unwrap() {
            early.push(item);
        } else {
            // A listener fails once Dart cancelled the stream.
            listeners.retain(|listener| listener(item.clone()));
        }
    }
}

/// Sound that waits to be sent.
#[derive(Default)]
pub struct Sound(Mutex<VecDeque<i16>>);

impl Sound {
    /// Adds live sound, and drops the oldest where too much waits.
    pub fn push(&self, samples: &[i16]) {
        let mut waiting = self.0.lock().unwrap();
        waiting.extend(samples);
        let extra = waiting.len().saturating_sub(LIVE);
        waiting.drain(..extra);
    }

    fn len(&self) -> usize {
        self.0.lock().unwrap().len()
    }

    /// The next piece, filled up with silence where `partial` allows that.
    fn take(&self, partial: bool) -> Option<Vec<i16>> {
        let mut waiting = self.0.lock().unwrap();
        if waiting.len() < PIECE && !partial {
            return None;
        }
        let count = waiting.len().min(PIECE);
        let mut piece: Vec<i16> = waiting.drain(..count).collect();
        piece.resize(PIECE, 0);
        Some(piece)
    }
}

/// The channels between a call in the engine and this side.
pub struct Media {
    pub sound: Sound,
    microphone: (Sender<Vec<i16>>, Receiver<Vec<i16>>),
    speaker: (Sender<Vec<i16>>, Receiver<Vec<i16>>),
    screen: (Sender<VideoFrame>, Receiver<VideoFrame>),
    /// Where [`Media::show`] sends to; replaced when the camera starts anew.
    camera: Mutex<Option<Sender<TimedVideoFrame>>>,
    began: Instant,
}

impl Media {
    pub fn new() -> Self {
        Self { sound: Sound::default(), microphone: bounded(2), speaker: bounded(16), screen: bounded(16), camera: Mutex::default(), began: Instant::now() }
    }

    pub fn microphone(&self) -> Receiver<Vec<i16>> {
        self.microphone.1.clone()
    }

    pub fn speaker(&self) -> Sender<Vec<i16>> {
        self.speaker.0.clone()
    }

    pub fn screen(&self) -> Sender<VideoFrame> {
        self.screen.0.clone()
    }

    /// A camera for a call that starts with one.
    pub fn camera(&self) -> Camera {
        let (camera, pictures) = Self::spare_camera();
        self.switch_to(pictures);
        camera
    }

    /// A camera that shows nothing until [`Media::switch_to`], so that a request the engine
    /// refuses leaves the running one alone.
    pub fn spare_camera() -> (Camera, Sender<TimedVideoFrame>) {
        let (sender, pictures) = bounded(4);
        (Camera { pictures, unused: bounded(1) }, sender)
    }

    pub fn switch_to(&self, pictures: Sender<TimedVideoFrame>) {
        *self.camera.lock().unwrap() = Some(pictures);
    }

    pub fn show(&self, data: Vec<u8>, time: Option<u32>) {
        let captured = Instant::now();
        let millis = time.map_or_else(|| captured.saturating_duration_since(self.began).as_millis() as u64, u64::from);
        let picture = TimedVideoFrame::builder().data(data).timestamp((millis * 90) as u32).captured_at(captured).build();
        if let Some(camera) = &*self.camera.lock().unwrap() {
            // A picture that finds no room would come too late anyway.
            let _ = camera.try_send(picture);
        }
    }
}

pub struct Camera {
    pictures: Receiver<TimedVideoFrame>,
    unused: (Sender<Vec<u8>>, Receiver<Vec<u8>>),
}

impl VideoSource for Camera {
    fn frames(&self) -> Receiver<Vec<u8>> {
        self.unused.1.clone()
    }
    fn timed_frames(&self) -> Option<Receiver<TimedVideoFrame>> {
        Some(self.pictures.clone())
    }
}

/// A running call.
pub struct Line {
    pub handle: CallHandle,
    pub media: Media,
    pub events: Feed<CallEvent>,
    pub speaker: Feed<Vec<i16>>,
    pub screen: Feed<CallPicture>,
    pub connected: AtomicBool,
    pub hung_up: AtomicBool,
    pub showed_video: AtomicBool,
    pub video_request: Mutex<Option<VideoUpgradeToken>>,
    /// The others who turned their microphone off.
    muted: Mutex<HashSet<String>>,
    ended: AtomicBool,
}

impl Line {
    pub fn new(handle: CallHandle, media: Media) -> Self {
        let showed_video = media.camera.lock().unwrap().is_some();
        Self {
            handle,
            media,
            events: Feed::new(true),
            speaker: Feed::new(false),
            screen: Feed::new(false),
            connected: AtomicBool::default(),
            hung_up: AtomicBool::default(),
            showed_video: AtomicBool::new(showed_video),
            video_request: Mutex::default(),
            muted: Mutex::default(),
            ended: AtomicBool::default(),
        }
    }

    pub async fn run(self: Arc<Self>, book: Arc<CallBook>) {
        let problem = {
            let sound = self.send_sound();
            let speaker = async {
                while let Ok(sound) = self.media.speaker.1.recv().await {
                    self.speaker.send(sound);
                }
            };
            let screen = async {
                while let Ok(frame) = self.media.screen.1.recv().await {
                    self.screen.send(picture(frame));
                }
            };
            let media = futures::future::join3(sound, speaker, screen);
            match select(Box::pin(self.follow()), Box::pin(media)).await {
                Either::Left((problem, _)) => problem,
                Either::Right(_) => None,
            }
        };
        self.ended.store(true, Relaxed);
        self.connected.store(false, Relaxed);
        let mut reason = book.reason(self.handle.call_id());
        if self.hung_up.load(Relaxed) {
            reason = Some(CallEnd::HungUp);
        } else if problem.is_none() {
            // The engine reacts to a hang-up before its event gets here.
            for _ in 0..20 {
                if reason.is_some() {
                    break;
                }
                runtime().sleep(Duration::from_millis(20)).await;
                reason = book.reason(self.handle.call_id());
            }
        }
        // Where the connection broke, the other side's goodbye is only a result of that.
        let reason = match reason {
            None | Some(CallEnd::HungUpByPeer) if problem.is_some() => CallEnd::Failed,
            reason => reason.unwrap_or(CallEnd::HungUpByPeer),
        };
        self.events.send(CallEvent::Ended { reason, message: problem.filter(|_| reason == CallEnd::Failed) });
    }

    /// Passes the engine's events on until the call ends. Returns what broke it, if something did.
    async fn follow(&self) -> Option<String> {
        let mut problem = None;
        let Some(mut events) = self.handle.take_events() else {
            self.handle.wait_ended().await;
            return None;
        };
        // `std::pin::pin!` would be free, but the bindings generator cannot read what it expands to.
        let mut ended = Box::pin(self.handle.wait_ended());
        loop {
            let event = match select(Box::pin(events.recv()), ended.as_mut()).await {
                Either::Left((event, _)) => Some(event),
                Either::Right(_) => None,
            };
            match event {
                Some(Ok(event)) => problem = self.hear(event).or(problem),
                Some(Err(_)) => {
                    ended.as_mut().await;
                    return problem;
                }
                None => {
                    // Why it ended comes last, a moment after the end itself.
                    let late = Box::pin(async {
                        while let Ok(event) = events.recv().await {
                            problem = self.hear(event).or(problem.take());
                        }
                    });
                    let _ = select(late, Box::pin(runtime().sleep(Duration::from_millis(500)))).await;
                    return problem;
                }
            }
        }
    }

    /// Reports an event. Returns why the call must end, if this is about that.
    fn hear(&self, event: Heard) -> Option<String> {
        let trouble = |message: String| CallEvent::Trouble { message };
        let event = match event {
            // A group call has no moment when "the other" answers.
            Heard::RelayAllocated if self.handle.group_state().is_none() => return None,
            Heard::MediaConnected | Heard::RelayAllocated => {
                if self.connected.swap(true, Relaxed) {
                    return None;
                }
                CallEvent::Connected
            }
            Heard::PeerMuteChanged { participant, muted } => {
                let person = plain(&participant);
                let mut silent = self.muted.lock().unwrap();
                // Everyone also says so when they join.
                let changed = if muted { silent.insert(person.clone()) } else { silent.remove(&person) };
                if !changed {
                    return None;
                }
                CallEvent::MuteChanged { person, muted }
            }
            Heard::PeerVideoStateChanged { state, orientation, upgrade_token, .. } => match (state, upgrade_token) {
                (VideoState::UpgradeRequest | VideoState::UpgradeRequestV2, Some(token)) => {
                    *self.video_request.lock().unwrap() = Some(token);
                    CallEvent::VideoRequested
                }
                (VideoState::Enabled | VideoState::UpgradeAccept, _) => CallEvent::VideoChanged { visible: true, rotation: orientation },
                (VideoState::UpgradeRequest | VideoState::UpgradeRequestV2 | VideoState::Unknown(_) | VideoState::UnknownPeer, _) => return None,
                _ => {
                    self.video_request.lock().unwrap().take();
                    CallEvent::VideoChanged { visible: false, rotation: orientation }
                }
            },
            Heard::VideoKeyframeNeeded => CallEvent::KeyframeNeeded,
            Heard::GroupUpdated(update) => CallEvent::ParticipantsChanged { participants: participants(&update) },
            Heard::WaitingRoomUpdated(room) => CallEvent::WaitingRoomChanged { people: room.users.iter().map(|u| plain(&u.jid)).collect() },
            Heard::HandRaised { participant, raised } => CallEvent::HandRaised { person: plain(&participant), raised },
            Heard::ScreenShareChanged { participant, screen_share } => CallEvent::ScreenShared { person: plain(&participant), sharing: matches!(screen_share.state, ScreenShareState::Started) },
            Heard::Reaction { participant, emoji, removed, .. } => CallEvent::Reacted { person: plain(&participant), emoji: emoji.filter(|_| !removed) },

            Heard::RelayAllocateFailed(code) => return Some(format!("the relay refused the call (code {code})")),
            Heard::RelayAllocateTimedOut => return Some("the relay did not answer".into()),
            Heard::RelayReconnectTimedOut => return Some("the new relay did not answer".into()),
            Heard::MediaSetupFailed(why) => return Some(why),
            Heard::WaitingRoomHeartbeatFailed => return Some("the waiting room was lost".into()),
            Heard::Closed(MediaCloseReason::Local) => return None,
            Heard::Closed(MediaCloseReason::RelayDisconnected) => return Some("the connection to the relay was lost".into()),
            Heard::Closed(MediaCloseReason::SendFailed(why) | MediaCloseReason::SetupFailed(why)) => return Some(why),

            Heard::AudioFormatMismatch { .. } => trouble("the other uses a kind of sound this package cannot play".into()),
            Heard::AudioSilent { dominant_reason, .. } => trouble(format!("sound arrives, but cannot be played: {dominant_reason:?}")),
            Heard::AudioReceptionStalled { .. } => trouble("no sound arrives".into()),
            Heard::GroupControlRejected { .. } | Heard::GroupRekeyFailed => trouble("the group call's keys could not be renewed".into()),
            Heard::OutboundMediaDropped { .. } => trouble("the connection is too slow for your pictures".into()),
            _ => return None,
        };
        self.events.send(event);
        None
    }

    /// Hands sound to the engine as fast as it is spoken. Sends silence where there is none, as
    /// the other side takes a gap for a lost connection.
    async fn send_sound(&self) {
        const SPOKEN: Duration = Duration::from_millis(60);
        // How long a live microphone may be late.
        const PATIENCE: Duration = Duration::from_millis(200);
        let (mut next, mut last, mut silent) = (Instant::now(), Instant::now(), false);
        loop {
            runtime().sleep(Duration::from_millis(10)).await;
            let now = Instant::now();
            if !self.connected.load(Relaxed) || now < next {
                continue;
            }
            let quiet = now.saturating_duration_since(last) >= if silent { SPOKEN } else { PATIENCE };
            let Some(piece) = self.media.sound.take(quiet) else { continue };
            silent = quiet;
            last = now;
            // Catches up on a late timer, but not on a long pause.
            next = (next + SPOKEN).max(now - SPOKEN);
            if self.media.microphone.0.send(piece).await.is_err() {
                return;
            }
        }
    }

    pub async fn play(&self, samples: &[i16]) {
        let mut rest = samples;
        while !self.ended.load(Relaxed) && (!rest.is_empty() || self.media.sound.len() > 0) {
            if self.connected.load(Relaxed) {
                let room = LIVE - self.media.sound.len().min(LIVE);
                let (now, later) = rest.split_at(room.min(rest.len()));
                self.media.sound.push(now);
                rest = later;
            }
            runtime().sleep(Duration::from_millis(20)).await;
        }
    }
}

pub fn participants(update: &GroupCallUpdate) -> Vec<CallParticipant> {
    update.participants.iter().map(|p| CallParticipant { id: plain(&p.jid), phone: p.pn.as_ref().map(plain), connected: p.is_connected() }).collect()
}

fn picture(frame: VideoFrame) -> CallPicture {
    CallPicture { data: frame.data, keyframe: frame.keyframe, rotation: frame.orientation, from: frame.sender.as_ref().map(plain), time: frame.timestamp / 90 }
}

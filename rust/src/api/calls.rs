use crate::api::error::WaException;
use crate::calls::*;
use crate::convert::*;
use crate::engine::{Engine, OneThread, spawn};
use crate::frb_generated::StreamSink;
use flutter_rust_bridge::frb;
use std::sync::Arc;
use std::sync::atomic::Ordering;
use whatsapp_rust::voip::{CallLinkMedia, KeyframeUrgency};
use whatsapp_rust::wacore_binary::{Jid, JidExt as _};

/// Rings people and answers them. Incoming calls arrive as [CallChangedEvent].
///
/// This package carries sound and pictures; recording and playing them is up to you.
/// Calls by voice, or with pictures where `video` is true. See [Call.audio] and [Call.video] for
/// the formats.
#[frb(opaque)]
pub struct Calls {
    pub(crate) engine: Engine,
    pub(crate) book: Arc<CallBook>,
}

impl Calls {
    /// Calls a person. Returns once their devices ring; [CallConnected] says that they answered.
    pub async fn start(&self, to: String, video: Option<bool>) -> Result<Call, WaException> {
        let engine = self.engine.get()?;
        let (to, media, voip) = (self.address(jid(&to)?).await?, Media::new(), engine.voip());
        let call = voip.call(&to).audio_opus(media.microphone(), media.speaker());
        let call = if video == Some(true) { call.video(media.camera(), media.screen()) } else { call };
        Ok(self.begin(call.start().await?, media))
    }

    /// Calls several people at once. `group` shows them the call as one of that group.
    pub async fn start_with(&self, people: Vec<String>, group: Option<String>, video: Option<bool>) -> Result<Call, WaException> {
        let mut addresses = Vec::new();
        for person in jids(&people)? {
            addresses.push(self.address(person).await?);
        }
        let engine = self.engine.get()?;
        let (people, media, voip) = (addresses, Media::new(), engine.voip());
        let mut call = voip.group_call(&people).audio(media.microphone(), media.speaker());
        if let Some(group) = group {
            call = call.group(jid(&group)?);
        }
        let call = if video == Some(true) { call.video(media.camera(), media.screen()) } else { call };
        Ok(self.begin(call.start().await?, media))
    }

    /// Calls everyone in a group.
    pub async fn start_in_group(&self, group: String, video: Option<bool>) -> Result<Call, WaException> {
        let engine = self.engine.get()?;
        let (group, media, voip) = (jid(&group)?, Media::new(), engine.voip());
        let call = voip.group_call_by_id(&group).audio(media.microphone(), media.speaker());
        let call = if video == Some(true) { call.video(media.camera(), media.screen()) } else { call };
        Ok(self.begin(call.start().await?, media))
    }

    /// Answers a call that rings. Take `callId` from [CallChange].
    ///
    /// `video` answers with pictures too, which only works for a video call.
    pub async fn answer(&self, call_id: String, video: Option<bool>) -> Result<Call, WaException> {
        let offer = self.book.offer(&call_id)?;
        let engine = self.engine.get()?;
        let (media, voip) = (Media::new(), engine.voip());
        let call = voip.accept(&offer);
        let call = if offer.group.is_some() { call.audio(media.microphone(), media.speaker()) } else { call.audio_opus(media.microphone(), media.speaker()) };
        let call = if video == Some(true) { call.video(media.camera(), media.screen()) } else { call };
        let handle = call.start().await?;
        self.book.forget(&call_id);
        Ok(self.begin(handle, media))
    }

    /// Declines a call that rings.
    pub async fn decline(&self, call_id: String) -> Result<(), WaException> {
        self.engine.get()?.voip().reject(&*self.book.offer(&call_id)?).await?;
        self.book.forget(&call_id);
        Ok(())
    }

    /// Makes a link that anyone can call with.
    pub async fn create_link(&self, video: Option<bool>) -> Result<String, WaException> {
        Ok(self.engine.get()?.voip().create_call_link(kind(video == Some(true))).await?.url())
    }

    /// What a call link leads to.
    pub async fn preview_link(&self, link: String) -> Result<CallLinkInfo, WaException> {
        let info = self.engine.get()?.voip().preview_call_link(&link, kind(is_video_link(&link))).await?;
        Ok(CallLinkInfo {
            creator: plain(&info.creator),
            creator_phone: info.creator_pn.as_ref().map(plain),
            video: matches!(info.media, CallLinkMedia::Video),
            needs_approval: info.waiting_room_enabled,
            is_admin: info.is_admin,
        })
    }

    /// Joins the call behind a link. Waits until someone lets you in, where the link asks for that.
    ///
    /// `video` turns your camera on, which only works for a video link.
    pub async fn join_link(&self, link: String, video: Option<bool>) -> Result<Call, WaException> {
        let engine = self.engine.get()?;
        let (media, voip, is_video) = (Media::new(), engine.voip(), is_video_link(&link));
        let call = voip.call_link(&link, kind(is_video)).audio(media.microphone(), media.speaker());
        // Nobody joins a video call without a camera; yours can go off right away.
        let call = if is_video { call.video(media.camera(), media.screen()) } else { call };
        let handle = call.start().await?;
        if is_video && video != Some(true) {
            handle.stop_video().await?;
        }
        Ok(self.begin(handle, media))
    }

    /// Calls need someone's private id, which is unknown for a number never written to.
    async fn address(&self, person: Jid) -> Result<Jid, WaException> {
        let engine = self.engine.get()?;
        if !person.is_pn() {
            return Ok(person);
        }
        if let Some(known) = engine.get_lid_pn_entry(&person).await? {
            return Ok(Jid::lid(known.lid.as_ref()));
        }
        let found = engine.contacts().is_on_whatsapp(std::slice::from_ref(&person)).await?;
        found.into_iter().find_map(|user| user.lid).ok_or_else(|| WaException::invalid("this number is not on WhatsApp"))
    }

    fn begin(&self, handle: whatsapp_rust::voip::CallHandle, media: Media) -> Call {
        let line = Arc::new(Line::new(handle, media));
        spawn(line.clone().run(self.book.clone()));
        Call { line: OneThread(line) }
    }
}

fn kind(video: bool) -> CallLinkMedia {
    if video { CallLinkMedia::Video } else { CallLinkMedia::Audio }
}

fn is_video_link(link: &str) -> bool {
    let path = link.split(['?', '#']).next().unwrap_or_default();
    path.to_ascii_lowercase().contains("/video/")
}

#[frb(dart_metadata = ("freezed"))]
#[derive(Debug, Clone)]
pub struct CallLinkInfo {
    pub creator: String,
    pub creator_phone: Option<String>,
    pub video: bool,
    /// Whether an admin must let people in.
    pub needs_approval: bool,
    /// Whether you are such an admin.
    pub is_admin: bool,
}

/// One call. It goes on until someone hangs up, also when you let go of this object.
#[frb(opaque)]
pub struct Call {
    line: OneThread<Arc<Line>>,
}

impl Call {
    #[frb(sync, getter)]
    pub fn id(&self) -> String {
        self.line.handle.call_id().to_string()
    }

    /// Who you talk with; for a group call, the call itself.
    #[frb(sync, getter)]
    pub fn peer(&self) -> String {
        plain(&self.line.handle.peer_jid())
    }

    /// Whether the call was answered and sound can flow.
    #[frb(sync, getter)]
    pub fn is_connected(&self) -> bool {
        self.line.connected.load(Ordering::Relaxed)
    }

    /// What happens in the call, ending with [CallEnded]. The first listener also gets what
    /// happened before.
    #[frb(sync)]
    pub fn events(&self, events: StreamSink<CallEvent>) {
        self.line.events.add(move |event| events.add(event).is_ok());
    }

    /// What the others say: 16-bit samples, one channel, 16000 a second, in pieces of 20 ms.
    #[frb(sync)]
    pub fn audio(&self, audio: StreamSink<Vec<i16>>) {
        self.line.speaker.add(move |sound| audio.add(sound).is_ok());
    }

    /// Says something: 16-bit samples, one channel, 16000 a second, in pieces of any length.
    ///
    /// This is for a live microphone. When more than 300 ms wait to be sent, the oldest are
    /// dropped, and so is everything before the call is connected. For a recording, use
    /// [Call.playAudio].
    #[frb(sync)]
    pub fn send_audio(&self, samples: Vec<i16>) {
        if self.is_connected() {
            self.line.media.sound.push(&samples);
        }
    }

    /// Plays a recording in the format of [Call.sendAudio]. Completes when it was heard, or the
    /// call ended.
    pub async fn play_audio(&self, samples: Vec<i16>) {
        self.line.play(&samples).await;
    }

    /// The others' pictures.
    #[frb(sync)]
    pub fn video(&self, video: StreamSink<CallPicture>) {
        self.line.screen.add(move |picture| video.add(picture).is_ok());
    }

    /// Sends one picture: a complete H.264 access unit with start codes ("Annex B"),
    /// constrained baseline profile, SPS and PPS before every keyframe. WhatsApp itself
    /// sends up to 1280x720 at 20 pictures a second and 2 Mbit/s.
    ///
    /// `time` is when it was taken, in milliseconds since any moment; now, if you leave it out.
    /// [CallKeyframeNeeded] asks for a keyframe.
    #[frb(sync)]
    pub fn send_video(&self, picture: Vec<u8>, time: Option<u32>) {
        self.line.media.show(picture, time);
    }

    /// Whether the others hear you.
    pub async fn set_muted(&self, muted: bool) -> Result<(), WaException> {
        Ok(self.line.handle.set_muted(muted).await?)
    }

    #[frb(sync, getter)]
    pub fn is_muted(&self) -> bool {
        self.line.handle.is_muted()
    }

    /// Turns your camera on. In a voice call, this asks the other to switch to video.
    pub async fn start_video(&self) -> Result<(), WaException> {
        let line = &self.line;
        let ((camera, pictures), screen) = (Media::spare_camera(), line.media.screen());
        // Set when this side showed pictures before and only paused them.
        if line.showed_video.load(Ordering::Relaxed) { line.handle.resume_video(camera, screen).await? } else { line.handle.start_video(camera, screen).await? }
        line.media.switch_to(pictures);
        line.showed_video.store(true, Ordering::Relaxed);
        Ok(())
    }

    /// Agrees to [CallVideoRequested], and turns your camera on.
    pub async fn accept_video(&self) -> Result<(), WaException> {
        let line = &self.line;
        let request = line.video_request.lock().unwrap().take().ok_or_else(|| WaException::invalid("nobody asked for video"))?;
        let (camera, pictures) = Media::spare_camera();
        line.handle.accept_video(request, camera, line.media.screen()).await?;
        line.media.switch_to(pictures);
        line.showed_video.store(true, Ordering::Relaxed);
        Ok(())
    }

    /// Turns your camera off. You still see the others.
    pub async fn stop_video(&self) -> Result<(), WaException> {
        Ok(self.line.handle.stop_video().await?)
    }

    /// Tells the others how your camera is held, in quarter turns from 0 to 3.
    pub async fn set_video_rotation(&self, quarter_turns: u8) -> Result<(), WaException> {
        Ok(self.line.handle.set_video_orientation(quarter_turns).await?)
    }

    /// Asks the others for a keyframe, after your decoder lost a picture. You may call this for every
    /// lost picture; the requests are combined.
    #[frb(sync)]
    pub fn request_keyframe(&self) {
        self.line.handle.request_peer_keyframe(KeyframeUrgency::Coalesced);
    }

    /// Adds someone to the call, or rings a member again who is not in it.
    pub async fn invite(&self, person: String) -> Result<(), WaException> {
        let (person, handle) = (jid(&person)?, &self.line.handle);
        let known = handle.group_state().is_some_and(|g| g.snapshot().is_some_and(|s| s.participants.iter().any(|p| p.jid.is_same_user_as(&person) || p.pn.as_ref().is_some_and(|pn| pn.is_same_user_as(&person)))));
        if known { handle.ring_participant(&person).await? } else { handle.invite_participant(&person).await? }
        Ok(())
    }

    /// Everyone in a group call. Empty for a call between two.
    #[frb(sync, getter)]
    pub fn participants(&self) -> Vec<CallParticipant> {
        self.line.handle.group_state().and_then(|g| g.snapshot().map(participants)).unwrap_or_default()
    }

    /// Shows an emoji in a group call.
    #[frb(sync)]
    pub fn react(&self, emoji: String) -> Result<(), WaException> {
        Ok(self.line.handle.send_reaction(emoji)?)
    }

    /// Raises or lowers your hand in a group call.
    pub async fn raise_hand(&self, raised: bool) -> Result<(), WaException> {
        Ok(self.line.handle.set_hand_raised(raised).await?)
    }

    /// Tells the others that your pictures now show a screen, or no longer do.
    pub async fn set_screen_sharing(&self, sharing: bool) -> Result<(), WaException> {
        if sharing { self.line.handle.start_screen_share(None).await? } else { self.line.handle.stop_screen_share().await? }
        Ok(())
    }

    /// Whether you must let people in who come through the link.
    pub async fn set_approval_required(&self, enabled: bool) -> Result<(), WaException> {
        Ok(self.line.handle.set_approval_required(enabled).await?)
    }

    /// Lets someone in, or turns them away with `admitted: false`. See [CallWaitingRoomChanged].
    pub async fn admit(&self, person: String, admitted: Option<bool>) -> Result<(), WaException> {
        let person = jid(&person)?;
        if admitted != Some(false) { self.line.handle.admit_waiting_user(&person).await? } else { self.line.handle.deny_waiting_user(&person).await? }
        Ok(())
    }

    pub async fn hang_up(&self) {
        self.line.hung_up.store(true, Ordering::Relaxed);
        self.line.handle.terminate().await;
    }
}

/// What happens in a [Call].
#[derive(Debug, Clone)]
pub enum CallEvent {
    /// The call was answered. Sound can flow both ways.
    Connected,
    /// Someone turned their microphone off or on.
    MuteChanged { person: String, muted: bool },
    /// The other wants to switch to video. Answer with [Call.acceptVideo], or ignore it.
    VideoRequested,
    /// The other's camera went on or off, or was turned. `rotation` counts quarter turns.
    VideoChanged { visible: bool, rotation: Option<u8> },
    /// Your next picture must be a keyframe, or the others see nothing.
    KeyframeNeeded,
    /// Someone joined, left or was invited.
    ParticipantsChanged { participants: Vec<CallParticipant> },
    /// These people wait to be let in. See [Call.admit].
    WaitingRoomChanged { people: Vec<String> },
    HandRaised { person: String, raised: bool },
    ScreenShared { person: String, sharing: bool },
    /// No `emoji` takes the last one back.
    Reacted { person: String, emoji: Option<String> },
    /// Something is wrong with the sound or the connection, but the call goes on until
    /// someone hangs up, even if nothing is heard any more.
    Trouble { message: String },
    /// The last event.
    Ended { reason: CallEnd, message: Option<String> },
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum CallEnd {
    /// You did it.
    HungUp,
    /// The other did it.
    HungUpByPeer,
    Declined,
    /// They were in another call.
    Busy,
    NotAnswered,
    /// The connection could not be made, or was lost.
    Failed,
}

#[frb(dart_metadata = ("freezed"))]
#[derive(Debug, Clone)]
pub struct CallParticipant {
    pub id: String,
    pub phone: Option<String>,
    /// Whether they are in the call now.
    pub connected: bool,
}

/// One picture of someone's camera or screen.
#[frb(dart_code = r#"
  @override
  String toString() => 'CallPicture(${data.length} bytes${keyframe ? ', keyframe' : ''}${from == null ? '' : ' from $from'})';
"#)]
#[derive(Debug, Clone)]
pub struct CallPicture {
    /// A complete H.264 access unit with start codes ("Annex B").
    pub data: Vec<u8>,
    /// A decoder can start here.
    pub keyframe: bool,
    /// Turn the picture by this many quarter turns to show it upright.
    pub rotation: u8,
    /// Who sent it, in a group call.
    pub from: Option<String>,
    /// When it was taken, in milliseconds since some moment. It starts over after 13 hours.
    pub time: u32,
}

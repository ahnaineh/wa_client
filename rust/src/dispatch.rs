//! Turns the engine's events into [`WaEvent`]s, in order.
use crate::api::events::{Receipt, *};
use crate::api::message::*;
use crate::calls::CallBook;
use crate::convert::*;
use crate::frb_generated::StreamSink;
use crate::incoming;
use crate::storage::Storage;
use std::sync::{Arc, Mutex};
use wacore::stanza::groups::{GroupNotificationAction as G, GroupParticipantInfo};
use wacore::types::events::*;
use wacore::types::presence::{ChatActivity, PresenceStatus, ReceiptType};
use whatsapp_rust::prelude::*;
use whatsapp_rust::{PollVoteCiphertext, async_channel, serde_json, wacore};

/// How many history messages one event may carry.
const HISTORY_PIECE: usize = 500;

/// The listeners in Dart.
#[derive(Default)]
pub struct Listeners(Mutex<Vec<StreamSink<WaEvent>>>);

impl Listeners {
    pub fn add(&self, sink: StreamSink<WaEvent>) {
        self.0.lock().unwrap().push(sink);
    }

    pub fn send(&self, event: WaEvent) {
        let mut sinks = self.0.lock().unwrap();
        // `add` fails once Dart cancelled the stream.
        match sinks.len() {
            0 => {}
            1 => {
                if sinks[0].add(event).is_err() {
                    sinks.clear();
                }
            }
            _ => sinks.retain(|sink| sink.add(event.clone()).is_ok()),
        }
    }

    fn is_empty(&self) -> bool {
        self.0.lock().unwrap().is_empty()
    }
}

/// Queues the engine's events, so that slow work never holds up its socket.
pub struct Queue(pub async_channel::Sender<Arc<Event>>);

impl EventHandler for Queue {
    fn handle_event(&self, event: Arc<Event>) {
        let _ = self.0.try_send(event);
    }
}

pub async fn run(client: std::sync::Weak<Client>, events: async_channel::Receiver<Arc<Event>>, listeners: Arc<Listeners>, calls: Arc<CallBook>, storage: Storage) {
    while let Ok(event) = events.recv().await {
        if matches!(&*event, Event::LoggedOut(_))
            && let Err(error) = storage.forget().await
        {
            log::error!("the old login could not be deleted: {}", error.message);
        }
        match &*event {
            Event::IncomingCall(call) => calls.note(call),
            Event::MissedCall(call) => calls.forget(&call.call_id),
            Event::CallEndedElsewhere(call) => calls.forget(&call.call_id),
            _ => {}
        }
        if listeners.is_empty() {
            continue;
        }
        let Some(client) = client.upgrade() else { return };
        forward(&client, &event, &listeners).await;
    }
}

/// This account's addresses.
pub fn own(client: &Client) -> Vec<Jid> {
    client.pn().into_iter().chain(client.lid()).collect()
}

async fn forward(client: &Client, event: &Event, out: &Listeners) {
    match event {
        Event::Messages(batch) => {
            let own = own(client);
            for inbound in batch.messages.iter() {
                let mut message = incoming::inbound(inbound, &own);
                // Keys and requests that devices exchange among themselves.
                if matches!(&message.content, MessageContent::Other { kind } if kind == "protocolMessage" || kind == "protocol_message" || kind == "empty") {
                    continue;
                }
                open_answer(client, &inbound.message, &mut message).await;
                let chat = &inbound.info.source.chat;
                if message.chat_alt.is_none() && (chat.is_pn() || chat.is_lid()) {
                    message.chat_alt = aliases(client, chat.clone()).await.iter().map(plain).find(|other| *other != message.key.chat);
                }
                out.send(WaEvent::Message { message });
            }
        }
        Event::HistorySync(sync) => history(client, sync, out).await,
        event => {
            if let Some(event) = simple(client, event) {
                out.send(event);
            }
        }
    }
}

/// `jid` and the other address of the same person.
pub async fn aliases(client: &Client, jid: Jid) -> Vec<Jid> {
    let entry = client.get_lid_pn_entry(&jid).await.ok().flatten();
    let other = entry.map(|e| if jid.server.is_lid_family() { Jid::pn(e.phone_number.as_ref()) } else { Jid::lid(e.lid.as_ref()) });
    std::iter::once(jid).chain(other).collect()
}

/// The secret a poll or event was sent with, and the exact address it is stored under.
pub async fn secret(client: &Client, key: &MessageKey) -> Option<(Vec<u8>, Vec<Jid>)> {
    let backend = client.persistence_manager().backend();
    let creators = aliases(client, jid(key.sender.as_deref()?).ok()?).await;
    for chat in aliases(client, jid(&key.chat).ok()?).await {
        for creator in &creators {
            if let Ok(Some(secret)) = backend.get_msg_secret(&plain(&chat), &plain(creator), &key.id).await {
                return Some((secret, creators));
            }
        }
    }
    None
}

/// Decrypts a poll vote or an answer to an event.
async fn open_answer(client: &Client, proto: &wa::Message, message: &mut Message) {
    let (target, vote, answer) = match &message.content {
        MessageContent::PollVote { poll, .. } => (poll.clone(), proto.get_base_message().poll_update_message.as_option().and_then(|p| p.vote.as_option()), None),
        MessageContent::EventReply { event, .. } => (event.clone(), None, proto.get_base_message().enc_event_response_message.as_option()),
        _ => return,
    };
    let Some(sender) = message.key.sender.as_deref().and_then(|s| jid(s).ok()) else { return };
    let Some((secret, creators)) = secret(client, &target).await else { return };
    let voters = aliases(client, sender).await;
    for creator in &creators {
        for voter in &voters {
            if let Some(PollEnc { payload, iv }) = vote.map(PollEnc::of) {
                let sealed = PollVoteCiphertext { enc_payload: payload, enc_iv: iv };
                if let Ok(hashes) = client.polls().decrypt_vote_raw(sealed, &secret, &target.id, creator, voter).await {
                    let option_hashes = Some(hashes.iter().map(|h| incoming::hex(h)).collect());
                    message.content = MessageContent::PollVote { poll: target, option_hashes };
                    return;
                }
            }
            if let Some(m) = answer {
                let (payload, iv) = (m.enc_payload.as_deref().unwrap_or_default(), m.enc_iv.as_deref().unwrap_or_default());
                if let Ok(reply) = wacore::event::decrypt_event_response_with_secret(payload, iv, &secret, &target.id, &plain(creator), &plain(voter)) {
                    use wa::message::event_response_message::EventResponseType as T;
                    let extra_guests = small(reply.extra_guest_count.unwrap_or_default().max(0) as u64);
                    let reply = reply.response.and_then(|r| match r {
                        T::GOING => Some(EventReply::Going),
                        T::NOT_GOING => Some(EventReply::NotGoing),
                        T::MAYBE => Some(EventReply::Maybe),
                        _ => None,
                    });
                    message.content = MessageContent::EventReply { event: target, reply, extra_guests };
                    return;
                }
            }
        }
    }
}

struct PollEnc<'a> {
    payload: &'a [u8],
    iv: &'a [u8],
}
impl<'a> PollEnc<'a> {
    fn of(value: &'a wa::message::PollEncValue) -> Self {
        Self { payload: value.enc_payload.as_deref().unwrap_or_default(), iv: value.enc_iv.as_deref().unwrap_or_default() }
    }
}

async fn history(client: &Client, sync: &LazyHistorySync, out: &Listeners) {
    let own = own(client);
    let kind = match sync.sync_type() {
        0 => HistoryKind::Initial,
        1 => HistoryKind::Status,
        2 => HistoryKind::Full,
        3 => HistoryKind::Recent,
        4 => HistoryKind::Names,
        6 | 9 => HistoryKind::Requested,
        _ => HistoryKind::Other,
    };
    let empty = || History { kind, progress: sync.progress(), chats: vec![], messages: vec![], names: vec![], request_id: sync.peer_data_request_session_id().map(Into::into) };
    let mut piece = empty();
    // Reads one chat at a time: a full history does not fit in memory on every device.
    let mut stream = sync.stream();
    loop {
        let chat = match stream.next_conversation() {
            Ok(Some(chat)) => chat,
            Ok(None) => break,
            Err(error) => {
                log::warn!("history sync ended early: {error}");
                break;
            }
        };
        let Ok(id) = chat.id.parse::<Jid>() else { continue };
        for stored in &chat.messages {
            piece.messages.extend(stored.message.as_option().and_then(|m| incoming::stored(&id, m, &own)));
            if piece.messages.len() >= HISTORY_PIECE {
                out.send(WaEvent::History { history: std::mem::replace(&mut piece, empty()) });
                pause().await;
            }
        }
        piece.chats.push(history_chat(&id, &chat));
    }
    if let Ok(rest) = stream.remainder() {
        let status = Jid::status_broadcast();
        piece.messages.extend(rest.status_v3_messages.iter().filter_map(|m| incoming::stored(&status, m, &own)));
        piece.names = rest.pushnames.into_iter().filter_map(|p| Some(PushName { id: p.id?, name: p.pushname? })).collect();
    }
    out.send(WaEvent::History { history: piece });
}

/// Lets a browser page draw.
async fn pause() {
    #[cfg(target_arch = "wasm32")]
    gloo_timers::future::sleep(std::time::Duration::ZERO).await;
}

fn history_chat(id: &Jid, chat: &wa::Conversation) -> HistoryChat {
    use wa::conversation::EndOfHistoryTransferType as End;
    let other = if id.server.is_lid_family() { &chat.pn_jid } else { &chat.lid_jid };
    let muted = chat.mute_end_time.filter(|t| *t > 0);
    HistoryChat {
        id: plain(id),
        other_id: other.clone(),
        name: chat.name.clone().or_else(|| chat.display_name.clone()).filter(|n| !n.is_empty()),
        unread: chat.unread_count.unwrap_or_default(),
        marked_unread: chat.marked_as_unread.unwrap_or_default(),
        archived: chat.archived.unwrap_or_default(),
        pinned: chat.pinned.unwrap_or_default() > 0,
        locked: chat.locked.unwrap_or_default(),
        // Seconds in some versions of the phone app, milliseconds in others.
        muted_until: muted.map(|t| if t > 100_000_000_000 { millis(t as i64) } else { seconds(t as i64) }),
        last_message: chat.conversation_timestamp.or(chat.last_msg_timestamp).map(|t| seconds(t as i64)),
        disappears_after: chat.ephemeral_expiration.filter(|s| *s > 0),
        complete: chat.end_of_history_transfer_type.is_some_and(|t| matches!(t, End::COMPLETE_AND_NO_MORE_MESSAGE_REMAIN_ON_PRIMARY)),
    }
}

fn whole_seconds(duration: std::time::Duration) -> u32 {
    small(duration.as_secs())
}

/// Everything that needs no lookups. `None` for what only matters to the engine.
fn simple(client: &Client, event: &Event) -> Option<WaEvent> {
    use WaEvent as W;
    let chat = |chat: &Jid, change| Some(W::ChatChanged { chat: plain(chat), change });
    let key = |chat: &Jid, sender: &Option<Jid>, id: &str, from_me: bool| MessageKey {
        chat: plain(chat),
        id: id.into(),
        sender: sender.as_ref().map(plain).or_else(|| if from_me { client.pn().as_ref().map(plain) } else { Some(plain(chat)) }),
        from_me,
        server_id: None,
    };
    Some(match event {
        Event::PairingQrCode(e) => W::QrCode { code: e.code.clone(), valid_seconds: whole_seconds(e.timeout) },
        Event::PairingCode(e) => W::PairingCode { code: e.code.clone(), valid_seconds: whole_seconds(e.timeout) },
        Event::PairError(e) => W::PairingFailed { reason: e.error.clone() },
        Event::PairingCodeError(e) => W::PairingFailed { reason: e.error.clone() },
        Event::PairPasskeyError(e) => W::PairingFailed { reason: e.error.clone() },
        Event::PairingQrCodesExhausted(_) => W::PairingFailed { reason: "no QR code was scanned in time".into() },
        Event::QrScannedWithoutMultidevice(_) => W::PairingFailed { reason: "the phone's WhatsApp is too old to link devices".into() },
        Event::PairSuccess(e) => W::Paired { id: plain(&e.id), lid: plain(&e.lid), platform: e.platform.clone() },
        Event::Connected(_) => W::Connected,
        Event::OfflineSyncCompleted(e) => W::CaughtUp { count: small(e.count.max(0) as u64) },
        Event::Disconnected(e) => W::Disconnected { reason: format!("{:?}", e.reason) },
        Event::LoggedOut(e) => W::LoggedOut {
            reason: format!("{:?}", e.reason),
            message: e.logout_message.as_ref().and_then(|m| m.subtext.clone().or_else(|| m.header.clone())),
        },
        Event::TemporaryBan(e) => W::Banned { reason: format!("{:?}", e.code), seconds: whole_seconds(e.expire) },
        Event::ConnectFailure(e) => W::Disconnected { reason: e.message.clone().unwrap_or_else(|| format!("{:?}", e.reason)) },
        Event::StreamError(e) => W::Disconnected { reason: format!("stream error {}", e.code) },
        Event::ClientOutdated(_) => W::ClientOutdated,
        Event::StreamReplaced(_) => W::Replaced,

        Event::UndecryptableMessage(e) => {
            if matches!(e.decrypt_fail_mode, wacore::types::wire_enums::DecryptFailMode::Hide) {
                return None;
            }
            let source = &e.info.source;
            W::MessageUnreadable {
                key: key(&source.chat, &Some(source.sender.clone()), &e.info.id, source.is_from_me),
                timestamp: time(e.info.timestamp),
                push_name: Some(e.info.push_name.to_string()).filter(|n| !n.is_empty()),
                why: match e.unavailable_type {
                    UnavailableType::ViewOnce => UnreadableReason::ViewOnce,
                    UnavailableType::Hosted | UnavailableType::Bot => UnreadableReason::NotForThisDevice,
                    _ => UnreadableReason::Undecryptable,
                },
            }
        }
        Event::Receipt(e) => {
            let (kind, by_me) = match e.r#type {
                ReceiptType::Delivered | ReceiptType::Inactive => (ReceiptKind::Delivered, false),
                ReceiptType::Read => (ReceiptKind::Read, false),
                ReceiptType::ReadSelf => (ReceiptKind::Read, true),
                ReceiptType::Played => (ReceiptKind::Played, false),
                ReceiptType::PlayedSelf => (ReceiptKind::Played, true),
                _ => return None,
            };
            W::Receipt {
                receipt: Receipt {
                    chat: plain(&e.source.chat),
                    by: plain(&e.source.sender),
                    message_ids: e.message_ids.iter().map(|id| id.to_string()).collect(),
                    kind,
                    by_me: by_me || e.source.is_from_me,
                    timestamp: time(e.timestamp),
                },
            }
        }
        Event::ServerAck(e) if e.class.as_deref() == Some("message") => {
            W::MessageAccepted { chat: e.from.as_ref().map(plain).unwrap_or_default(), id: e.id.clone(), error: e.error.clone() }
        }
        Event::ServerAck(_) => return None,
        Event::StarUpdate(e) => {
            W::MessageStarred { key: key(&e.chat_jid, &e.participant_jid, &e.message_id, e.from_me), starred: e.action.starred.unwrap_or_default() }
        }
        Event::DeleteMessageForMeUpdate(e) => W::MessageDeletedForMe { key: key(&e.chat_jid, &e.participant_jid, &e.message_id, e.from_me) },

        Event::ChatPresence(e) => W::Typing {
            chat: plain(&e.source.chat),
            sender: plain(&e.source.sender),
            state: match e.state {
                ChatActivity::Typing => TypingState::Typing,
                ChatActivity::RecordingAudio => TypingState::Recording,
                _ => TypingState::Stopped,
            },
        },
        Event::Presence(e) => {
            W::PresenceChanged { id: plain(&e.from), online: matches!(e.status, PresenceStatus::Available), last_seen: e.last_seen.map(time) }
        }
        Event::PictureUpdate(e) => W::PictureChanged { id: plain(&e.jid), author: e.author.as_ref().map(plain), removed: e.removed },
        Event::UserAboutUpdate(e) => W::AboutChanged { id: plain(&e.jid), about: e.status.clone() },
        Event::ContactUpdate(e) => {
            W::ContactChanged { id: plain(&e.jid), name: e.action.full_name.clone(), first_name: e.action.first_name.clone(), removed: false }
        }
        Event::ContactRemoved(e) => W::ContactChanged { id: plain(&e.jid), name: None, first_name: None, removed: true },
        Event::ContactNumberChanged(e) => W::NumberChanged { old_id: plain(&e.old_jid), new_id: plain(&e.new_jid) },
        Event::DisappearingModeChanged(e) => W::DefaultDisappearingChanged { id: plain(&e.from), seconds: e.duration },
        Event::SelfPushNameUpdated(e) => W::OwnNameChanged { name: e.new_name.clone() },
        Event::DeviceListUpdate(e) => W::DevicesChanged { id: plain(&e.user) },
        Event::IdentityChange(e) => W::SecurityCodeChanged { id: plain(&e.user) },

        Event::GroupUpdate(e) => W::GroupChanged {
            group: GroupChange { group: plain(&e.group_jid), author: e.participant.as_ref().map(plain), timestamp: time(e.timestamp), kind: group_change(&e.action, e.participant.as_ref()) },
        },
        Event::PinUpdate(e) => return chat(&e.jid, ChatChange::Pinned { pinned: e.action.pinned.unwrap_or_default() }),
        Event::MuteUpdate(e) => {
            let muted = e.action.muted.unwrap_or_default();
            // -1 means forever.
            let until = e.action.mute_end_timestamp.filter(|t| muted && *t > 0).map(millis);
            return chat(&e.jid, ChatChange::Muted { muted, until });
        }
        Event::ArchiveUpdate(e) => return chat(&e.jid, ChatChange::Archived { archived: e.action.archived.unwrap_or_default() }),
        Event::LockChatUpdate(e) => return chat(&e.jid, ChatChange::Locked { locked: e.action.locked.unwrap_or_default() }),
        Event::MarkChatAsReadUpdate(e) => return chat(&e.jid, ChatChange::Read { read: e.action.read.unwrap_or_default() }),
        Event::ClearChatUpdate(e) => return chat(&e.jid, ChatChange::Cleared),
        Event::DeleteChatUpdate(e) => return chat(&e.jid, ChatChange::Deleted),
        Event::UserStatusMuteUpdate(e) => return chat(&e.jid, ChatChange::StatusMuted { muted: e.muted }),
        Event::LabelEditUpdate(e) => {
            W::LabelChanged { id: e.label_id.clone(), name: e.action.name.clone(), color: e.action.color, deleted: e.action.deleted.unwrap_or_default() }
        }
        Event::LabelAssociationUpdate(e) => {
            W::LabelAssigned { label: e.label_id.clone(), chat: plain(&e.chat_jid), message_id: None, assigned: e.action.labeled.unwrap_or_default() }
        }
        Event::MessageLabelAssociationUpdate(e) => W::LabelAssigned {
            label: e.label_id.clone(),
            chat: plain(&e.chat_jid),
            message_id: Some(e.message_id.clone()),
            assigned: e.action.labeled.unwrap_or_default(),
        },
        Event::QuickReplyUpdate(e) => {
            W::QuickReplyChanged { id: e.id.clone(), shortcut: e.action.shortcut.clone(), text: e.action.message.clone(), deleted: e.action.deleted.unwrap_or_default() }
        }
        Event::NewsletterLiveUpdate(e) => W::ChannelUpdated {
            channel: plain(&e.newsletter_jid),
            messages: e.messages.iter().map(|m| ChannelMessageCounts {
                server_id: small(m.server_id),
                reactions: m.reactions.iter().map(|r| ReactionCount { key: r.code.clone(), count: small(r.count) }).collect(),
                votes: m.votes.iter().map(|v| ReactionCount { key: incoming::hex(&v.option_hash), count: small(v.count) }).collect(),
                forwards: m.forwards_count.map(small),
            }).collect(),
        },

        Event::IncomingCall(e) => return call(e),
        Event::MissedCall(e) => W::CallChanged {
            call: CallChange { call_id: e.call_id.clone(), from: plain(&e.from), group: None, video: false, state: CallState::Missed, reason: Some(format!("{:?}", e.reason)), timestamp: Some(time(e.timestamp)) },
        },
        Event::CallEndedElsewhere(e) => W::CallChanged {
            call: CallChange {
                call_id: e.call_id.clone(),
                from: plain(&e.from),
                group: None,
                video: false,
                state: if matches!(e.outcome, wacore::types::call::ElsewhereOutcome::Accepted) { CallState::AnsweredElsewhere } else { CallState::RejectedElsewhere },
                reason: None,
                timestamp: Some(time(e.timestamp)),
            },
        },

        // The engine's own business, or reported in another form.
        Event::Messages(_) | Event::HistorySync(_) | Event::Notification(_) | Event::RawNode(_) | Event::DecryptedPayload(_) | Event::SentFrame(_) | Event::EncDecryptFailed(_)
        | Event::OfflineSyncPreview(_) | Event::DirtyState(_) | Event::ContactUpdated(_) => return None,
        other => {
            let debug = format!("{other:?}");
            let kind = debug.split(|c: char| !c.is_alphanumeric()).next().unwrap_or_default().to_string();
            // Serialized as {"Kind": payload}.
            let json = serde_json::to_value(other).ok().and_then(|mut v| v.as_object_mut()?.values_mut().next().map(|v| v.take())).unwrap_or_default();
            W::Other { kind, json: json.to_string() }
        }
    })
}

fn call(e: &wacore::types::call::IncomingCall) -> Option<WaEvent> {
    use wacore::types::call::CallAction as A;
    let (call_id, group, video, state, reason) = match &e.action {
        A::Offer { call_id, is_video, group_jid, .. } => (call_id, group_jid.as_ref(), *is_video, CallState::Ringing, None),
        A::OfferNotice { call_id, is_video, .. } => (call_id, None, *is_video, CallState::Ringing, None),
        A::Accept { call_id, .. } => (call_id, None, false, CallState::Accepted, None),
        A::Reject { call_id, reason, .. } => (call_id, None, false, CallState::Rejected, reason.clone()),
        A::Terminate { call_id, reason, .. } => (call_id, None, false, CallState::Ended, reason.clone()),
        _ => return None,
    };
    // A group call has an address of its own, and who acted beside it.
    let from = if e.from.server == Server::Call { e.participant.as_ref().unwrap_or(e.action.call_creator()) } else { &e.from };
    let call = CallChange { call_id: call_id.clone(), from: plain(from), group: group.map(plain), video, state, reason, timestamp: e.timestamp.map(time) };
    Some(WaEvent::CallChanged { call })
}

fn group_change(action: &G, author: Option<&Jid>) -> GroupChangeKind {
    use GroupChangeKind as K;
    let members = |list: &[GroupParticipantInfo]| list.iter().map(|p| plain(&p.jid)).collect::<Vec<_>>();
    match action {
        G::Add { participants, .. } => K::Added { members: members(participants) },
        G::Remove { participants, .. } => K::Removed { members: members(participants) },
        G::Promote { participants, .. } | G::LinkedGroupPromote { participants, .. } => K::Promoted { members: members(participants) },
        G::Demote { participants, .. } | G::LinkedGroupDemote { participants, .. } => K::Demoted { members: members(participants) },
        G::Subject { subject, .. } => K::Renamed { name: subject.clone() },
        G::Description { description, .. } => K::Described { description: description.clone() },
        G::Locked { .. } => K::InfoLocked { locked: true },
        G::Unlocked => K::InfoLocked { locked: false },
        G::Announce => K::AdminsOnly { enabled: true },
        G::NotAnnounce => K::AdminsOnly { enabled: false },
        G::Ephemeral { expiration, .. } => K::Disappearing { seconds: *expiration },
        G::MembershipApprovalMode { enabled, .. } => K::ApprovalRequired { enabled: *enabled },
        G::MembershipApprovalRequest { .. } => K::JoinRequested { members: author.map(plain).into_iter().collect() },
        G::CreatedMembershipRequests { requests, .. } => K::JoinRequested { members: members(requests) },
        G::RevokedMembershipRequests { participants, .. } => K::JoinRequestWithdrawn { members: participants.iter().map(plain).collect() },
        G::MemberAddMode { mode, .. } => K::AddingRestricted { admins_only: mode == "admin_add" },
        G::Invite { code, .. } => K::InviteLink { code: Some(code.clone()) },
        G::RevokeInvite => K::InviteLink { code: None },
        G::Create { .. } => K::Created,
        G::Delete { reason, .. } => K::Deleted { reason: reason.clone() },
        G::Link { .. } | G::Unlink { .. } => K::LinksChanged,
        G::Suspended => K::Suspended { suspended: true },
        G::Unsuspended => K::Suspended { suspended: false },
        other => {
            let debug = format!("{other:?}");
            let kind = debug.split(|c: char| !c.is_alphanumeric()).next().unwrap_or_default().to_string();
            K::Other { kind, json: serde_json::to_string(other).unwrap_or_default() }
        }
    }
}

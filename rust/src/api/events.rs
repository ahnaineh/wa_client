use crate::api::message::{Message, MessageKey};
use chrono::{DateTime, Utc};
use flutter_rust_bridge::frb;

/// Everything the client reports.
#[derive(Debug, Clone)]
pub enum WaEvent {
    // Linking
    /// Show this as a QR code. A new one replaces it when it expires.
    QrCode { code: String, valid_seconds: u32 },
    /// Type this code on the phone, after asking for it with [WaClient.requestPairingCode].
    PairingCode { code: String, valid_seconds: u32 },
    /// Linking failed. When [StoppedEvent] follows, close this client and open a new one for fresh
    /// QR codes.
    PairingFailed { reason: String },
    /// The phone accepted this device. [ConnectedEvent] follows.
    Paired { id: String, lid: String, platform: String },

    // Connection
    /// Logged in and ready.
    Connected,
    /// All messages that arrived while offline were reported.
    CaughtUp { count: u32 },
    /// The connection dropped. The client reconnects on its own.
    Disconnected { reason: String },
    /// The phone unlinked this device, or WhatsApp refused it. [StoppedEvent] follows. To link
    /// again, close this client and open a new one with the same storage.
    LoggedOut { reason: String, message: Option<String> },
    /// WhatsApp blocked the account for a while.
    Banned { reason: String, seconds: u32 },
    /// WhatsApp no longer accepts this version of the package.
    ClientOutdated,
    /// Another client took over with the same login.
    Replaced,
    /// The client stopped for good. To go on, close it and open a new one.
    Stopped { reason: String },

    // Messages
    /// A new message, or an edit, reaction, vote or deletion: see its content.
    Message { message: Message },
    /// A message that could not be read. The client asks the sender again, and
    /// reports [MessageEvent] if that works.
    MessageUnreadable { key: MessageKey, timestamp: DateTime<Utc>, push_name: Option<String>, why: UnreadableReason },
    /// People received, read or played messages.
    Receipt { receipt: Receipt },
    /// WhatsApp's server took a sent message, or refused it with an `error` code.
    MessageAccepted { chat: String, id: String, error: Option<String> },
    /// Older chats and messages, sent by the phone after linking or on request.
    History { history: History },
    /// Starred or unstarred, on this or another device.
    MessageStarred { key: MessageKey, starred: bool },
    /// Deleted for yourself on another device.
    MessageDeletedForMe { key: MessageKey },

    // People
    /// Someone is typing or recording. `sender` differs from `chat` in groups.
    Typing { chat: String, sender: String, state: TypingState },
    /// Arrives for people named with [Contacts.watch].
    PresenceChanged { id: String, online: bool, last_seen: Option<DateTime<Utc>> },
    /// A profile or group picture changed or was removed.
    PictureChanged { id: String, author: Option<String>, removed: bool },
    AboutChanged { id: String, about: String },
    /// A saved contact was added, renamed or removed.
    ContactChanged { id: String, name: Option<String>, first_name: Option<String>, removed: bool },
    NumberChanged { old_id: String, new_id: String },
    /// A contact set how long messages in new chats last.
    DefaultDisappearingChanged { id: String, seconds: u32 },
    /// Your own name changed on another device.
    OwnNameChanged { name: String },
    /// A person linked or unlinked a device.
    DevicesChanged { id: String },
    /// A person reinstalled WhatsApp, so their security code is new.
    SecurityCodeChanged { id: String },

    // Chats
    GroupChanged { group: GroupChange },
    /// Changed in the chat list, on this or another device.
    ChatChanged { chat: String, change: ChatChange },
    LabelChanged { id: String, name: Option<String>, color: Option<i32>, deleted: bool },
    /// A label was put on or taken off a chat, or one message in it.
    LabelAssigned { label: String, chat: String, message_id: Option<String>, assigned: bool },
    QuickReplyChanged { id: String, shortcut: Option<String>, text: Option<String>, deleted: bool },
    /// New counts for messages of a channel, after [Channels.watch].
    ChannelUpdated { channel: String, messages: Vec<ChannelMessageCounts> },

    // Calls
    CallChanged { call: CallChange },

    /// Something without a type of its own.
    Other { kind: String, json: String },
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum UnreadableReason {
    /// The keys did not match.
    Undecryptable,
    /// View-once messages only open on the phone.
    ViewOnce,
    /// Sent through a business service or a bot this device cannot read.
    NotForThisDevice,
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum ReceiptKind {
    Delivered,
    Read,
    /// A voice message or view-once was played.
    Played,
}

#[frb(dart_metadata = ("freezed"))]
#[derive(Debug, Clone)]
pub struct Receipt {
    pub chat: String,
    /// The person who received or read the messages.
    pub by: String,
    pub message_ids: Vec<String>,
    pub kind: ReceiptKind,
    /// You read it on another of your devices.
    pub by_me: bool,
    pub timestamp: DateTime<Utc>,
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum TypingState {
    Typing,
    Recording,
    Stopped,
}

#[frb(dart_metadata = ("freezed"))]
#[derive(Debug, Clone)]
pub struct GroupChange {
    pub group: String,
    /// Who did it.
    pub author: Option<String>,
    pub timestamp: DateTime<Utc>,
    pub kind: GroupChangeKind,
}

#[derive(Debug, Clone)]
pub enum GroupChangeKind {
    Added { members: Vec<String> },
    /// The author left when they are the only member here.
    Removed { members: Vec<String> },
    Promoted { members: Vec<String> },
    Demoted { members: Vec<String> },
    Renamed { name: String },
    Described { description: Option<String> },
    /// Whether only admins may change the group's name, picture and description.
    InfoLocked { locked: bool },
    /// Whether only admins may send messages.
    AdminsOnly { enabled: bool },
    Disappearing { seconds: u32 },
    /// Whether admins must approve new members.
    ApprovalRequired { enabled: bool },
    JoinRequested { members: Vec<String> },
    JoinRequestWithdrawn { members: Vec<String> },
    /// Whether only admins may add members.
    AddingRestricted { admins_only: bool },
    InviteLink { code: Option<String> },
    Created,
    Deleted { reason: Option<String> },
    /// A community linked or unlinked groups.
    LinksChanged,
    Suspended { suspended: bool },
    Other { kind: String, json: String },
}

#[derive(Debug, Clone)]
pub enum ChatChange {
    Pinned { pinned: bool },
    /// `until` is null for a chat muted forever.
    Muted { muted: bool, until: Option<DateTime<Utc>> },
    Archived { archived: bool },
    Locked { locked: bool },
    Read { read: bool },
    Cleared,
    Deleted,
    /// Whether this person's status updates are hidden.
    StatusMuted { muted: bool },
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum CallState {
    /// Someone calls you.
    Ringing,
    Accepted,
    Rejected,
    Ended,
    /// The caller gave up, or called while this device was offline.
    Missed,
    AnsweredElsewhere,
    RejectedElsewhere,
}

#[frb(dart_code = r#"
  @override
  String toString() => 'CallChange(${state.name} $callId from $from)';
"#)]
#[derive(Debug, Clone)]
pub struct CallChange {
    pub call_id: String,
    /// Who called or acted. For a missed group call, only the address of the call itself is known.
    pub from: String,
    pub group: Option<String>,
    pub video: bool,
    pub state: CallState,
    pub reason: Option<String>,
    pub timestamp: Option<DateTime<Utc>>,
}

#[frb(dart_metadata = ("freezed"))]
#[derive(Debug, Clone)]
pub struct ChannelMessageCounts {
    pub server_id: u32,
    pub reactions: Vec<ReactionCount>,
    /// Votes per option hash.
    pub votes: Vec<ReactionCount>,
    pub forwards: Option<u32>,
}

#[frb(dart_metadata = ("freezed"))]
#[derive(Debug, Clone)]
pub struct ReactionCount {
    /// The emoji, or the hash of a poll option.
    pub key: String,
    pub count: u32,
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum HistoryKind {
    /// The latest chats, right after linking.
    Initial,
    Recent,
    Full,
    /// The answer to [Messages.fetchHistory] or [Messages.fetchFullHistory].
    Requested,
    Names,
    Status,
    Other,
}

/// One piece of history. A large sync arrives as many of these.
#[frb(dart_code = r#"
  @override
  String toString() => 'History(${kind.name}, ${chats.length} chats, ${messages.length} messages, ${names.length} names, $progress%)';
"#)]
#[derive(Debug, Clone)]
pub struct History {
    pub kind: HistoryKind,
    /// How much of the sync is done, in percent.
    pub progress: Option<u32>,
    pub chats: Vec<HistoryChat>,
    pub messages: Vec<Message>,
    pub names: Vec<PushName>,
    /// The id [Messages.fetchHistory] or [Messages.fetchFullHistory] returned.
    pub request_id: Option<String>,
}

#[frb(dart_metadata = ("freezed"))]
#[derive(Debug, Clone)]
pub struct HistoryChat {
    pub id: String,
    /// The chat's other address: a phone number for a private id, and the reverse.
    pub other_id: Option<String>,
    pub name: Option<String>,
    pub unread: u32,
    pub marked_unread: bool,
    pub archived: bool,
    pub pinned: bool,
    pub locked: bool,
    pub muted_until: Option<DateTime<Utc>>,
    pub last_message: Option<DateTime<Utc>>,
    pub disappears_after: Option<u32>,
    /// The phone has no older messages of this chat.
    pub complete: bool,
}

#[frb(dart_metadata = ("freezed"))]
#[derive(Debug, Clone)]
pub struct PushName {
    pub id: String,
    pub name: String,
}

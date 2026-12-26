use crate::api::business::{Money, Product};
use chrono::{DateTime, Utc};
use flutter_rust_bridge::frb;

/// Names one message. Keep it to reply to, react to, edit or delete the message later.
#[frb(dart_code = r#"
  @override
  String toString() => 'MessageKey($id in $chat${fromMe ? ' from me' : sender == null ? '' : ' from $sender'})';
"#)]
#[derive(Debug, Clone)]
pub struct MessageKey {
    /// The person, group, channel or status feed the message is in.
    pub chat: String,
    pub id: String,
    /// Who wrote it. Always set on received messages.
    pub sender: Option<String>,
    pub from_me: bool,
    /// The number channels use to name a message.
    pub server_id: Option<u32>,
}

/// A message, received live, from history, or just sent.
#[frb(dart_code = r#"
  @override
  String toString() => 'Message(${key.id}, ${key.fromMe ? 'to' : 'from'} ${key.chat}: $content)';
"#)]
#[derive(Debug, Clone)]
pub struct Message {
    pub key: MessageKey,
    pub timestamp: DateTime<Utc>,
    /// The name the sender chose for themselves.
    pub push_name: Option<String>,
    /// The sender's other address: a phone number when `key.sender` is a private
    /// id (`@lid`), and the reverse.
    pub sender_alt: Option<String>,
    /// The other address of the person a direct chat is with, on received messages and when
    /// known. Messages of one chat may use either.
    pub chat_alt: Option<String>,
    pub content: MessageContent,
    pub quoted: Option<QuotedMessage>,
    /// The people mentioned with `@`.
    pub mentions: Vec<String>,
    pub mentions_everyone: bool,
    /// How often it was forwarded; 0 when it was not.
    pub forwards: u32,
    pub view_once: bool,
    /// Seconds until it disappears.
    pub disappears_after: Option<u32>,
    /// It arrived while this device was offline.
    pub was_offline: bool,
    /// The verified name of a business sender.
    pub business_name: Option<String>,
    /// The whole message as a `Message` protobuf, for content this package does not model.
    pub proto: Vec<u8>,
}

/// The message a reply answers.
#[frb(dart_metadata = ("freezed"))]
#[derive(Debug, Clone)]
pub struct QuotedMessage {
    pub key: MessageKey,
    pub content: MessageContent,
}

#[derive(Debug, Clone)]
pub enum MessageContent {
    Text { text: String, preview: Option<LinkPreview> },
    Image { media: Media, caption: Option<String> },
    /// `round` is a video note; `gif` plays silently in a loop.
    Video { media: Media, caption: Option<String>, gif: bool, round: bool },
    /// `voice` is a voice message; other audio is a music file.
    Audio { media: Media, voice: bool, waveform: Option<Vec<u8>> },
    Document { media: Media, file_name: Option<String>, title: Option<String>, caption: Option<String>, page_count: Option<u32> },
    Sticker { media: Media, animated: bool },
    StickerPack { media: Media, id: String, name: String, publisher: String },
    Location { location: Location },
    LiveLocation { location: Location, sequence: u32 },
    Contacts { contacts: Vec<ContactCard> },
    Poll { poll: Poll },
    /// The options are hashes: compare them with [PollOption.hash]. It replaces
    /// the voter's earlier vote, and an empty list withdraws it. Null when this device
    /// never saw the poll.
    PollVote { poll: MessageKey, option_hashes: Option<Vec<String>> },
    Event { event: CalendarEvent },
    /// Null when this device never saw the event.
    EventReply { event: MessageKey, reply: Option<EventReply>, extra_guests: u32 },
    /// An empty emoji withdraws the reaction.
    Reaction { target: MessageKey, emoji: String },
    Edit { target: MessageKey, content: Box<MessageContent> },
    /// Someone deleted a message for everyone.
    Deleted { target: MessageKey },
    Pinned { target: MessageKey, pinned: bool },
    /// A disappearing message was kept or released.
    Kept { target: MessageKey, kept: bool },
    /// The media of an album arrives as separate messages after this.
    Album { images: u32, videos: u32 },
    AlbumItem { album: MessageKey, content: Box<MessageContent> },
    GroupInvite { group: String, code: String, name: Option<String>, caption: Option<String>, expires: Option<DateTime<Utc>> },
    /// The chat's disappearing-message timer changed; 0 turns it off.
    DisappearingTimer { seconds: u32 },
    /// Someone pressed a button or chose from a list. `params` is the JSON of an interactive reply.
    ButtonReply { id: String, text: String, params: Option<String> },
    /// A message with buttons or a list, as businesses send.
    Interactive { title: Option<String>, body: Option<String>, footer: Option<String>, buttons: Vec<Button> },
    Comment { target: MessageKey, content: Box<MessageContent> },
    /// A product of a business.
    Product { product: Product, seller: String, text: Option<String>, image: Option<Media> },
    /// An order from a catalog. Look inside with [Business.order].
    Order { order_id: String, token: String, seller: String, title: Option<String>, text: Option<String>, item_count: u32, total: Option<Money> },
    CallLog { video: bool, missed: bool, seconds: u32 },
    /// Something else. `kind` is the protobuf field name; read [Message.proto] for the rest.
    Other { kind: String },
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum MediaKind {
    Image,
    Video,
    Gif,
    Audio,
    Voice,
    Document,
    Sticker,
    StickerPack,
}

/// A media file on WhatsApp's servers, and the key to decrypt it.
#[frb(dart_code = r#"
  @override
  String toString() => 'Media(${kind.name}, $mimetype, $size bytes)';
"#)]
#[derive(Debug, Clone)]
pub struct Media {
    pub kind: MediaKind,
    pub mimetype: String,
    /// Size in bytes.
    pub size: u32,
    pub width: Option<u32>,
    pub height: Option<u32>,
    pub seconds: Option<u32>,
    /// A small JPEG (PNG for stickers) to show before the download.
    pub thumbnail: Option<Vec<u8>>,
    pub direct_path: String,
    /// Empty for channels, whose media is not encrypted.
    pub media_key: Vec<u8>,
    pub sha256: Vec<u8>,
    pub encrypted_sha256: Vec<u8>,
}

#[derive(Debug, Clone)]
pub struct LinkPreview {
    pub url: String,
    pub title: Option<String>,
    pub description: Option<String>,
    /// JPEG
    pub thumbnail: Option<Vec<u8>>,
}

#[derive(Debug, Clone)]
pub struct Location {
    pub latitude: f64,
    pub longitude: f64,
    pub name: Option<String>,
    pub address: Option<String>,
    pub url: Option<String>,
    pub accuracy_meters: Option<u32>,
    pub speed: Option<f64>,
    pub heading: Option<u32>,
    pub caption: Option<String>,
    /// JPEG
    pub thumbnail: Option<Vec<u8>>,
}

#[frb(dart_metadata = ("freezed"))]
#[derive(Debug, Clone)]
pub struct ContactCard {
    pub name: String,
    pub vcard: String,
}

#[frb(dart_metadata = ("freezed"))]
#[derive(Debug, Clone)]
pub struct PollOption {
    pub name: String,
    /// How votes name this option.
    pub hash: String,
}

#[frb(dart_metadata = ("freezed"))]
#[derive(Debug, Clone)]
pub struct Poll {
    pub question: String,
    pub options: Vec<PollOption>,
    /// How many options one person may choose; 0 means any number.
    pub selectable: u32,
    /// The right answer of a quiz.
    pub correct_option: Option<String>,
}

#[frb(dart_metadata = ("freezed"))]
#[derive(Debug, Clone)]
pub struct CalendarEvent {
    pub name: String,
    pub description: Option<String>,
    pub start: Option<DateTime<Utc>>,
    pub end: Option<DateTime<Utc>>,
    pub location: Option<Location>,
    pub join_link: Option<String>,
    pub cancelled: bool,
    pub extra_guests_allowed: bool,
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum EventReply {
    Going,
    NotGoing,
    Maybe,
}

#[frb(dart_metadata = ("freezed"))]
#[derive(Debug, Clone)]
pub struct Button {
    pub id: String,
    pub text: String,
}

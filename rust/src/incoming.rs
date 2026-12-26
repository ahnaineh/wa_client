//! Turns the engine's protobuf messages into [`Message`].
use crate::api::business::{Money, Product};
use crate::api::message::*;
use crate::convert::*;
use std::fmt::Write;
use wa::message as m;
use wacore::poll::compute_option_hash;
use whatsapp_rust::wacore_binary::JidExt as _;
use whatsapp_rust::{prelude::*, wacore};

pub fn hex(bytes: &[u8]) -> String {
    bytes.iter().fold(String::with_capacity(bytes.len() * 2), |mut out, b| {
        let _ = write!(out, "{b:02x}");
        out
    })
}

fn filled(text: &Option<String>) -> Option<String> {
    text.clone().filter(|t| !t.is_empty())
}

/// Resolves a key inside a message, which is written from the sender's point of view.
pub struct Origin<'a> {
    pub chat: &'a str,
    pub sender: Option<&'a str>,
    pub from_me: bool,
    pub own: &'a [Jid],
}

impl Origin<'_> {
    fn is_own(&self, address: &str) -> bool {
        address.parse::<Jid>().is_ok_and(|j| self.own.iter().any(|own| own.is_same_user_as(&j)))
    }

    pub fn key(&self, key: &wa::MessageKey) -> MessageKey {
        let sender = match (&key.participant, key.from_me.unwrap_or_default()) {
            (Some(p), _) if !p.is_empty() => p.parse::<Jid>().map_or_else(|_| p.clone(), |j| plain(&j)).into(),
            // The sender's own message.
            (_, true) => self.sender.map(str::to_string),
            // In a direct chat the other side wrote it.
            (_, false) if self.from_me => Some(self.chat.to_string()),
            _ => self.own.first().map(plain),
        };
        let from_me = sender.as_deref().is_some_and(|s| self.is_own(s));
        MessageKey { chat: self.chat.into(), id: key.id.clone().unwrap_or_default(), sender, from_me, server_id: None }
    }
}

macro_rules! media {
    ($kind:expr, $m:expr, $mime:expr) => {
        Media {
            kind: $kind,
            mimetype: $m.mimetype.clone().unwrap_or_else(|| $mime.into()),
            size: small($m.file_length.unwrap_or_default()),
            width: None,
            height: None,
            seconds: None,
            thumbnail: None,
            direct_path: $m.direct_path.clone().unwrap_or_default(),
            media_key: $m.media_key.as_ref().map(|b| b.to_vec()).unwrap_or_default(),
            sha256: $m.file_sha256.as_ref().map(|b| b.to_vec()).unwrap_or_default(),
            encrypted_sha256: $m.file_enc_sha256.as_ref().map(|b| b.to_vec()).unwrap_or_default(),
        }
    };
}

fn image(m: &m::ImageMessage) -> MessageContent {
    let media = Media { width: m.width, height: m.height, thumbnail: m.jpeg_thumbnail.as_ref().map(|b| b.to_vec()), ..media!(MediaKind::Image, m, "image/jpeg") };
    MessageContent::Image { media, caption: filled(&m.caption) }
}

fn video(m: &m::VideoMessage, round: bool) -> MessageContent {
    let gif = m.gif_playback.unwrap_or_default();
    let kind = if gif { MediaKind::Gif } else { MediaKind::Video };
    let media = Media {
        width: m.width,
        height: m.height,
        seconds: m.seconds,
        thumbnail: m.jpeg_thumbnail.as_ref().map(|b| b.to_vec()),
        ..media!(kind, m, "video/mp4")
    };
    MessageContent::Video { media, caption: filled(&m.caption), gif, round }
}

fn location(m: &m::LocationMessage) -> Location {
    Location {
        latitude: m.degrees_latitude.unwrap_or_default(),
        longitude: m.degrees_longitude.unwrap_or_default(),
        name: filled(&m.name),
        address: filled(&m.address),
        url: filled(&m.url),
        accuracy_meters: m.accuracy_in_meters,
        speed: m.speed_in_mps.map(f64::from),
        heading: m.degrees_clockwise_from_magnetic_north,
        caption: filled(&m.comment),
        thumbnail: m.jpeg_thumbnail.as_ref().map(|b| b.to_vec()),
    }
}

fn contact(m: &m::ContactMessage) -> ContactCard {
    ContactCard { name: m.display_name.clone().unwrap_or_default(), vcard: m.vcard.clone().unwrap_or_default() }
}

pub fn poll_of(message: &wa::Message) -> Option<&m::PollCreationMessage> {
    let direct = [
        &message.poll_creation_message,
        &message.poll_creation_message_v2,
        &message.poll_creation_message_v3,
        &message.poll_creation_message_v5,
        &message.poll_creation_message_v6,
    ];
    direct.into_iter().find_map(|p| p.as_option()).or_else(|| {
        let wrapped = message.poll_creation_message_v4.as_option()?.message.as_option()?;
        poll_of(wrapped)
    })
}

/// The first field that is set, for content without a type of its own.
fn field_name(message: &wa::Message) -> String {
    let debug = format!("{:?}", whatsapp_rust::serde_json::to_value(message).ok().and_then(|v| {
        v.as_object()?.iter().find(|(name, value)| !value.is_null() && !matches!(name.as_str(), "messageContextInfo" | "message_context_info" | "senderKeyDistributionMessage" | "sender_key_distribution_message")).map(|(name, _)| name.clone())
    }).unwrap_or_else(|| "empty".into()));
    debug.trim_matches('"').to_string()
}

pub fn content(message: &wa::Message, origin: &Origin<'_>) -> MessageContent {
    let association = message.message_context_info.as_option().and_then(|c| c.message_association.as_option());
    let inner = message.get_base_message();
    let parent = association
        .filter(|a| matches!(a.association_type, Some(wa::message_association::AssociationType::MEDIA_ALBUM)))
        .and_then(|a| a.parent_message_key.as_option());
    let content = base_content(inner.associated_child_message.as_option().and_then(|f| f.message.as_option()).unwrap_or(inner), origin);
    match parent {
        Some(parent) => MessageContent::AlbumItem { album: origin.key(parent), content: Box::new(content) },
        None => content,
    }
}

fn base_content(message: &wa::Message, origin: &Origin<'_>) -> MessageContent {
    use MessageContent as C;
    if let Some(text) = &message.conversation {
        return C::Text { text: text.clone(), preview: None };
    }
    if let Some(m) = message.extended_text_message.as_option() {
        let preview = m.matched_text.as_ref().filter(|u| !u.is_empty()).map(|url| LinkPreview {
            url: url.clone(),
            title: filled(&m.title),
            description: filled(&m.description),
            thumbnail: m.jpeg_thumbnail.as_ref().map(|b| b.to_vec()),
        });
        return C::Text { text: m.text.clone().unwrap_or_default(), preview };
    }
    if let Some(m) = message.image_message.as_option() {
        return image(m);
    }
    if let Some(m) = message.video_message.as_option() {
        return video(m, false);
    }
    if let Some(m) = message.ptv_message.as_option() {
        return video(m, true);
    }
    if let Some(m) = message.audio_message.as_option() {
        let voice = m.ptt.unwrap_or_default();
        let kind = if voice { MediaKind::Voice } else { MediaKind::Audio };
        return C::Audio { media: Media { seconds: m.seconds, ..media!(kind, m, "audio/ogg; codecs=opus") }, voice, waveform: m.waveform.as_ref().map(|b| b.to_vec()) };
    }
    if let Some(m) = message.document_message.as_option() {
        let media = Media { thumbnail: m.jpeg_thumbnail.as_ref().map(|b| b.to_vec()), ..media!(MediaKind::Document, m, "application/octet-stream") };
        return C::Document { media, file_name: filled(&m.file_name), title: filled(&m.title), caption: filled(&m.caption), page_count: m.page_count };
    }
    if let Some(m) = message.sticker_message.as_option() {
        let media = Media { width: m.width, height: m.height, thumbnail: m.png_thumbnail.as_ref().map(|b| b.to_vec()), ..media!(MediaKind::Sticker, m, "image/webp") };
        return C::Sticker { media, animated: m.is_animated.unwrap_or_default() };
    }
    if let Some(m) = message.sticker_pack_message.as_option() {
        let media = Media {
            kind: MediaKind::StickerPack,
            mimetype: "application/zip".into(),
            size: small(m.file_length.unwrap_or_default()),
            width: None,
            height: None,
            seconds: None,
            thumbnail: None,
            direct_path: m.direct_path.clone().unwrap_or_default(),
            media_key: m.media_key.as_ref().map(|b| b.to_vec()).unwrap_or_default(),
            sha256: m.file_sha256.as_ref().map(|b| b.to_vec()).unwrap_or_default(),
            encrypted_sha256: m.file_enc_sha256.as_ref().map(|b| b.to_vec()).unwrap_or_default(),
        };
        let text = |t: &Option<String>| t.clone().unwrap_or_default();
        return C::StickerPack { media, id: text(&m.sticker_pack_id), name: text(&m.name), publisher: text(&m.publisher) };
    }
    if let Some(m) = message.location_message.as_option() {
        return C::Location { location: location(m) };
    }
    if let Some(m) = message.live_location_message.as_option() {
        let location = Location {
            latitude: m.degrees_latitude.unwrap_or_default(),
            longitude: m.degrees_longitude.unwrap_or_default(),
            name: None,
            address: None,
            url: None,
            accuracy_meters: m.accuracy_in_meters,
            speed: m.speed_in_mps.map(f64::from),
            heading: m.degrees_clockwise_from_magnetic_north,
            caption: filled(&m.caption),
            thumbnail: m.jpeg_thumbnail.as_ref().map(|b| b.to_vec()),
        };
        return C::LiveLocation { location, sequence: small(m.sequence_number.unwrap_or_default().max(0) as u64) };
    }
    if let Some(m) = message.contact_message.as_option() {
        return C::Contacts { contacts: vec![contact(m)] };
    }
    if let Some(m) = message.contacts_array_message.as_option() {
        return C::Contacts { contacts: m.contacts.iter().map(contact).collect() };
    }
    if let Some(m) = poll_of(message) {
        let options = m.options.iter().filter_map(|o| o.option_name.clone());
        let options = options.map(|name| PollOption { hash: hex(&compute_option_hash(&name)), name }).collect();
        return C::Poll {
            poll: Poll {
                question: m.name.clone().unwrap_or_default(),
                options,
                selectable: m.selectable_options_count.unwrap_or_default(),
                correct_option: m.correct_answer.as_option().and_then(|o| o.option_name.clone()),
            },
        };
    }
    if let Some(m) = message.poll_update_message.as_option() {
        // Filled in once the vote is decrypted.
        return C::PollVote { poll: origin.key(&m.poll_creation_message_key.as_option().cloned().unwrap_or_default()), option_hashes: None };
    }
    if let Some(m) = message.event_message.as_option() {
        return C::Event {
            event: CalendarEvent {
                name: m.name.clone().unwrap_or_default(),
                description: filled(&m.description),
                start: m.start_time.map(seconds),
                end: m.end_time.map(seconds),
                location: m.location.as_option().map(location),
                join_link: filled(&m.join_link),
                cancelled: m.is_canceled.unwrap_or_default(),
                extra_guests_allowed: m.extra_guests_allowed.unwrap_or_default(),
            },
        };
    }
    if let Some(m) = message.enc_event_response_message.as_option() {
        return C::EventReply { event: origin.key(&m.event_creation_message_key.as_option().cloned().unwrap_or_default()), reply: None, extra_guests: 0 };
    }
    if let Some(m) = message.reaction_message.as_option() {
        return C::Reaction { target: origin.key(&m.key.as_option().cloned().unwrap_or_default()), emoji: m.text.clone().unwrap_or_default() };
    }
    if let Some(m) = message.comment_message.as_option() {
        let content = m.message.as_option().map_or(C::Other { kind: "empty".into() }, |inner| content(inner, origin));
        return C::Comment { target: origin.key(&m.target_message_key.as_option().cloned().unwrap_or_default()), content: Box::new(content) };
    }
    if let Some(m) = message.pin_in_chat_message.as_option() {
        let pinned = matches!(m.r#type, Some(m::pin_in_chat_message::Type::PIN_FOR_ALL));
        return C::Pinned { target: origin.key(&m.key.as_option().cloned().unwrap_or_default()), pinned };
    }
    if let Some(m) = message.keep_in_chat_message.as_option() {
        let kept = matches!(m.keep_type, Some(wa::KeepType::KEEP_FOR_ALL));
        return C::Kept { target: origin.key(&m.key.as_option().cloned().unwrap_or_default()), kept };
    }
    if let Some(m) = message.protocol_message.as_option() {
        use m::protocol_message::Type;
        let target = || origin.key(&m.key.as_option().cloned().unwrap_or_default());
        match m.r#type {
            Some(Type::REVOKE) => return C::Deleted { target: target() },
            Some(Type::EPHEMERAL_SETTING) => return C::DisappearingTimer { seconds: m.ephemeral_expiration.unwrap_or_default() },
            Some(Type::MESSAGE_EDIT) => {
                let edited = m.edited_message.as_option().map_or(C::Other { kind: "empty".into() }, |inner| content(inner, origin));
                return C::Edit { target: target(), content: Box::new(edited) };
            }
            _ => {}
        }
    }
    if let Some(m) = message.product_message.as_option()
        && let Some(p) = m.product.as_option()
    {
        let money = |amount: Option<i64>| amount.map(|a| Money { amount: a as f64 / 1000.0, currency: p.currency_code.clone().unwrap_or_default() });
        let product = Product {
            id: p.product_id.clone().unwrap_or_default(),
            name: filled(&p.title),
            description: filled(&p.description),
            retailer_id: filled(&p.retailer_id),
            url: filled(&p.url),
            price: money(p.price_amount1000),
            sale_price: money(p.sale_price_amount1000),
            in_stock: None,
            hidden: false,
            image_urls: vec![],
        };
        let image = p.product_image.as_option().and_then(|i| match image(i) {
            C::Image { media, .. } => Some(media),
            _ => None,
        });
        return C::Product { product, seller: m.business_owner_jid.clone().unwrap_or_default(), text: filled(&m.body), image };
    }
    if let Some(m) = message.order_message.as_option() {
        return C::Order {
            order_id: m.order_id.clone().unwrap_or_default(),
            token: m.token.clone().unwrap_or_default(),
            seller: m.seller_jid.clone().unwrap_or_default(),
            title: filled(&m.order_title),
            text: filled(&m.message),
            item_count: m.item_count.unwrap_or_default().max(0) as u32,
            total: m.total_amount1000.map(|a| Money { amount: a as f64 / 1000.0, currency: m.total_currency_code.clone().unwrap_or_default() }),
        };
    }
    if let Some(m) = message.album_message.as_option() {
        return C::Album { images: m.expected_image_count.unwrap_or_default(), videos: m.expected_video_count.unwrap_or_default() };
    }
    if let Some(m) = message.group_invite_message.as_option() {
        return C::GroupInvite {
            group: m.group_jid.clone().unwrap_or_default(),
            code: m.invite_code.clone().unwrap_or_default(),
            name: filled(&m.group_name),
            caption: filled(&m.caption),
            expires: m.invite_expiration.map(seconds),
        };
    }
    replies(message).unwrap_or_else(|| C::Other { kind: field_name(message) })
}

/// Buttons, lists and the answers to them.
fn replies(message: &wa::Message) -> Option<MessageContent> {
    use MessageContent as C;
    let text = |t: &Option<String>| t.clone().unwrap_or_default();
    if let Some(m) = message.buttons_response_message.as_option() {
        let label = match &m.response {
            Some(m::buttons_response_message::Response::SelectedDisplayText(label)) => label.clone(),
            _ => String::new(),
        };
        return Some(C::ButtonReply { id: text(&m.selected_button_id), text: label, params: None });
    }
    if let Some(m) = message.template_button_reply_message.as_option() {
        return Some(C::ButtonReply { id: text(&m.selected_id), text: text(&m.selected_display_text), params: None });
    }
    if let Some(m) = message.list_response_message.as_option() {
        let id = m.single_select_reply.as_option().map(|r| text(&r.selected_row_id)).unwrap_or_default();
        return Some(C::ButtonReply { id, text: text(&m.title), params: None });
    }
    if let Some(m) = message.interactive_response_message.as_option() {
        let label = m.body.as_option().map(|b| text(&b.text)).unwrap_or_default();
        let Some(m::interactive_response_message::InteractiveResponseMessage::NativeFlowResponseMessage(flow)) = &m.interactive_response_message else {
            return Some(C::ButtonReply { id: String::new(), text: label, params: None });
        };
        return Some(C::ButtonReply { id: text(&flow.name), text: label, params: flow.params_json.clone() });
    }
    if let Some(m) = message.buttons_message.as_option() {
        let buttons = m.buttons.iter().map(|b| Button { id: text(&b.button_id), text: b.button_text.as_option().map(|t| text(&t.display_text)).unwrap_or_default() });
        return Some(C::Interactive { title: None, body: filled(&m.content_text), footer: filled(&m.footer_text), buttons: buttons.collect() });
    }
    if let Some(m) = message.list_message.as_option() {
        let buttons = m.sections.iter().flat_map(|s| &s.rows).map(|r| Button { id: text(&r.row_id), text: text(&r.title) });
        return Some(C::Interactive { title: filled(&m.title), body: filled(&m.description), footer: filled(&m.footer_text), buttons: buttons.collect() });
    }
    if let Some(m) = message.interactive_message.as_option() {
        let buttons = match &m.interactive_message {
            Some(m::interactive_message::InteractiveMessage::NativeFlowMessage(flow)) => {
                flow.buttons.iter().map(|b| Button { id: text(&b.name), text: text(&b.button_params_json) }).collect()
            }
            _ => Vec::new(),
        };
        return Some(C::Interactive {
            title: m.header.as_option().and_then(|h| filled(&h.title)),
            body: m.body.as_option().and_then(|b| filled(&b.text)),
            footer: m.footer.as_option().and_then(|f| filled(&f.text)),
            buttons,
        });
    }
    if let Some(m) = message.call_log_messsage.as_option() {
        use m::call_log_message::CallOutcome;
        return Some(C::CallLog {
            video: m.is_video.unwrap_or_default(),
            missed: !matches!(m.call_outcome, Some(CallOutcome::CONNECTED)),
            seconds: small(m.duration_secs.unwrap_or_default().max(0) as u64),
        });
    }
    None
}

/// The context of whichever content the message carries.
pub fn context(message: &wa::Message) -> Option<&wa::ContextInfo> {
    let m = message.get_base_message();
    let m = m.associated_child_message.as_option().and_then(|f| f.message.as_option()).unwrap_or(m);
    macro_rules! first {
        ($($field:ident),*) => { $( if let Some(c) = m.$field.as_option().and_then(|x| x.context_info.as_option()) { return Some(c); } )* };
    }
    first!(
        extended_text_message, image_message, video_message, ptv_message, audio_message, document_message, sticker_message, location_message,
        live_location_message, contact_message, contacts_array_message, event_message, group_invite_message, album_message, buttons_message,
        list_message, interactive_message, buttons_response_message, list_response_message, template_button_reply_message,
        interactive_response_message, sticker_pack_message, product_message, order_message
    );
    poll_of(m).and_then(|p| p.context_info.as_option())
}

/// Fills in everything that comes from the protobuf itself.
pub fn message(key: MessageKey, timestamp: chrono::DateTime<chrono::Utc>, proto: &wa::Message, own: &[Jid]) -> Message {
    let origin = Origin { chat: &key.chat, sender: key.sender.as_deref(), from_me: key.from_me, own };
    let context = context(proto);
    let quoted = context.and_then(|c| {
        let quoted = c.quoted_message.as_option()?;
        let chat = c.remote_jid.clone().filter(|j| !j.is_empty()).unwrap_or_else(|| key.chat.clone());
        let sender = c.participant.as_deref().map(|p| p.parse::<Jid>().map_or_else(|_| p.to_string(), |j| plain(&j)));
        let from_me = sender.as_deref().is_some_and(|s| origin.is_own(s));
        let quoted_key = MessageKey { chat, id: c.stanza_id.clone().unwrap_or_default(), sender, from_me, server_id: None };
        let origin = Origin { chat: &quoted_key.chat, sender: quoted_key.sender.as_deref(), from_me, own };
        let content = content(quoted, &origin);
        Some(QuotedMessage { content, key: quoted_key })
    });
    Message {
        content: content(proto, &origin),
        quoted,
        mentions: context.map(|c| c.mentioned_jid.clone()).unwrap_or_default(),
        mentions_everyone: context.is_some_and(|c| c.non_jid_mentions.unwrap_or_default() > 0),
        forwards: context.map_or(0, |c| c.forwarding_score.unwrap_or_default().max(c.is_forwarded.unwrap_or_default() as u32)),
        view_once: proto.is_view_once(),
        disappears_after: context.and_then(|c| c.expiration).filter(|s| *s > 0),
        proto: proto.encode_to_vec(),
        push_name: None,
        sender_alt: None,
        chat_alt: None,
        was_offline: false,
        business_name: None,
        timestamp,
        key,
    }
}

pub fn inbound(inbound: &InboundMessage, own: &[Jid]) -> Message {
    let info = &inbound.info;
    let key = MessageKey {
        chat: plain(&info.source.chat),
        id: info.id.to_string(),
        sender: Some(plain(&info.source.sender)),
        from_me: info.source.is_from_me,
        server_id: info.newsletter_server_id.map(small),
    };
    let mut out = message(key, time(info.timestamp), &inbound.message, own);
    out.push_name = Some(info.push_name.to_string()).filter(|n| !n.is_empty());
    out.sender_alt = info.source.sender_alt.as_ref().map(plain);
    if info.source.chat.is_pn() || info.source.chat.is_lid() {
        let other = if info.source.is_from_me { &info.source.recipient_alt } else { &info.source.sender_alt };
        out.chat_alt = other.as_ref().map(plain);
    }
    out.was_offline = info.is_offline;
    out.business_name = info.verified_name.as_ref().and_then(|v| v.name.clone()).map(|n| n.to_string());
    out.disappears_after = out.disappears_after.or(inbound.ephemeral_expiration);
    // In channels the envelope says it, and the id is the one of the original.
    if info.source.chat.is_newsletter() {
        use whatsapp_rust::types::message::EditAttribute as E;
        let target = out.key.clone();
        match info.edit {
            E::AdminEdit | E::MessageEdit => out.content = MessageContent::Edit { target, content: Box::new(out.content) },
            E::AdminRevoke | E::SenderRevoke => out.content = MessageContent::Deleted { target },
            _ => {}
        }
    }
    if let Some(target) = &inbound.comment_target {
        let origin = Origin { chat: &out.key.chat, sender: out.key.sender.as_deref(), from_me: out.key.from_me, own };
        let target = origin.key(target);
        out.content = MessageContent::Comment { target, content: Box::new(out.content) };
    }
    out
}

/// A message from history sync.
pub fn stored(chat: &Jid, web: &wa::WebMessageInfo, own: &[Jid]) -> Option<Message> {
    let proto = web.message.as_option()?;
    let key = web.key.as_option()?;
    let from_me = key.from_me.unwrap_or_default();
    let address = |t: &Option<String>| t.as_deref().filter(|t| !t.is_empty()).and_then(|t| t.parse::<Jid>().ok()).map(|j| plain(&j));
    let sender = address(&key.participant).or_else(|| address(&web.participant)).or_else(|| if from_me { own.first().map(plain) } else { Some(plain(chat)) });
    let key = MessageKey { chat: plain(chat), id: key.id.clone()?, sender, from_me, server_id: None };
    let mut out = message(key, seconds(web.message_timestamp.unwrap_or_default() as i64), proto, own);
    out.push_name = filled(&web.push_name);
    out.business_name = filled(&web.verified_biz_name);
    Some(out)
}

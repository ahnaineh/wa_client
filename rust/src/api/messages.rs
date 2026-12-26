use crate::api::error::WaException;
use crate::api::message::*;
use crate::convert::*;
use crate::engine::{Engine, Target, result};
use crate::{dispatch, outgoing};
use chrono::{DateTime, Utc};
use flutter_rust_bridge::frb;
use wa::message as m;
use wacore::media_retry::MediaRetryResult;
use wacore::proto_helpers::wrap_as_album_child;
use whatsapp_rust::wacore_binary::JidExt as _;
use whatsapp_rust::download::{DownloadLimits, DownloadParams};
use whatsapp_rust::features::{EventCreationParams, EventResponseType, MediaReuploadRequest, ScheduledAcknowledgement};
use whatsapp_rust::{PinDuration, prelude::*, wacore};

/// Where to read a file from.
#[derive(Debug, Clone)]
pub enum MediaSource {
    Bytes { bytes: Vec<u8> },
    /// Not available in browsers.
    File { path: String },
}

/// Something to send.
#[frb]
#[derive(Debug, Clone)]
pub enum Outgoing {
    Text { text: String, preview: Option<LinkPreview> },
    /// The size and a thumbnail are found for you.
    Image { source: MediaSource, caption: Option<String>, mimetype: Option<String>, thumbnail: Option<Vec<u8>> },
    /// An MP4 with H.264 video plays everywhere. `round` sends a video note, `gif` a silent loop.
    /// `thumbnail` is a JPEG.
    Video {
        source: MediaSource,
        caption: Option<String>,
        mimetype: Option<String>,
        thumbnail: Option<Vec<u8>>,
        seconds: Option<u32>,
        width: Option<u32>,
        height: Option<u32>,
        #[frb(default = false)]
        gif: bool,
        #[frb(default = false)]
        round: bool,
    },
    /// A recording to send as a voice message: 16-bit mono samples at 16 kHz, as in calls.
    Voice { samples: Vec<i16> },
    /// A file. With `voice` it shows as a voice message, and must be mono Opus in an Ogg file;
    /// [Outgoing.voice] makes one for you. `waveform` is 64 values from 0 to 100.
    Audio { source: MediaSource, mimetype: Option<String>, seconds: Option<u32>, #[frb(default = false)] voice: bool, waveform: Option<Vec<u8>> },
    Document {
        source: MediaSource,
        file_name: String,
        mimetype: Option<String>,
        caption: Option<String>,
        title: Option<String>,
        page_count: Option<u32>,
        thumbnail: Option<Vec<u8>>,
    },
    /// A WebP picture, best at 512×512.
    Sticker { source: MediaSource, animated: Option<bool> },
    Location { location: Location },
    Contacts { contacts: Vec<ContactCard> },
    GroupInvite { group: String, code: String, name: String, caption: Option<String>, expires: Option<DateTime<Utc>>, thumbnail: Option<Vec<u8>> },
    /// A `Message` protobuf you built yourself.
    Proto { bytes: Vec<u8> },
}

#[frb]
#[derive(Debug, Clone)]
pub struct SendOptions {
    pub reply_to: Option<Message>,
    /// The people the text names with `@` and their number or id.
    #[frb(default = "const []")]
    pub mentions: Vec<String>,
    /// Notifies the whole group.
    #[frb(default = false)]
    pub mention_everyone: bool,
    /// Seconds until the message disappears. Use the chat's own timer.
    pub disappears_after: Option<u32>,
    #[frb(default = false)]
    pub view_once: bool,
    /// Send under this id instead of a new one, for example to retry a send.
    pub message_id: Option<String>,
}

// Written out, because the bridge would turn a derived one into a method in Dart.
#[frb(ignore)]
impl Default for SendOptions {
    fn default() -> Self {
        Self { reply_to: None, mentions: vec![], mention_everyone: false, disappears_after: None, view_once: false, message_id: None }
    }
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum PinTime {
    Day,
    Week,
    Month,
}

/// A message WhatsApp will deliver later.
#[frb]
#[derive(Debug, Clone)]
pub struct Scheduled {
    /// The message as it will arrive.
    pub message: Message,
    /// What [Messages.unschedule] needs.
    pub cancel_key: String,
}

/// A sticker for a pack.
#[frb]
#[derive(Debug, Clone)]
pub struct PackSticker {
    pub source: MediaSource,
    /// Emojis under which people find it.
    #[frb(default = "const []")]
    pub emojis: Vec<String>,
    /// A description for screen readers.
    pub label: Option<String>,
}

#[frb]
#[derive(Debug, Clone)]
pub struct StickerPack {
    pub id: String,
    pub name: Option<String>,
    pub publisher: Option<String>,
    pub description: Option<String>,
    pub stickers: Vec<Media>,
}

/// Sends, changes and downloads messages.
#[frb(opaque)]
pub struct Messages {
    pub(crate) engine: Engine,
}

impl Messages {
    /// Sends to a person, group or channel. Completes when WhatsApp's connection has it;
    /// receipts follow as events.
    pub async fn send(&self, to: String, content: Outgoing, options: Option<SendOptions>) -> Result<Message, WaException> {
        let engine = self.engine.get()?;
        let to = jid(&to)?;
        let options = options.unwrap_or_default();
        let mut message = outgoing::build(&engine, &to, content).await?;
        outgoing::apply(&mut message, &to, &options)?;
        self.publish(to, message, &options).await
    }

    async fn publish(&self, to: Jid, message: wa::Message, options: &SendOptions) -> Result<Message, WaException> {
        let engine = self.engine.get()?;
        let mut engine_options = whatsapp_rust::SendOptions::default();
        if let Some(id) = &options.message_id {
            engine_options = engine_options.with_message_id(MessageId::new(id)?);
        }
        if let Some(seconds) = options.disappears_after {
            engine_options = engine_options.with_ephemeral_expiration(seconds);
        }
        let sent = engine.send(SendRequest::new(&to, message).with_options(engine_options)).await?;
        Ok(result(&engine, &sent))
    }

    /// Sends photos and videos as one album.
    pub async fn send_album(&self, to: String, items: Vec<Outgoing>, options: Option<SendOptions>) -> Result<Vec<Message>, WaException> {
        let engine = self.engine.get()?;
        let to = jid(&to)?;
        let options = options.unwrap_or_default();
        let mut album = m::AlbumMessage::default();
        album.expected_image_count = Some(items.iter().filter(|i| matches!(i, Outgoing::Image { .. })).count() as u32);
        album.expected_video_count = Some(items.iter().filter(|i| matches!(i, Outgoing::Video { .. })).count() as u32);
        if items.len() < 2 || items.iter().any(|i| !matches!(i, Outgoing::Image { .. } | Outgoing::Video { .. })) {
            return Err(WaException::invalid("an album is two or more photos and videos"));
        }
        // Uploads first, so that a failure leaves no empty album behind.
        let mut children = Vec::with_capacity(items.len());
        for item in items {
            children.push(outgoing::build(&engine, &to, item).await?);
        }
        let mut parent = wa::Message::default();
        parent.album_message = MessageField::some(album);
        outgoing::apply(&mut parent, &to, &options)?;
        let parent = self.publish(to.clone(), parent, &options).await?;
        let key = Target::new(&parent.key)?.message()?.to_raw_key();
        let mut sent = vec![parent];
        let options = SendOptions { disappears_after: options.disappears_after, ..Default::default() };
        for child in children {
            sent.push(self.publish(to.clone(), wrap_as_album_child(child, key.clone()), &options).await?);
        }
        Ok(sent)
    }

    /// Asks a question. People may choose up to `selectable` options; 0 means any number.
    /// With `correctOption`, the place of the right answer in `options` from 0, it is a quiz;
    /// not in channels.
    pub async fn send_poll(&self, to: String, question: String, options: Vec<String>, selectable: u32, correct_option: Option<u32>) -> Result<Message, WaException> {
        let engine = self.engine.get()?;
        let to = jid(&to)?;
        if to.is_newsletter() {
            let sent = engine.newsletter().send_poll(&to, &question, &options, selectable).await?;
            return Ok(result(&engine, &sent));
        }
        let polls = engine.polls();
        let created = match correct_option {
            Some(index) => polls.create_quiz(to, &question, &options, index as usize).await?,
            None => polls.create(to, &question, &options, selectable).await?,
        };
        let (sent, _, secret) = created.into_parts();
        Ok(Self::with_secret(&engine, &sent, secret))
    }

    /// Keeps the secret in the message, so that votes can use it later.
    fn with_secret(engine: &Client, sent: &SendResult, secret: MessageSecret) -> Message {
        let mut proto = (*sent.message).clone();
        let mut context = proto.message_context_info.take().unwrap_or_default();
        context.message_secret = Some(secret.into_bytes().to_vec());
        proto.message_context_info = MessageField::some(context);
        crate::engine::sent(engine, &sent.to, sent.message_id.to_string(), &proto)
    }

    /// Votes for options of a poll by name. This replaces your earlier vote; none withdraws it.
    pub async fn vote(&self, poll: Message, options: Vec<String>) -> Result<(), WaException> {
        let engine = self.engine.get()?;
        let target = Target::new(&poll.key)?;
        if target.chat.is_newsletter() {
            let hashes: Vec<_> = options.iter().map(|name| wacore::poll::compute_option_hash(name)).collect();
            engine.newsletter().send_poll_vote_raw(&target.chat, target.channel_id()?, &hashes).await?;
            return Ok(());
        }
        let (secret, creator) = self.secret(&poll).await?;
        let poll = PollRef::new(target.message()?, &creator, &secret)?;
        engine.polls().vote(&poll, &options).await?;
        Ok(())
    }

    pub async fn send_event(&self, to: String, event: CalendarEvent) -> Result<Message, WaException> {
        let engine = self.engine.get()?;
        let params = EventCreationParams::builder()
            .name(event.name)
            .maybe_description(event.description)
            .maybe_start_time(event.start.map(|t| t.timestamp()))
            .maybe_end_time(event.end.map(|t| t.timestamp()))
            .maybe_join_link(event.join_link)
            .maybe_location(event.location.map(outgoing::location))
            .extra_guests_allowed(event.extra_guests_allowed)
            .build();
        let created = engine.events().create(jid(&to)?, params).await?;
        let (sent, _, secret) = created.into_parts();
        Ok(Self::with_secret(&engine, &sent, secret))
    }

    /// Says whether you come to an event.
    pub async fn reply_to_event(&self, event: Message, reply: EventReply, extra_guests: Option<u32>) -> Result<Message, WaException> {
        let engine = self.engine.get()?;
        let target = Target::new(&event.key)?;
        let (secret, creator) = self.secret(&event).await?;
        let event = EventRef::new(target.message()?, &creator, &secret)?;
        let reply = match reply {
            EventReply::Going => EventResponseType::Going,
            EventReply::NotGoing => EventResponseType::NotGoing,
            EventReply::Maybe => EventResponseType::Maybe,
        };
        let sent = engine.events().respond(&event, reply, extra_guests.map(|n| n as i32)).await?;
        Ok(result(&engine, &sent))
    }

    /// The key of a poll or event, and the address its creator used.
    async fn secret(&self, message: &Message) -> Result<(MessageSecret, Jid), WaException> {
        let engine = self.engine.get()?;
        let creator = message.key.sender.as_deref().map(jid).transpose()?.ok_or_else(|| WaException::invalid("the message has no sender"))?;
        let proto = wa::Message::decode_from_slice(&message.proto).map_err(|e| WaException::invalid(e.to_string()))?;
        let carried = proto.message_context_info.as_option().and_then(|c| c.message_secret.clone());
        let secret = match carried {
            Some(secret) => secret,
            None => dispatch::secret(&engine, &message.key).await.ok_or_else(|| WaException::invalid("this device never saw the message"))?.0,
        };
        Ok((MessageSecret::try_from(secret).map_err(|e| WaException::invalid(e.to_string()))?, creator))
    }

    /// Replaces the text of a message you sent less than 15 minutes ago.
    pub async fn edit(&self, key: MessageKey, text: String, mentions: Option<Vec<String>>) -> Result<(), WaException> {
        let engine = self.engine.get()?;
        let to = jid(&key.chat)?;
        let mut message = outgoing::build(&engine, &to, Outgoing::Text { text, preview: None }).await?;
        outgoing::apply(&mut message, &to, &SendOptions { mentions: mentions.unwrap_or_default(), ..Default::default() })?;
        self.replace(&key, message).await
    }

    /// Replaces the caption of a photo, video or document you sent less than 15 minutes ago.
    pub async fn edit_caption(&self, message: Message, caption: String) -> Result<(), WaException> {
        let proto = wa::Message::decode_from_slice(&message.proto).map_err(|e| WaException::invalid(e.to_string()))?;
        let mut content = proto.get_base_message().clone();
        content.message_context_info = Default::default();
        if let Some(image) = content.image_message.as_option_mut() {
            image.caption = Some(caption);
        } else if let Some(video) = content.video_message.as_option_mut() {
            video.caption = Some(caption);
        } else if let Some(document) = content.document_message.as_option_mut() {
            document.caption = Some(caption);
        } else {
            return Err(WaException::invalid("only photos, videos and documents have a caption"));
        }
        self.replace(&message.key, content).await
    }

    async fn replace(&self, key: &MessageKey, content: wa::Message) -> Result<(), WaException> {
        let engine = self.engine.get()?;
        let target = Target::new(key)?;
        if target.chat.is_newsletter() {
            return Ok(engine.newsletter().edit_message_raw(&target.chat, key.id.clone(), content).await?);
        }
        engine.edit_message(EditRequest::new(target.message()?, content)).await?;
        Ok(())
    }

    /// Deletes a message for everyone: your own, or as an admin anyone's in a group.
    pub async fn delete(&self, key: MessageKey) -> Result<(), WaException> {
        let engine = self.engine.get()?;
        let target = Target::new(&key)?;
        if target.chat.is_newsletter() {
            return Ok(engine.newsletter().revoke_message_raw(&target.chat, key.id).await?);
        }
        engine.revoke_message(&target.message()?).await?;
        Ok(())
    }

    /// Deletes a message on your own devices only.
    pub async fn delete_for_me(&self, key: MessageKey, sent_at: Option<DateTime<Utc>>, delete_media: bool) -> Result<(), WaException> {
        let target = Target::new(&key)?;
        Ok(self.engine.get()?.chat_actions().delete_message_for_me(&target.message()?, delete_media, sent_at.map(|t| t.timestamp())).await?)
    }

    /// Reacts with an emoji; an empty one takes your reaction back.
    pub async fn react(&self, key: MessageKey, emoji: String) -> Result<(), WaException> {
        let engine = self.engine.get()?;
        let target = Target::new(&key)?;
        if target.chat.is_newsletter() {
            engine.newsletter().send_reaction_raw(&target.chat, target.channel_id()?, &emoji).await?;
        } else {
            engine.send_reaction(&target.message()?, &emoji).await?;
        }
        Ok(())
    }

    /// Pins a message for everyone in the chat.
    pub async fn pin(&self, key: MessageKey, time: PinTime) -> Result<(), WaException> {
        let time = match time {
            PinTime::Day => PinDuration::Hours24,
            PinTime::Week => PinDuration::Days7,
            PinTime::Month => PinDuration::Days30,
        };
        self.engine.get()?.pin_message(&Target::new(&key)?.message()?, time).await?;
        Ok(())
    }

    pub async fn unpin(&self, key: MessageKey) -> Result<(), WaException> {
        self.engine.get()?.unpin_message(&Target::new(&key)?.message()?).await?;
        Ok(())
    }

    /// Keeps a disappearing message for everyone, or lets it go again.
    pub async fn keep(&self, key: MessageKey, keep: bool) -> Result<(), WaException> {
        self.engine.get()?.keep_message(&Target::new(&key)?.message()?, keep).await?;
        Ok(())
    }

    pub async fn star(&self, key: MessageKey, starred: bool) -> Result<(), WaException> {
        let target = Target::new(&key)?;
        let engine = self.engine.get()?;
        let actions = engine.chat_actions();
        if starred { actions.star_message(&target.message()?).await? } else { actions.unstar_message(&target.message()?).await? }
        Ok(())
    }

    /// Hands a message to WhatsApp now, for delivery at `at`. It arrives even if this device is
    /// offline then. Only people and groups can receive one, and only text, photos and videos.
    /// WhatsApp is still rolling this out: accounts without it get an error.
    pub async fn schedule(&self, to: String, content: Outgoing, at: DateTime<Utc>, options: Option<SendOptions>) -> Result<Scheduled, WaException> {
        let engine = self.engine.get()?;
        let to = jid(&to)?;
        let mut message = outgoing::build(&engine, &to, content).await?;
        outgoing::apply(&mut message, &to, &options.unwrap_or_default())?;
        let time = u64::try_from(at.timestamp()).map_err(|_| WaException::invalid("the time is in the past"))?;
        let scheduled = engine.scheduled();
        let mut prepared = scheduled.prepare(to.clone(), message.clone(), time)?;
        let cancel_key = prepared.reveal_key_id().to_string();
        let sent = prepared.publish().await?;
        match sent.acknowledgement {
            ScheduledAcknowledgement::Rejected { code } => Err(WaException { code: code.parse().ok(), ..WaException::rejected("WhatsApp refused to schedule the message") }),
            _ => {
                let mut message = crate::engine::sent(&engine, &to, sent.send.message_id.to_string(), &message);
                message.timestamp = at;
                Ok(Scheduled { message, cancel_key })
            }
        }
    }

    /// Cancels a message from [Messages.schedule] that was not delivered yet.
    pub async fn unschedule(&self, scheduled: Scheduled) -> Result<(), WaException> {
        let target = Target::new(&scheduled.message.key)?;
        match self.engine.get()?.scheduled().unschedule(&target.message()?, &scheduled.cancel_key).await?.acknowledgement {
            ScheduledAcknowledgement::Rejected { code } => Err(WaException { code: code.parse().ok(), ..WaException::rejected("WhatsApp refused to cancel the message") }),
            _ => Ok(()),
        }
    }

    /// Bundles up to 60 WebP stickers of 512×512 into a pack and sends it. `cover` is a picture.
    pub async fn send_sticker_pack(&self, to: String, name: String, publisher: String, stickers: Vec<PackSticker>, cover: MediaSource) -> Result<Message, WaException> {
        let engine = self.engine.get()?;
        let to = jid(&to)?;
        let message = outgoing::sticker_pack(&engine, name, publisher, stickers, cover).await?;
        self.publish(to, message, &SendOptions::default()).await
    }

    /// Looks up one of WhatsApp's own sticker packs. Send or download its stickers like any other.
    pub async fn fetch_sticker_pack(&self, id: String, language: Option<String>) -> Result<StickerPack, WaException> {
        let pack = self.engine.get()?.fetch_sticker_pack(&id, language.as_deref().unwrap_or("en")).await?;
        let stickers = pack.stickers.iter().filter_map(|s| {
            Some(Media {
                kind: MediaKind::Sticker,
                mimetype: s.mimetype.clone().unwrap_or_else(|| "image/webp".into()),
                size: small(s.file_size.unwrap_or_default()),
                width: s.width,
                height: s.height,
                seconds: None,
                thumbnail: None,
                direct_path: s.direct_path.clone()?,
                media_key: s.media_key.clone().unwrap_or_default(),
                sha256: s.file_hash.clone().unwrap_or_default(),
                encrypted_sha256: s.enc_file_hash.clone().unwrap_or_default(),
            })
        });
        Ok(StickerPack { stickers: stickers.collect(), id, name: pack.name, publisher: pack.publisher, description: pack.description })
    }

    /// Reads the title, description and picture of a web page, for [Outgoing.text]. The page's
    /// server sees your address. Browsers only allow it for pages that permit it (CORS).
    pub async fn preview(&self, url: String) -> Result<LinkPreview, WaException> {
        let engine = self.engine.get()?;
        outgoing::preview(&engine, url).await
    }

    /// Forwards a message. Media is not uploaded again.
    pub async fn forward(&self, message: Message, to: String) -> Result<Message, WaException> {
        let engine = self.engine.get()?;
        let proto = wa::Message::decode_from_slice(&message.proto).map_err(|e| WaException::invalid(e.to_string()))?;
        let sent = engine.forward_message(jid(&to)?, &proto).await?;
        Ok(result(&engine, &sent))
    }

    /// Comments on a message in a community's announcement group.
    pub async fn comment(&self, key: MessageKey, text: String) -> Result<Message, WaException> {
        let engine = self.engine.get()?;
        let sent = engine.comments().send_text(&Target::new(&key)?.message()?, &text).await?;
        Ok(result(&engine, &sent))
    }

    /// Shows the sender blue ticks, unless your privacy settings hide them.
    pub async fn mark_read(&self, keys: Vec<MessageKey>) -> Result<(), WaException> {
        for (chat, sender, ids) in by_sender(&keys)? {
            self.engine.get()?.mark_as_read(&chat, sender.as_ref(), &ids).await?;
        }
        Ok(())
    }

    /// Tells the sender that you played a voice message or opened a view-once.
    pub async fn mark_played(&self, keys: Vec<MessageKey>) -> Result<(), WaException> {
        for (chat, sender, ids) in by_sender(&keys)? {
            self.engine.get()?.mark_as_played(&chat, sender.as_ref(), &ids).await?;
        }
        Ok(())
    }

    /// Downloads and decrypts a file into memory.
    pub async fn download(&self, media: Media) -> Result<Vec<u8>, WaException> {
        Ok(self.engine.get()?.download(&params(&media)?, DownloadLimits::default()).await?)
    }

    /// Downloads and decrypts a file to `path`, using little memory. Not available in browsers.
    pub async fn download_to_file(&self, media: Media, path: String) -> Result<(), WaException> {
        #[cfg(target_arch = "wasm32")]
        {
            let _ = (media, path);
            Err(WaException::invalid("a browser has no file paths; use download"))
        }
        #[cfg(not(target_arch = "wasm32"))]
        {
            // An interrupted download must not look like a finished file.
            let part = format!("{path}.part");
            let file = std::fs::File::options().read(true).write(true).create(true).truncate(true).open(&part)?;
            let done = self.engine.get()?.download_to_writer(&params(&media)?, file, DownloadLimits::default()).await;
            match done {
                Ok(file) => {
                    drop(file);
                    Ok(std::fs::rename(&part, &path)?)
                }
                Err(error) => {
                    let _ = std::fs::remove_file(&part);
                    Err(error.into())
                }
            }
        }
    }

    /// Asks the sender's phone to upload a file again, after a download failed
    /// with code 404 or 410. Download the returned media instead.
    pub async fn request_media(&self, key: MessageKey, mut media: Media) -> Result<Media, WaException> {
        let target = Target::new(&key)?;
        let secret = wacore::download::MediaKey::try_from(media.media_key.as_slice()).map_err(|_| WaException::invalid("the media has no key"))?;
        let request = MediaReuploadRequest { target: target.message()?, media_key: &secret };
        match self.engine.get()?.media_reupload().request(&request).await? {
            MediaRetryResult::Success { direct_path, .. } => {
                media.direct_path = direct_path;
                Ok(media)
            }
            other => Err(WaException { kind: crate::api::error::WaErrorKind::Rejected, message: format!("the phone could not send the file: {other:?}"), code: None }),
        }
    }

    /// Asks your phone for up to `count` messages older than this one. They arrive as a
    /// history event with the returned id.
    pub async fn fetch_history(&self, oldest: MessageKey, sent_at: DateTime<Utc>, count: u32) -> Result<String, WaException> {
        let chat = jid(&oldest.chat)?;
        Ok(self.engine.get()?.fetch_message_history(&chat, &oldest.id, oldest.from_me, sent_at.timestamp_millis(), count as i32).await?)
    }

    /// Asks your phone for everything of the last `days`, or all it has. It arrives as
    /// history events with the returned id.
    pub async fn fetch_full_history(&self, days: Option<u32>) -> Result<String, WaException> {
        Ok(self.engine.get()?.request_full_history_sync(None, days).await?.to_string())
    }
}

fn params(media: &Media) -> Result<DownloadParams, WaException> {
    let kind = outgoing::media_type(media.kind);
    let (path, size) = (media.direct_path.clone(), media.size as u64);
    Ok(if media.media_key.is_empty() {
        DownloadParams::plaintext(path, &media.sha256, size, kind)?
    } else if media.encrypted_sha256.is_empty() {
        DownloadParams::reupload(path, &media.media_key, &media.sha256, size, kind)?
    } else {
        DownloadParams::encrypted(path, &media.media_key, &media.sha256, &media.encrypted_sha256, size, kind)?
    })
}

/// Groups messages the way receipts name them. A sender is only named in groups.
#[allow(clippy::type_complexity)]
fn by_sender(keys: &[MessageKey]) -> Result<Vec<(Jid, Option<Jid>, Vec<&str>)>, WaException> {
    let mut out: Vec<(Jid, Option<Jid>, Vec<&str>)> = Vec::new();
    for key in keys.iter().filter(|k| !k.from_me) {
        let chat = jid(&key.chat)?;
        let sender = if chat.is_group() || chat.is_status_broadcast() { key.sender.as_deref().map(jid).transpose()? } else { None };
        match out.iter_mut().find(|(c, s, _)| *c == chat && *s == sender) {
            Some((_, _, ids)) => ids.push(&key.id),
            None => out.push((chat, sender, vec![&key.id])),
        }
    }
    Ok(out)
}

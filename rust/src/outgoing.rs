//! Turns [`Outgoing`] into the engine's protobuf messages.
use crate::api::error::{Result, WaErrorKind, WaException};
use crate::api::message::*;
use crate::api::messages::{MediaSource, Outgoing, PackSticker, SendOptions};
use crate::convert::*;
use crate::voice;
use std::io::Cursor;
use wa::message as m;
use whatsapp_rust::wacore_binary::JidExt as _;
use wacore::download::MediaType;
use wacore::net::HttpRequest;
use whatsapp_rust::{UploadOptions, prelude::*, serde, serde_json, wacore};

pub fn media_type(kind: MediaKind) -> MediaType {
    match kind {
        MediaKind::Image => MediaType::Image,
        MediaKind::Video => MediaType::Video,
        MediaKind::Gif => MediaType::Gif,
        MediaKind::Audio => MediaType::Audio,
        MediaKind::Voice => MediaType::Ptt,
        MediaKind::Document => MediaType::Document,
        MediaKind::Sticker => MediaType::Sticker,
        MediaKind::StickerPack => MediaType::StickerPack,
    }
}

pub async fn read(source: MediaSource) -> Result<Vec<u8>> {
    match source {
        MediaSource::Bytes { bytes } => Ok(bytes),
        #[cfg(not(target_arch = "wasm32"))]
        MediaSource::File { path } => {
            let read = flutter_rust_bridge::spawn_blocking_with(move || std::fs::read(path).map_err(|e| e.to_string()), crate::frb_generated::FLUTTER_RUST_BRIDGE_HANDLER.thread_pool()).await;
            read.map_err(|e| WaException::invalid(e.to_string()))?.map_err(WaException::invalid)
        }
        #[cfg(target_arch = "wasm32")]
        MediaSource::File { .. } => Err(WaException::invalid("a browser has no file paths; send the bytes")),
    }
}

/// The size of a picture, and a small JPEG of it.
pub fn thumbnail(data: &[u8], side: u32) -> Option<(u32, u32, Vec<u8>)> {
    let reader = image::ImageReader::new(Cursor::new(data)).with_guessed_format().ok()?;
    let picture = reader.decode().ok()?;
    let mut jpeg = Vec::new();
    let small = picture.thumbnail(side, side).to_rgb8();
    image::codecs::jpeg::JpegEncoder::new_with_quality(&mut jpeg, 50).encode_image(&small).ok()?;
    Some((picture.width(), picture.height(), jpeg))
}

pub async fn preview(client: &Client, url: String) -> Result<LinkPreview> {
    let get = async |url: &str| -> Result<Vec<u8>> {
        let response = client.http_client().execute(HttpRequest::get(url).with_header("User-Agent", "WhatsApp/2")).await?;
        if response.status_code < 300 { Ok(response.body.to_vec()) } else { Err(WaException { kind: WaErrorKind::Media, message: "the page did not load".into(), code: Some(response.status_code) }) }
    };
    let page = get(&url).await?;
    let html = String::from_utf8_lossy(&page[..page.len().min(1 << 20)]);
    let meta = |names: &[&str]| names.iter().find_map(|name| meta_content(&html, name));
    let title = meta(&["og:title", "twitter:title"]).or_else(|| {
        let start = html.find("<title")?;
        let text = &html[start + html[start..].find('>')? + 1..];
        Some(unescape(text[..text.find("</title")?].trim()))
    });
    let mut out = LinkPreview { title, description: meta(&["og:description", "description", "twitter:description"]), thumbnail: None, url: url.clone() };
    if let Some(image) = meta(&["og:image", "og:image:url", "twitter:image"]) {
        let origin = url.splitn(4, '/').take(3).collect::<Vec<_>>().join("/");
        let image = match image {
            i if i.starts_with("//") => format!("https:{i}"),
            i if i.starts_with('/') => format!("{origin}{i}"),
            i => i,
        };
        // A page without a usable picture still has a title.
        out.thumbnail = get(&image).await.ok().and_then(|data| thumbnail(&data, 192)).map(|t| t.2);
    }
    Ok(out)
}

/// The content of `<meta name="…" content="…">`, whatever the order of its attributes.
fn meta_content(html: &str, name: &str) -> Option<String> {
    let attribute = |tag: &str, key: &str| {
        let at = tag.match_indices(key).find(|(i, _)| tag[..*i].ends_with(char::is_whitespace))?.0;
        let value = tag[at + key.len()..].trim_start().strip_prefix('=')?.trim_start();
        let quote = value.chars().next().filter(|c| matches!(c, '"' | '\''))?;
        value[1..].split(quote).next().map(str::to_string)
    };
    html.split("<meta").skip(1).find_map(|rest| {
        let tag = &rest[..rest.find('>').unwrap_or(rest.len())];
        let found = attribute(tag, "property").or_else(|| attribute(tag, "name"))?;
        if found.eq_ignore_ascii_case(name) { attribute(tag, "content").map(|c| unescape(c.trim())).filter(|c| !c.is_empty()) } else { None }
    })
}

fn unescape(text: &str) -> String {
    [("&quot;", "\""), ("&#39;", "'"), ("&#x27;", "'"), ("&lt;", "<"), ("&gt;", ">"), ("&nbsp;", " "), ("&amp;", "&")].iter().fold(text.into(), |t: String, (from, to)| t.replace(from, to))
}

/// The middle of a picture as a square JPEG, as profile pictures must be.
pub fn square(data: &[u8]) -> Result<Vec<u8>> {
    let unreadable = |e: image::ImageError| WaException::invalid(format!("not a usable picture: {e}"));
    let reader = image::ImageReader::new(Cursor::new(data)).with_guessed_format()?;
    let picture = reader.decode().map_err(unreadable)?;
    let side = picture.width().min(picture.height());
    let cropped = picture.crop_imm((picture.width() - side) / 2, (picture.height() - side) / 2, side, side);
    let sized = if side > 640 { cropped.resize_exact(640, 640, image::imageops::FilterType::Triangle) } else { cropped };
    let mut jpeg = Vec::new();
    image::codecs::jpeg::JpegEncoder::new_with_quality(&mut jpeg, 80).encode_image(&sized.to_rgb8()).map_err(unreadable)?;
    Ok(jpeg)
}

pub async fn sticker_pack(client: &Client, name: String, publisher: String, stickers: Vec<PackSticker>, cover: MediaSource) -> Result<wa::Message> {
    use wacore::sticker_pack::*;
    let wrong = |e: StickerPackError| WaException::invalid(e.to_string());
    let mut files = Vec::with_capacity(stickers.len());
    for sticker in stickers {
        files.push((read(sticker.source).await?, sticker.emojis, sticker.label));
    }
    let inputs: Vec<_> = files
        .iter()
        .map(|(data, emojis, label)| {
            let input = StickerInput::new(data).with_emojis(emojis.clone());
            if let Some(label) = label { input.with_accessibility_label(label.clone()) } else { input }
        })
        .collect();
    let cover = read(cover).await?;
    let (_, _, preview) = thumbnail(&cover, 252).ok_or_else(|| WaException::invalid("the cover is no picture"))?;
    let cover = if picture_type(&cover) == "image/webp" {
        cover
    } else {
        let picture = image::load_from_memory(&cover).map_err(|e| WaException::invalid(e.to_string()))?;
        let mut webp = Vec::new();
        let small = picture.thumbnail(252, 252).to_rgba8();
        image::codecs::webp::WebPEncoder::new_lossless(&mut webp).encode(&small, small.width(), small.height(), image::ExtendedColorType::Rgba8).map_err(|e| WaException::invalid(e.to_string()))?;
        webp
    };
    // The phone finds the cover by this name inside the file.
    let id = client.generate_message_id().to_string();
    let zip = create_sticker_pack_zip(&id, &inputs, &cover).map_err(wrong)?;
    let pack = client.upload(zip.zip_bytes.clone(), MediaType::StickerPack, UploadOptions::new()).await?;
    let same_key = UploadOptions::new().with_media_key(pack.media_key);
    let preview = client.upload(preview, MediaType::StickerPackThumbnail, same_key).await?;
    build_sticker_pack_message(&zip, &pack.into(), &preview.into(), StickerPackMetadata::new(id, name, publisher)).map_err(wrong)
}

/// A message the way histories carry it.
pub fn web_message(message: &Message) -> Result<wa::WebMessageInfo> {
    let mut out = wa::WebMessageInfo::default();
    out.key = MessageField::some(crate::engine::Target::new(&message.key)?.message()?.to_raw_key());
    out.message = MessageField::some(wa::Message::decode_from_slice(&message.proto).map_err(|e| WaException::invalid(e.to_string()))?);
    out.message_timestamp = Some(message.timestamp.timestamp() as u64);
    out.push_name = message.push_name.clone();
    out.participant = message.key.sender.clone();
    Ok(out)
}

/// An Ogg file's last page says how many 48 kHz samples it holds.
fn ogg_seconds(data: &[u8]) -> Option<u32> {
    let head = data.windows(8).take(200).position(|w| w == b"OpusHead")?;
    let skip = u16::from_le_bytes(data.get(head + 10..head + 12)?.try_into().ok()?) as u64;
    let last = data.windows(4).rposition(|w| w == b"OggS")?;
    let samples = u64::from_le_bytes(data.get(last + 6..last + 14)?.try_into().ok()?);
    Some(small(samples.saturating_sub(skip).div_ceil(48_000)))
}

fn picture_type(data: &[u8]) -> &'static str {
    match data {
        [0x89, b'P', b'N', b'G', ..] => "image/png",
        [b'G', b'I', b'F', ..] => "image/gif",
        [b'R', b'I', b'F', b'F', _, _, _, _, b'W', b'E', b'B', b'P', ..] => "image/webp",
        _ => "image/jpeg",
    }
}

pub fn location(value: Location) -> m::LocationMessage {
    let mut out = m::LocationMessage::default();
    out.degrees_latitude = Some(value.latitude);
    out.degrees_longitude = Some(value.longitude);
    out.name = value.name;
    out.address = value.address;
    out.url = value.url;
    out.accuracy_in_meters = value.accuracy_meters;
    out.comment = value.caption;
    out.jpeg_thumbnail = value.thumbnail.map(Into::into);
    out
}

fn contact(card: ContactCard) -> m::ContactMessage {
    let mut out = m::ContactMessage::default();
    out.display_name = Some(card.name);
    out.vcard = Some(card.vcard);
    out
}

/// Where an uploaded file is, and its keys unless it is public.
pub struct Uploaded {
    url: String,
    pub direct_path: String,
    sha256: Vec<u8>,
    length: u64,
    keys: Option<Keys>,
}
struct Keys {
    media_key: Vec<u8>,
    encrypted_sha256: Vec<u8>,
    timestamp: i64,
    /// Lets the receiver play while it downloads.
    sidecar: Option<Vec<u8>>,
}

async fn upload_sealed(client: &Client, data: Vec<u8>, kind: MediaKind) -> Result<Uploaded> {
    let sent = client.upload(data, media_type(kind), UploadOptions::new()).await?;
    let keys = Keys {
        media_key: sent.media_key.as_bytes().to_vec(),
        encrypted_sha256: sent.file_enc_sha256.as_bytes().to_vec(),
        timestamp: sent.media_key_timestamp,
        sidecar: sent.streaming_sidecar,
    };
    Ok(Uploaded { url: sent.url, direct_path: sent.direct_path, sha256: sent.file_sha256.as_bytes().to_vec(), length: sent.file_length, keys: Some(keys) })
}

/// Puts an upload into any kind of media message.
macro_rules! fill {
    ($m:ident, $sent:expr) => {{
        let sent: Uploaded = $sent;
        $m.url = Some(sent.url);
        $m.direct_path = Some(sent.direct_path);
        $m.file_sha256 = Some(sent.sha256);
        $m.file_length = Some(sent.length);
        sent.keys.and_then(|keys| {
            $m.media_key = Some(keys.media_key);
            $m.file_enc_sha256 = Some(keys.encrypted_sha256);
            $m.media_key_timestamp = Some(keys.timestamp);
            keys.sidecar
        })
    }};
}

/// Media in channels is public: it goes to its own paths, unencrypted.
async fn upload_public(client: &Client, data: Vec<u8>, kind: MediaKind) -> Result<Uploaded> {
    let path = match kind {
        MediaKind::Image => "newsletter/newsletter-image",
        MediaKind::Video => "newsletter/newsletter-video",
        MediaKind::Gif => "newsletter/newsletter-gif",
        MediaKind::Audio => "newsletter/newsletter-audio",
        MediaKind::Voice => "newsletter/newsletter-ptt",
        MediaKind::Sticker => "newsletter/newsletter-sticker",
        MediaKind::Document | MediaKind::StickerPack => return Err(WaException::invalid("channels take no documents or sticker packs")),
    };
    upload_open(client, data, path, matches!(kind, MediaKind::Image | MediaKind::Video)).await
}

/// Uploads without encryption. The server can make a thumbnail.
pub async fn upload_open(client: &Client, data: Vec<u8>, path: &str, thumbnail: bool) -> Result<Uploaded> {
    use base64::Engine as _;
    use sha2::Digest as _;
    let sha256: [u8; 32] = sha2::Sha256::digest(&data).into();
    let token = base64::engine::general_purpose::URL_SAFE_NO_PAD.encode(sha256);
    let thumbnail = if thumbnail { "&server_thumb_gen=1" } else { "" };
    let length = data.len() as u64;
    let data = bytes::Bytes::from(data);
    let mut failure = WaException { kind: WaErrorKind::Media, message: "no media server took the file".into(), code: None };
    // The second round asks for a new login to the media servers.
    for force in [false, true] {
        let connection = client.refresh_media_conn(force).await?;
        for host in &connection.hosts {
            let url = format!("https://{}/{path}/{token}?auth={}&token={token}{thumbnail}", host.hostname, escape(&connection.auth));
            let request = HttpRequest::post(url).with_header("Content-Type", "application/octet-stream").with_header("Origin", "https://web.whatsapp.com").with_body(data.clone());
            let response = match client.http_client().execute(request).await {
                Ok(response) => response,
                Err(error) => {
                    failure = error.into();
                    continue;
                }
            };
            #[derive(serde::Deserialize)]
            struct Answer {
                url: String,
                direct_path: String,
            }
            match serde_json::from_slice::<Answer>(&response.body) {
                Ok(answer) if response.status_code < 300 => {
                    return Ok(Uploaded { url: answer.url, direct_path: answer.direct_path, sha256: sha256.to_vec(), length, keys: None });
                }
                _ => failure.code = Some(response.status_code),
            }
        }
    }
    Err(failure)
}

fn escape(text: &str) -> String {
    let mut out = String::with_capacity(text.len());
    for b in text.bytes() {
        if b.is_ascii_alphanumeric() || b"-_.~".contains(&b) { out.push(b as char) } else { out.push_str(&format!("%{b:02X}")) }
    }
    out
}

/// Uploads any media and builds the message, without its context.
pub async fn build(client: &Client, to: &Jid, content: Outgoing) -> Result<wa::Message> {
    let mut out = wa::Message::default();
    let upload = async |data: Vec<u8>, kind| if to.is_newsletter() { upload_public(client, data, kind).await } else { upload_sealed(client, data, kind).await };
    match content {
        Outgoing::Text { text, preview } => {
            let mut inner = m::ExtendedTextMessage::default();
            inner.text = Some(text);
            if let Some(preview) = preview {
                inner.matched_text = Some(preview.url);
                inner.title = preview.title;
                inner.description = preview.description;
                inner.jpeg_thumbnail = preview.thumbnail.map(Into::into);
            }
            out.extended_text_message = MessageField::some(inner);
        }
        Outgoing::Image { source, caption, mimetype, thumbnail: preview } => {
            let data = read(source).await?;
            let mut inner = m::ImageMessage::default();
            inner.mimetype = Some(mimetype.unwrap_or_else(|| picture_type(&data).into()));
            inner.caption = caption;
            if let Some((width, height, small)) = thumbnail(&data, 72) {
                inner.width = Some(width);
                inner.height = Some(height);
                inner.jpeg_thumbnail = Some(small);
            }
            inner.jpeg_thumbnail = preview.or(inner.jpeg_thumbnail);
            fill!(inner, upload(data, MediaKind::Image).await?);
            out.image_message = MessageField::some(inner);
        }
        Outgoing::Video { source, caption, mimetype, thumbnail, seconds, width, height, gif, round } => {
            let data = read(source).await?;
            let mut inner = m::VideoMessage::default();
            inner.mimetype = Some(mimetype.unwrap_or_else(|| "video/mp4".into()));
            inner.caption = caption;
            inner.jpeg_thumbnail = thumbnail;
            inner.seconds = seconds;
            inner.width = width;
            inner.height = height;
            inner.gif_playback = gif.then_some(true);
            inner.streaming_sidecar = fill!(inner, upload(data, if gif { MediaKind::Gif } else { MediaKind::Video }).await?);
            let field = MessageField::some(inner);
            if round { out.ptv_message = field } else { out.video_message = field }
        }
        Outgoing::Audio { source, mimetype, seconds, voice, waveform } => {
            let data = read(source).await?;
            let mut inner = m::AudioMessage::default();
            let mimetype = mimetype.unwrap_or_else(|| if data.starts_with(b"OggS") { "audio/ogg; codecs=opus" } else { "audio/mpeg" }.into());
            inner.mimetype = Some(mimetype);
            inner.seconds = seconds.or_else(|| ogg_seconds(&data));
            inner.ptt = Some(voice);
            inner.waveform = waveform;
            inner.streaming_sidecar = fill!(inner, upload(data, if voice { MediaKind::Voice } else { MediaKind::Audio }).await?);
            out.audio_message = MessageField::some(inner);
        }
        Outgoing::Voice { samples } => {
            if samples.is_empty() {
                return Err(WaException::invalid("the recording is empty"));
            }
            let (waveform, encoded) = (voice::waveform(&samples), voice::encode(&samples)?);
            let audio = Outgoing::Audio { source: MediaSource::Bytes { bytes: encoded }, mimetype: None, seconds: None, voice: true, waveform: Some(waveform) };
            return Box::pin(build(client, to, audio)).await;
        }
        Outgoing::Document { source, file_name, mimetype, caption, title, page_count, thumbnail } => {
            let data = read(source).await?;
            let mut inner = m::DocumentMessage::default();
            inner.mimetype = Some(mimetype.unwrap_or_else(|| "application/octet-stream".into()));
            inner.title = Some(title.unwrap_or_else(|| file_name.clone()));
            inner.file_name = Some(file_name);
            inner.page_count = page_count;
            inner.jpeg_thumbnail = thumbnail;
            let captioned = caption.is_some();
            inner.caption = caption;
            fill!(inner, upload(data, MediaKind::Document).await?);
            out.document_message = MessageField::some(inner);
            if captioned {
                let mut wrapper = m::FutureProofMessage::default();
                wrapper.message = MessageField::some(std::mem::take(&mut out));
                out.document_with_caption_message = MessageField::some(wrapper);
            }
        }
        Outgoing::Sticker { source, animated } => {
            let data = read(source).await?;
            if picture_type(&data) != "image/webp" {
                return Err(WaException::invalid("a sticker must be a WebP picture"));
            }
            let size = image::ImageReader::new(Cursor::new(&data)).with_guessed_format().ok().and_then(|r| r.into_dimensions().ok());
            let mut inner = m::StickerMessage::default();
            inner.mimetype = Some("image/webp".into());
            inner.width = size.map(|s| s.0);
            inner.height = size.map(|s| s.1);
            inner.is_animated = Some(animated.unwrap_or_else(|| data.windows(4).take(64).any(|w| w == b"ANIM")));
            fill!(inner, upload(data, MediaKind::Sticker).await?);
            out.sticker_message = MessageField::some(inner);
        }
        Outgoing::Location { location: value } => out.location_message = MessageField::some(location(value)),
        Outgoing::Contacts { contacts } => {
            let mut cards: Vec<_> = contacts.into_iter().map(contact).collect();
            match cards.len() {
                0 => return Err(WaException::invalid("no contacts to send")),
                1 => out.contact_message = MessageField::some(cards.remove(0)),
                count => {
                    let mut inner = m::ContactsArrayMessage::default();
                    inner.display_name = Some(format!("{count} contacts"));
                    inner.contacts = cards;
                    out.contacts_array_message = MessageField::some(inner);
                }
            }
        }
        Outgoing::GroupInvite { group, code, name, caption, expires, thumbnail } => {
            let mut inner = m::GroupInviteMessage::default();
            inner.group_jid = Some(plain(&jid(&group)?));
            inner.invite_code = Some(code);
            inner.group_name = Some(name);
            inner.caption = caption;
            inner.invite_expiration = expires.map(|t| t.timestamp());
            inner.jpeg_thumbnail = thumbnail.map(Into::into);
            out.group_invite_message = MessageField::some(inner);
        }
        Outgoing::Proto { bytes } => out = wa::Message::decode_from_slice(&bytes).map_err(|e| WaException::invalid(e.to_string()))?,
    }
    Ok(out)
}

/// Adds the reply, mentions and the rest of the options.
pub fn apply(message: &mut wa::Message, to: &Jid, options: &SendOptions) -> Result<()> {
    let mut context = match &options.reply_to {
        Some(quoted) => {
            let proto = wa::Message::decode_from_slice(&quoted.proto).map_err(|e| WaException::invalid(e.to_string()))?;
            let chat = jid(&quoted.key.chat)?;
            let sender = quoted.key.sender.as_deref().map(jid).transpose()?.unwrap_or_else(|| chat.clone());
            wacore::proto_helpers::build_quote_context_with_info(quoted.key.id.clone(), &sender, &chat, to, &proto)
        }
        None => wa::ContextInfo::default(),
    };
    context.mentioned_jid = options.mentions.iter().map(|t| Ok(plain(&jid(t)?))).collect::<Result<_>>()?;
    if options.mention_everyone {
        context.non_jid_mentions = Some(1);
    }
    if let Some(seconds) = options.disappears_after {
        context.expiration = Some(seconds);
    }
    if context != wa::ContextInfo::default() && !message.set_context_info(context) {
        return Err(WaException::invalid("this kind of message cannot carry a reply or mentions"));
    }
    if options.view_once {
        if let Some(image) = message.image_message.as_option_mut() {
            image.view_once = Some(true);
        } else if let Some(video) = message.video_message.as_option_mut() {
            video.view_once = Some(true);
        } else if let Some(audio) = message.audio_message.as_option_mut() {
            audio.view_once = Some(true);
        } else {
            return Err(WaException::invalid("only a photo, video or voice message can be view-once"));
        }
        let mut wrapper = m::FutureProofMessage::default();
        wrapper.message = MessageField::some(std::mem::take(message));
        message.view_once_message_v2 = MessageField::some(wrapper);
    }
    Ok(())
}

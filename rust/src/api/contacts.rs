use crate::api::error::WaException;
use crate::api::message::Message;
use crate::convert::*;
use crate::engine::Engine;
use flutter_rust_bridge::frb;
use whatsapp_rust::features::*;
use whatsapp_rust::prelude::*;
use whatsapp_rust::wacore;
use whatsapp_rust::wacore_binary::JidExt as _;

/// Whether a phone number uses WhatsApp.
#[frb(dart_metadata = ("freezed"))]
#[derive(Debug, Clone)]
pub struct NumberCheck {
    /// The address you asked about.
    pub id: String,
    pub exists: bool,
    pub lid: Option<String>,
    pub business: bool,
    pub username: Option<String>,
}

#[frb(dart_metadata = ("freezed"))]
#[derive(Debug, Clone)]
pub struct PersonInfo {
    pub id: String,
    pub phone: Option<String>,
    pub lid: Option<String>,
    pub username: Option<String>,
    /// The "about" text, if their privacy settings show it to you.
    pub about: Option<String>,
    /// Changes when the picture does.
    pub picture_id: Option<String>,
    pub business: bool,
    /// The ids of their devices; 0 is the phone.
    pub devices: Vec<u16>,
}

#[frb(dart_metadata = ("freezed"))]
#[derive(Debug, Clone)]
pub struct Picture {
    /// Changes when the picture does.
    pub id: String,
    /// A JPEG; the address expires after a while.
    pub url: String,
}

/// The two addresses of one person.
#[frb(dart_metadata = ("freezed"))]
#[derive(Debug, Clone)]
pub struct Addresses {
    pub phone: String,
    pub lid: String,
}

/// An AI character you can chat with.
#[frb(dart_metadata = ("freezed"))]
#[derive(Debug, Clone)]
pub struct Bot {
    pub id: String,
    pub persona: String,
    pub title: Option<String>,
    pub section: Option<String>,
}

/// People, by phone number or id.
#[frb(opaque)]
pub struct Contacts {
    pub(crate) engine: Engine,
}

impl Contacts {
    /// Which of these phone numbers use WhatsApp.
    pub async fn check(&self, numbers: Vec<String>) -> Result<Vec<NumberCheck>, WaException> {
        let found = self.engine.get()?.contacts().is_on_whatsapp(&jids(&numbers)?).await?;
        Ok(found
            .iter()
            .map(|r| NumberCheck {
                id: plain(&r.jid),
                exists: r.is_registered,
                lid: r.lid.as_ref().map(plain),
                business: r.is_business,
                username: r.username.as_ref().map(|n| n.to_string()),
            })
            .collect())
    }

    pub async fn info(&self, ids: Vec<String>) -> Result<Vec<PersonInfo>, WaException> {
        let found = self.engine.get()?.contacts().get_user_info(&jids(&ids)?).await?;
        Ok(found.into_values().map(info).collect())
    }

    /// Finds someone by username. Some usernames need a `key` their owner gives out.
    pub async fn find_username(&self, username: String, key: Option<String>) -> Result<Option<PersonInfo>, WaException> {
        match self.engine.get()?.contacts().find_by_username(username.trim_start_matches('@'), key.as_deref()).await? {
            UsernameLookup::Found(user) => Ok(Some(PersonInfo {
                id: plain(&user.jid),
                phone: user.pn_jid.as_ref().map(plain),
                lid: user.jid.is_lid().then(|| plain(&user.jid)),
                username: user.username.map(|n| n.to_string()),
                about: None,
                picture_id: None,
                business: user.is_business,
                devices: vec![],
            })),
            UsernameLookup::KeyRequired { .. } => Err(WaException::rejected("this username needs a key")),
            _ => Ok(None),
        }
    }

    /// The phone number and private id of someone, once this device has seen both.
    pub async fn addresses(&self, id: String) -> Result<Option<Addresses>, WaException> {
        let found = self.engine.get()?.get_lid_pn_entry(&jid(&id)?).await?;
        Ok(found.map(|e| Addresses { phone: plain(&Jid::pn(e.phone_number.as_ref())), lid: plain(&Jid::lid(e.lid.as_ref())) }))
    }

    /// The picture of a person or group, or null if they have none or hide it from you.
    pub async fn picture(&self, id: String, full: bool) -> Result<Option<Picture>, WaException> {
        let id = jid(&id)?;
        let target = if id.is_group() { ProfilePictureTarget::Group(&id) } else { ProfilePictureTarget::Contact(&id) };
        let size = if full { ProfilePictureType::Full } else { ProfilePictureType::Preview };
        Ok(match self.engine.get()?.pictures().lookup(ProfilePictureRequest::new(target, size)).await? {
            ProfilePictureLookup::Found(picture) => Some(Picture { id: picture.id, url: picture.url }),
            _ => None,
        })
    }

    /// Reports whether someone is online, as [PresenceChangedEvent]. Only works while you are
    /// online yourself, and if their privacy settings allow it.
    pub async fn watch(&self, id: String) -> Result<(), WaException> {
        Ok(self.engine.get()?.presence().subscribe(jid(&id)?).await?)
    }

    pub async fn unwatch(&self, id: String) -> Result<(), WaException> {
        Ok(self.engine.get()?.presence().unsubscribe(&jid(&id)?).await?)
    }

    pub async fn block(&self, id: String) -> Result<(), WaException> {
        Ok(self.engine.get()?.blocking().block(&jid(&id)?).await?)
    }

    pub async fn unblock(&self, id: String) -> Result<(), WaException> {
        Ok(self.engine.get()?.blocking().unblock(&jid(&id)?).await?)
    }

    /// Everyone you blocked.
    pub async fn blocked(&self) -> Result<Vec<String>, WaException> {
        Ok(self.engine.get()?.blocking().get_blocklist().await?.iter().map(|e| plain(&e.jid)).collect())
    }

    /// Saves someone in WhatsApp's contacts, and with `onPhone` in the phone's address book.
    pub async fn save(&self, id: String, name: String, first_name: Option<String>, on_phone: bool) -> Result<(), WaException> {
        Ok(self.engine.get()?.chat_actions().save_contact(&jid(&id)?, Some(name), first_name, on_phone).await?)
    }

    pub async fn remove(&self, id: String) -> Result<(), WaException> {
        Ok(self.engine.get()?.chat_actions().remove_contact(&jid(&id)?).await?)
    }

    /// Reports a message to WhatsApp. The message is sent along.
    pub async fn report(&self, message: Message) -> Result<(), WaException> {
        use wacore::types::spam_report::{SpamFlow, SpamReportRequest};
        let chat = jid(&message.key.chat)?;
        let sender = message.key.sender.as_deref().map(jid).transpose()?;
        let mut request = SpamReportRequest::default();
        request.message_id = message.key.id;
        request.message_timestamp = message.timestamp.timestamp() as u64;
        request.raw_message = Some(message.proto);
        request.spam_flow = if chat.is_status_broadcast() { SpamFlow::StatusReport } else { SpamFlow::MessageMenu };
        if chat.is_group() {
            request.participant_jid = sender;
            request.group_jid = Some(chat);
        } else {
            request.from_jid = Some(sender.unwrap_or(chat));
        }
        self.engine.get()?.send_spam_report(request).await?;
        Ok(())
    }

    /// The AI characters WhatsApp offers in your country.
    pub async fn bots(&self) -> Result<Vec<Bot>, WaException> {
        let found = self.engine.get()?.bots().list().await?;
        let bots = found.sections.into_iter().flat_map(|section| {
            let name = section.name;
            section.bots.into_iter().map(move |b| Bot { id: plain(&b.jid), persona: b.persona_id, title: b.card_title, section: name.clone() })
        });
        Ok(bots.collect())
    }
}

fn info(value: UserInfo) -> PersonInfo {
    let is_lid = value.jid.is_lid();
    PersonInfo {
        id: plain(&value.jid),
        phone: value.pn_jid.as_ref().or((!is_lid).then_some(&value.jid)).map(plain),
        lid: value.lid.as_ref().or(is_lid.then_some(&value.jid)).map(plain),
        username: value.username.map(|n| n.to_string()),
        about: value.status,
        picture_id: value.picture_id,
        business: value.is_business,
        devices: value.devices,
    }
}

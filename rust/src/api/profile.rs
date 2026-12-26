use crate::api::error::WaException;
use crate::api::messages::MediaSource;
use crate::convert::*;
use crate::engine::Engine;
use crate::outgoing;
use chrono::{DateTime, Utc};
use flutter_rust_bridge::frb;
use std::time::Duration;
use wacore::iq::privacy::{DisallowedListAction, DisallowedListUpdate, DisallowedListUserEntry, PrivacyCategory, PrivacyValue};
use whatsapp_rust::features::*;
use whatsapp_rust::wacore;

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum PrivacySetting {
    LastSeen,
    /// Takes [PrivacyChoice.everyone] or [PrivacyChoice.sameAsLastSeen].
    Online,
    ProfilePicture,
    About,
    /// Who may add you to groups.
    Groups,
    /// Takes [PrivacyChoice.everyone] or [PrivacyChoice.nobody].
    ReadReceipts,
    /// Takes [PrivacyChoice.everyone] or [PrivacyChoice.known].
    Calls,
    Messages,
    /// WhatsApp's strict account protection. Takes [PrivacyChoice.disabled] or
    /// [PrivacyChoice.enabled].
    StrictProtection,
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum PrivacyChoice {
    Everyone,
    Contacts,
    /// Your contacts, except some.
    ContactsExcept,
    Nobody,
    SameAsLastSeen,
    /// People you know.
    Known,
    Disabled,
    Enabled,
    /// A choice this package does not know yet.
    Other,
}

#[frb(dart_metadata = ("freezed"))]
#[derive(Debug, Clone)]
pub struct Privacy {
    pub setting: PrivacySetting,
    pub choice: PrivacyChoice,
}

/// How many new conversations WhatsApp lets this account start.
#[frb(dart_metadata = ("freezed"))]
#[derive(Debug, Clone)]
pub struct NewChatLimit {
    /// Null without a limit.
    pub total: Option<u32>,
    pub used: Option<u32>,
    pub resets: Option<DateTime<Utc>>,
    /// WhatsApp currently stops this account from writing to new people.
    pub blocked: bool,
}

/// Your own profile and settings.
#[frb(opaque)]
pub struct Profile {
    pub(crate) engine: Engine,
}

impl Profile {
    /// The name people see who do not have you in their contacts.
    #[frb(sync, getter)]
    pub fn name(&self) -> String {
        self.engine.get().map(|engine| engine.push_name()).unwrap_or_default()
    }

    pub async fn set_name(&self, name: String) -> Result<(), WaException> {
        // If it could not be synced yet, the engine does that later.
        let _ = self.engine.get()?.profile().set_push_name(&name).await?;
        Ok(())
    }

    pub async fn set_about(&self, text: String) -> Result<(), WaException> {
        Ok(self.engine.get()?.profile().set_status_text(&text).await?)
    }

    /// The short note at your picture. It goes away after `seconds`, or stays.
    pub async fn set_note(&self, text: String, emoji: Option<String>, seconds: Option<u32>) -> Result<(), WaException> {
        let expiry = seconds.map_or(TextStatusExpiry::Never, |s| TextStatusExpiry::After(Duration::from_secs(s.into())));
        Ok(self.engine.get()?.profile().set_text_status(&text, emoji.as_deref(), expiry).await?)
    }

    pub async fn clear_note(&self) -> Result<(), WaException> {
        Ok(self.engine.get()?.profile().clear_text_status().await?)
    }

    /// Any common picture format; it is cropped to a square.
    pub async fn set_picture(&self, picture: MediaSource) -> Result<(), WaException> {
        let data = outgoing::square(&outgoing::read(picture).await?)?;
        self.engine.get()?.profile().set_profile_picture(data).await?;
        Ok(())
    }

    pub async fn remove_picture(&self) -> Result<(), WaException> {
        self.engine.get()?.profile().remove_profile_picture().await?;
        Ok(())
    }

    /// Shows you as online or offline. While you are online your phone gets no notifications.
    pub async fn set_online(&self, online: bool) -> Result<(), WaException> {
        let status = if online { PresenceStatus::Available } else { PresenceStatus::Unavailable };
        Ok(self.engine.get()?.presence().set(status).await?)
    }

    pub async fn privacy(&self) -> Result<Vec<Privacy>, WaException> {
        let found = self.engine.get()?.fetch_privacy_settings().await?;
        let known = found.settings.iter().filter_map(|s| {
            let setting = match s.category {
                PrivacyCategory::Last => PrivacySetting::LastSeen,
                PrivacyCategory::Online => PrivacySetting::Online,
                PrivacyCategory::Profile => PrivacySetting::ProfilePicture,
                PrivacyCategory::Status => PrivacySetting::About,
                PrivacyCategory::GroupAdd => PrivacySetting::Groups,
                PrivacyCategory::ReadReceipts => PrivacySetting::ReadReceipts,
                PrivacyCategory::CallAdd => PrivacySetting::Calls,
                PrivacyCategory::Messages => PrivacySetting::Messages,
                PrivacyCategory::DefenseMode => PrivacySetting::StrictProtection,
                _ => return None,
            };
            let choice = match s.value {
                PrivacyValue::All => PrivacyChoice::Everyone,
                PrivacyValue::Contacts => PrivacyChoice::Contacts,
                PrivacyValue::ContactBlacklist => PrivacyChoice::ContactsExcept,
                PrivacyValue::None => PrivacyChoice::Nobody,
                PrivacyValue::MatchLastSeen => PrivacyChoice::SameAsLastSeen,
                PrivacyValue::Known => PrivacyChoice::Known,
                PrivacyValue::Off => PrivacyChoice::Disabled,
                PrivacyValue::OnStandard => PrivacyChoice::Enabled,
                _ => PrivacyChoice::Other,
            };
            Some(Privacy { setting, choice })
        });
        Ok(known.collect())
    }

    pub async fn set_privacy(&self, setting: PrivacySetting, choice: PrivacyChoice) -> Result<(), WaException> {
        let value = match choice {
            PrivacyChoice::Everyone => PrivacyValue::All,
            PrivacyChoice::Contacts => PrivacyValue::Contacts,
            PrivacyChoice::Nobody => PrivacyValue::None,
            PrivacyChoice::SameAsLastSeen => PrivacyValue::MatchLastSeen,
            PrivacyChoice::Known => PrivacyValue::Known,
            PrivacyChoice::Disabled => PrivacyValue::Off,
            PrivacyChoice::Enabled => PrivacyValue::OnStandard,
            PrivacyChoice::ContactsExcept => return Err(WaException::invalid("use hideFrom for your contacts except some")),
            PrivacyChoice::Other => return Err(WaException::invalid("choose one of the other values")),
        };
        self.engine.get()?.set_privacy_setting(category(setting), value).await?;
        Ok(())
    }

    /// Chooses [PrivacyChoice.contactsExcept], and who the exceptions are. WhatsApp checks that you
    /// changed the latest list: pass the `version` the last call returned for this setting.
    pub async fn hide_from(&self, setting: PrivacySetting, add: Vec<String>, remove: Vec<String>, version: Option<String>) -> Result<Option<String>, WaException> {
        let engine = self.engine.get()?;
        let mut users = Vec::new();
        for (people, action) in [(add, DisallowedListAction::Add), (remove, DisallowedListAction::Remove)] {
            for person in people {
                let person = jid(&person)?;
                let known = engine.get_lid_pn_entry(&person).await?;
                let (jid, pn_jid) = match known {
                    Some(e) => (whatsapp_rust::Jid::lid(e.lid.as_ref()), Some(whatsapp_rust::Jid::pn(e.phone_number.as_ref()))),
                    None => (person, None),
                };
                users.push(DisallowedListUserEntry { action, jid, pn_jid });
            }
        }
        let update = DisallowedListUpdate { dhash: version.unwrap_or_else(|| "none".into()), users };
        Ok(engine.set_privacy_disallowed_list(category(setting), update).await?.dhash)
    }

    /// Seconds until messages in new chats disappear; 0 keeps them.
    pub async fn set_default_disappearing(&self, seconds: u32) -> Result<(), WaException> {
        Ok(self.engine.get()?.set_default_disappearing_mode(seconds).await?)
    }

    /// Whether your phone and other devices make link previews.
    pub async fn set_link_previews(&self, enabled: bool) -> Result<(), WaException> {
        Ok(self.engine.get()?.app_state_settings().set_link_previews_disabled(!enabled).await?)
    }

    pub async fn username(&self) -> Result<Option<String>, WaException> {
        Ok(self.engine.get()?.mex().get_username().await?.and_then(|u| u.username))
    }

    pub async fn new_chat_limit(&self) -> Result<NewChatLimit, WaException> {
        let engine = self.engine.get()?;
        let mex = engine.mex();
        let limit = mex.fetch_new_chat_message_capping_info().await?;
        let lock = mex.fetch_reachout_timelock().await?;
        Ok(NewChatLimit {
            total: limit.total_quota.map(small),
            used: limit.used_quota.map(small),
            resets: limit.cycle_end_timestamp.filter(|&t| t > 0).map(seconds),
            blocked: lock.is_active.unwrap_or_default(),
        })
    }
}

fn category(setting: PrivacySetting) -> PrivacyCategory {
    match setting {
        PrivacySetting::LastSeen => PrivacyCategory::Last,
        PrivacySetting::Online => PrivacyCategory::Online,
        PrivacySetting::ProfilePicture => PrivacyCategory::Profile,
        PrivacySetting::About => PrivacyCategory::Status,
        PrivacySetting::Groups => PrivacyCategory::GroupAdd,
        PrivacySetting::ReadReceipts => PrivacyCategory::ReadReceipts,
        PrivacySetting::Calls => PrivacyCategory::CallAdd,
        PrivacySetting::Messages => PrivacyCategory::Messages,
        PrivacySetting::StrictProtection => PrivacyCategory::DefenseMode,
    }
}

use crate::api::error::WaException;
use crate::api::message::{Message, MessageKey};
use crate::api::messages::Outgoing;
use crate::convert::*;
use crate::engine::{Engine, result};
use crate::outgoing;
use flutter_rust_bridge::frb;
use wa::sync_action_value::status_privacy_action::StatusDistributionMode as Mode;
use whatsapp_rust::features::*;
use whatsapp_rust::prelude::*;

/// Who sees your status updates, as chosen on the phone.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum StatusAudience {
    /// All your contacts.
    Contacts,
    /// Your contacts except the listed people.
    ContactsExcept,
    /// Only the listed people.
    Only,
}

#[frb(dart_metadata = ("freezed"))]
#[derive(Debug, Clone)]
pub struct StatusPrivacy {
    pub audience: StatusAudience,
    pub people: Vec<String>,
}

/// How a text status looks.
#[frb]
#[derive(Debug, Clone)]
pub struct StatusStyle {
    /// 0xAARRGGBB, like Flutter's `Color`; dark green by default. The text is white.
    #[frb(default = 0xFF1F7A63)]
    pub background: u32,
    #[frb(default = "StatusFont.system")]
    pub font: StatusFont,
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum StatusFont {
    System,
    SystemText,
    Script,
    SystemBold,
    MorningBreeze,
    Calistoga,
    Exo2,
    CourierPrime,
}

/// Status updates, which disappear after a day. Those of others arrive as messages in the chat
/// `status@broadcast`; react and mark them as read like any message.
#[frb(opaque)]
pub struct StatusFeed {
    pub(crate) engine: Engine,
}

impl StatusFeed {
    /// Posts a text, photo, video or voice message for `recipients`. WhatsApp keeps no list
    /// for you: pass the contacts who may see it, see [StatusFeed.privacy].
    pub async fn post(&self, content: Outgoing, recipients: Vec<String>, style: Option<StatusStyle>) -> Result<Message, WaException> {
        let engine = self.engine.get()?;
        let to = Jid::status_broadcast();
        let mut message = outgoing::build(&engine, &to, content).await?;
        if let Some(text) = message.extended_text_message.as_option_mut() {
            use wa::message::extended_text_message::FontType;
            let style = style.unwrap_or(StatusStyle { background: 0xFF1F7A63, font: StatusFont::System });
            text.background_argb = Some(style.background);
            text.text_argb = Some(0xFFFFFFFF);
            text.font = Some(match style.font {
                StatusFont::System => FontType::SYSTEM,
                StatusFont::SystemText => FontType::SYSTEM_TEXT,
                StatusFont::Script => FontType::FB_SCRIPT,
                StatusFont::SystemBold => FontType::SYSTEM_BOLD,
                StatusFont::MorningBreeze => FontType::MORNINGBREEZE_REGULAR,
                StatusFont::Calistoga => FontType::CALISTOGA_REGULAR,
                StatusFont::Exo2 => FontType::EXO2_EXTRABOLD,
                StatusFont::CourierPrime => FontType::COURIERPRIME_BOLD,
            });
        }
        let sent = engine.status().send_raw(message, &jids(&recipients)?, self.options()).await?;
        Ok(result(&engine, &sent))
    }

    /// Takes a status back. Pass the same recipients as when posting it.
    pub async fn delete(&self, key: MessageKey, recipients: Vec<String>) -> Result<(), WaException> {
        self.engine.get()?.status().revoke(MessageId::new(&key.id)?, &jids(&recipients)?, self.options()).await?;
        Ok(())
    }

    fn options(&self) -> StatusSendOptions {
        let setting = match self.privacy().map(|p| p.audience) {
            Some(StatusAudience::ContactsExcept) => StatusPrivacySetting::DenyList,
            Some(StatusAudience::Only) => StatusPrivacySetting::AllowList,
            _ => StatusPrivacySetting::Contacts,
        };
        StatusSendOptions::default().with_privacy(setting)
    }

    /// The choice on the phone, or null before the phone sent it.
    #[frb(sync, getter)]
    pub fn privacy(&self) -> Option<StatusPrivacy> {
        let action = self.engine.get().ok()?.status().audience()?;
        let audience = match action.mode.as_ref().and_then(|m| m.as_known())? {
            Mode::CONTACTS => StatusAudience::Contacts,
            Mode::DENY_LIST => StatusAudience::ContactsExcept,
            _ => StatusAudience::Only,
        };
        Some(StatusPrivacy { audience, people: action.user_jid.clone() })
    }

    /// Hides or shows the updates of a person.
    pub async fn set_muted(&self, person: String, muted: bool) -> Result<(), WaException> {
        Ok(self.engine.get()?.chat_actions().set_user_status_mute(&jid(&person)?, muted).await?)
    }
}

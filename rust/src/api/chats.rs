use crate::api::error::WaException;
use crate::api::events::TypingState;
use crate::api::message::Message;
use crate::convert::*;
use crate::engine::{Engine, Target};
use chrono::{DateTime, Utc};
use flutter_rust_bridge::frb;
use whatsapp_rust::features::*;

/// What you do with chats in the chat list. Your phone and other devices follow.
///
/// Some calls take the chat's last message, so that a message which arrives at the same moment is
/// not lost. Pass it when you know it.
#[frb(opaque)]
pub struct Chats {
    pub(crate) engine: Engine,
}

impl Chats {
    /// At most three chats can be pinned.
    pub async fn set_pinned(&self, chat: String, pinned: bool) -> Result<(), WaException> {
        let engine = self.engine.get()?;
        let (actions, chat) = (engine.chat_actions(), jid(&chat)?);
        Ok(if pinned { actions.pin_chat(&chat).await? } else { actions.unpin_chat(&chat).await? })
    }

    /// Mutes until a time, or forever.
    pub async fn mute(&self, chat: String, until: Option<DateTime<Utc>>) -> Result<(), WaException> {
        let engine = self.engine.get()?;
        let (actions, chat) = (engine.chat_actions(), jid(&chat)?);
        Ok(match until {
            Some(time) => actions.mute_chat_until(&chat, time.timestamp_millis()).await?,
            None => actions.mute_chat(&chat).await?,
        })
    }

    pub async fn unmute(&self, chat: String) -> Result<(), WaException> {
        Ok(self.engine.get()?.chat_actions().unmute_chat(&jid(&chat)?).await?)
    }

    pub async fn set_archived(&self, chat: String, archived: bool, last_message: Option<Message>) -> Result<(), WaException> {
        let engine = self.engine.get()?;
        let (actions, chat, range) = (engine.chat_actions(), jid(&chat)?, range(last_message)?);
        Ok(if archived { actions.archive_chat(&chat, range).await? } else { actions.unarchive_chat(&chat, range).await? })
    }

    /// Moves a chat to the locked folder, or back.
    pub async fn set_locked(&self, chat: String, locked: bool) -> Result<(), WaException> {
        let engine = self.engine.get()?;
        let (actions, chat) = (engine.chat_actions(), jid(&chat)?);
        Ok(if locked { actions.lock_chat(&chat).await? } else { actions.unlock_chat(&chat).await? })
    }

    /// Marks a chat as read or unread in the chat list. Blue ticks come from [Messages.markRead].
    pub async fn set_read(&self, chat: String, read: bool, last_message: Option<Message>) -> Result<(), WaException> {
        Ok(self.engine.get()?.chat_actions().mark_chat_as_read(&jid(&chat)?, read, range(last_message)?).await?)
    }

    /// Deletes a chat's messages on your devices.
    pub async fn clear(&self, chat: String, keep_starred: bool, delete_media: bool, last_message: Option<Message>) -> Result<(), WaException> {
        let mut options = ClearChatOptions::default();
        options.starred_messages = if keep_starred { StarredMessages::Keep } else { StarredMessages::Delete };
        options.media = if delete_media { MediaDeletion::Delete } else { MediaDeletion::Keep };
        Ok(self.engine.get()?.chat_actions().clear_chat_with_options(&jid(&chat)?, options, range(last_message)?).await?)
    }

    /// Deletes a chat on your devices.
    pub async fn delete(&self, chat: String, delete_media: bool, last_message: Option<Message>) -> Result<(), WaException> {
        Ok(self.engine.get()?.chat_actions().delete_chat(&jid(&chat)?, delete_media, range(last_message)?).await?)
    }

    /// Seconds until new messages disappear for both sides; 0 keeps them. WhatsApp offers 1, 7
    /// and 90 days. For a group use [Groups.setDisappearing].
    pub async fn set_disappearing(&self, chat: String, seconds: u32) -> Result<(), WaException> {
        self.engine.get()?.set_chat_disappearing_timer(jid(&chat)?, seconds).await?;
        Ok(())
    }

    /// Shows "typing…" or "recording…" in a chat. It ends by itself after a while, or when you send.
    pub async fn set_typing(&self, chat: String, state: TypingState) -> Result<(), WaException> {
        let state = match state {
            TypingState::Typing => ChatActivity::Typing,
            TypingState::Recording => ChatActivity::RecordingAudio,
            TypingState::Stopped => ChatActivity::Idle,
        };
        Ok(self.engine.get()?.chatstate().send(&jid(&chat)?, state).await?)
    }
}

fn range(last: Option<Message>) -> Result<Option<SyncActionMessageRange>, WaException> {
    let Some(last) = last else { return Ok(None) };
    let target = Target::new(&last.key)?;
    let time = last.timestamp.timestamp();
    Ok(Some(message_range(time, None, [(target.message()?, time)])))
}

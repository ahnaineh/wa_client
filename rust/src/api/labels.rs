use crate::api::error::WaException;
use crate::convert::*;
use crate::engine::Engine;
use flutter_rust_bridge::frb;
use whatsapp_rust::prelude::*;

/// A WhatsApp Business label, or a personal list, with its chats.
#[frb(dart_metadata = ("freezed"))]
#[derive(Debug, Clone)]
pub struct Label {
    pub id: String,
    pub name: String,
    /// One of WhatsApp's 20 colors, from 0.
    pub color: i32,
    /// The chats it is on.
    pub chats: Vec<String>,
}

/// Labels of WhatsApp Business.
#[frb(opaque)]
pub struct Labels {
    pub(crate) engine: Engine,
}

impl Labels {
    pub async fn list(&self) -> Result<Vec<Label>, WaException> {
        let engine = self.engine.get()?;
        let labels = engine.labels();
        labels.guard()?.rebuild_if_uninitialized().await?;
        let view = labels.view().await?;
        Ok(view
            .labels
            .iter()
            .map(|l| Label {
                id: l.id.clone(),
                name: l.name.clone(),
                color: l.color.unwrap_or_default(),
                chats: view.memberships.iter().filter(|m| m.label_id == l.id).map(|m| plain(&m.chat_jid)).collect(),
            })
            .collect())
    }

    /// Makes a label and returns its id.
    pub async fn create(&self, name: String, color: i32) -> Result<String, WaException> {
        let engine = self.engine.get()?;
        let labels = engine.labels();
        labels.guard()?.rebuild_if_uninitialized().await?;
        // Deleted ones count: their number must not come back to life.
        let highest = labels.view_all().await?.labels.iter().filter_map(|l| l.id.parse::<u32>().ok()).max().unwrap_or(0);
        let id = (highest + 1).to_string();
        labels.create_label(&id, &name, color).await?;
        Ok(id)
    }

    /// Changes the name and color of a label.
    pub async fn change(&self, id: String, name: String, color: i32) -> Result<(), WaException> {
        Ok(self.engine.get()?.labels().create_label(&id, &name, color).await?)
    }

    pub async fn delete(&self, id: String) -> Result<(), WaException> {
        Ok(self.engine.get()?.labels().delete_label(&id).await?)
    }

    /// Puts a label on a chat, or on one message in it.
    pub async fn add(&self, label: String, chat: String, message_id: Option<String>) -> Result<(), WaException> {
        let engine = self.engine.get()?;
        let (labels, chat) = (engine.labels(), jid(&chat)?);
        Ok(match message_id {
            Some(message) => labels.add_message_label(&label, &chat, &MessageId::new(&message)?).await?,
            None => labels.add_chat_label(&label, &chat).await?,
        })
    }

    pub async fn remove(&self, label: String, chat: String, message_id: Option<String>) -> Result<(), WaException> {
        let engine = self.engine.get()?;
        let (labels, chat) = (engine.labels(), jid(&chat)?);
        Ok(match message_id {
            Some(message) => labels.remove_message_label(&label, &chat, &MessageId::new(&message)?).await?,
            None => labels.remove_chat_label(&label, &chat).await?,
        })
    }
}

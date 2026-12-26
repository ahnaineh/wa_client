use crate::api::error::WaException;
use crate::api::events::ReactionCount;
use crate::api::groups::code;
use crate::api::message::{Message, MessageKey};
use crate::api::messages::MediaSource;
use crate::convert::*;
use crate::engine::Engine;
use crate::incoming::{self, hex};
use crate::outgoing;
use chrono::{DateTime, Utc};
use flutter_rust_bridge::frb;
use whatsapp_rust::features::*;

#[frb(dart_metadata = ("freezed"))]
#[derive(Debug, Clone)]
pub struct Channel {
    pub id: String,
    pub name: String,
    pub description: Option<String>,
    pub followers: u32,
    pub verified: bool,
    pub picture_url: Option<String>,
    /// The link to share.
    pub link: Option<String>,
    pub role: Option<ChannelRole>,
    pub created: Option<DateTime<Utc>>,
    pub muted: bool,
    /// WhatsApp took the channel down, at least in your country.
    pub suspended: bool,
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum ChannelRole {
    Owner,
    Admin,
    Follower,
    /// You do not follow the channel.
    Guest,
}

#[frb]
#[derive(Debug, Clone)]
pub struct ChannelMessage {
    /// Null for a message that was deleted.
    pub message: Option<Message>,
    pub server_id: u32,
    pub timestamp: DateTime<Utc>,
    pub reactions: Vec<ReactionCount>,
    /// Votes per option hash.
    pub votes: Vec<ReactionCount>,
    pub views: Option<u32>,
    pub forwards: Option<u32>,
    pub edited: bool,
}

#[frb(dart_metadata = ("freezed"))]
#[derive(Debug, Clone)]
pub struct ChannelFollower {
    pub id: String,
    pub phone: Option<String>,
    pub name: Option<String>,
    pub role: Option<ChannelRole>,
    pub since: Option<DateTime<Utc>>,
}

/// Channels. Send, react and edit with [Messages] and a channel's id.
#[frb(opaque)]
pub struct Channels {
    pub(crate) engine: Engine,
}

impl Channels {
    /// The channels you follow or run.
    pub async fn list(&self) -> Result<Vec<Channel>, WaException> {
        Ok(self.engine.get()?.newsletter().list_subscribed().await?.into_iter().map(channel).collect())
    }

    pub async fn info(&self, id: String) -> Result<Channel, WaException> {
        Ok(channel(self.engine.get()?.newsletter().get_metadata(&jid(&id)?).await?))
    }

    /// The channel behind a link or its code.
    pub async fn preview(&self, link: String) -> Result<Channel, WaException> {
        Ok(channel(self.engine.get()?.newsletter().get_metadata_by_invite(code(&link)).await?))
    }

    pub async fn follow(&self, id: String) -> Result<Channel, WaException> {
        Ok(channel(self.engine.get()?.newsletter().join(&jid(&id)?).await?))
    }

    pub async fn unfollow(&self, id: String) -> Result<(), WaException> {
        Ok(self.engine.get()?.newsletter().leave(&jid(&id)?).await?)
    }

    pub async fn create(&self, name: String, description: Option<String>) -> Result<Channel, WaException> {
        Ok(channel(self.engine.get()?.newsletter().create(&name, description.as_deref()).await?))
    }

    /// Changes what is given.
    pub async fn update(&self, id: String, name: Option<String>, description: Option<String>) -> Result<Channel, WaException> {
        Ok(channel(self.engine.get()?.newsletter().update(&jid(&id)?, name.as_deref(), description.as_deref()).await?))
    }

    /// Any common picture format; it is cropped to a square.
    pub async fn set_picture(&self, id: String, picture: MediaSource) -> Result<Channel, WaException> {
        let data = outgoing::square(&outgoing::read(picture).await?)?;
        Ok(channel(self.engine.get()?.newsletter().set_picture(&jid(&id)?, &data).await?))
    }

    pub async fn remove_picture(&self, id: String) -> Result<Channel, WaException> {
        Ok(channel(self.engine.get()?.newsletter().remove_picture(&jid(&id)?).await?))
    }

    /// Deletes your channel for good.
    pub async fn delete(&self, id: String) -> Result<(), WaException> {
        Ok(self.engine.get()?.newsletter().delete(&jid(&id)?).await?)
    }

    /// Whether you hear about new posts.
    pub async fn set_muted(&self, id: String, muted: bool) -> Result<(), WaException> {
        Ok(self.engine.get()?.newsletter().set_admin_mute(&jid(&id)?, muted).await?)
    }

    /// Whether you hear about what followers do in your own channel.
    pub async fn set_activity_muted(&self, id: String, muted: bool) -> Result<(), WaException> {
        Ok(self.engine.get()?.newsletter().set_follower_mute(&jid(&id)?, muted).await?)
    }

    /// Gives your channel to one of its admins.
    pub async fn transfer(&self, id: String, new_owner: String) -> Result<(), WaException> {
        Ok(self.engine.get()?.newsletter().change_owner(&jid(&id)?, &jid(&new_owner)?).await?)
    }

    pub async fn demote(&self, id: String, admin: String) -> Result<(), WaException> {
        Ok(self.engine.get()?.newsletter().demote_admin(&jid(&id)?, &jid(&admin)?).await?)
    }

    /// The latest followers of your channel.
    pub async fn followers(&self, id: String, count: u32) -> Result<Vec<ChannelFollower>, WaException> {
        let found = self.engine.get()?.newsletter().get_followers(&jid(&id)?, count).await?;
        Ok(found
            .into_iter()
            .map(|f| ChannelFollower {
                id: plain(&f.jid),
                phone: f.phone_jid.as_ref().map(plain),
                name: f.display_name,
                role: f.role.as_ref().and_then(role),
                since: f.follow_time.map(|t| seconds(t as i64)),
            })
            .collect())
    }

    /// Messages, newest first: the latest, or those `before` a server id.
    pub async fn messages(&self, id: String, count: u32, before: Option<u32>) -> Result<Vec<ChannelMessage>, WaException> {
        let chat = jid(&id)?;
        let found = self.engine.get()?.newsletter().get_messages(&chat, count, before.map(u64::from)).await?;
        let mut out: Vec<_> = found
            .into_iter()
            .map(|m| {
                let server_id = small(m.server_id);
                let key = MessageKey {
                    chat: plain(&chat),
                    id: m.message_id.as_ref().map(|i| i.to_string()).unwrap_or_default(),
                    sender: None,
                    from_me: m.is_sender,
                    server_id: Some(server_id),
                };
                let timestamp = seconds(m.timestamp as i64);
                ChannelMessage {
                    message: m.message.as_ref().map(|proto| incoming::message(key, timestamp, proto, &[])),
                    server_id,
                    timestamp,
                    reactions: m.reactions.iter().map(|r| ReactionCount { key: r.code.clone(), count: small(r.count) }).collect(),
                    votes: m.votes.iter().map(|v| ReactionCount { key: hex(&v.option_hash), count: small(v.count) }).collect(),
                    views: m.views_count.map(small),
                    forwards: m.forwards_count.map(small),
                    edited: m.last_edit_timestamp_ms.is_some(),
                }
            })
            .collect();
        out.sort_by_key(|m| std::cmp::Reverse(m.server_id));
        Ok(out)
    }

    /// Reports new counts for a while, as [ChannelUpdatedEvent]. Returns for how many seconds; call it again then.
    pub async fn watch(&self, id: String) -> Result<u32, WaException> {
        Ok(small(self.engine.get()?.newsletter().subscribe_live_updates(jid(&id)?).await?))
    }
}

fn role(value: &NewsletterRole) -> Option<ChannelRole> {
    Some(match value {
        NewsletterRole::Owner => ChannelRole::Owner,
        NewsletterRole::Admin => ChannelRole::Admin,
        NewsletterRole::Subscriber => ChannelRole::Follower,
        NewsletterRole::Guest => ChannelRole::Guest,
        #[allow(unreachable_patterns)]
        _ => return None,
    })
}

fn channel(value: NewsletterMetadata) -> Channel {
    Channel {
        id: plain(&value.jid),
        name: value.name,
        description: value.description,
        followers: small(value.subscriber_count),
        verified: matches!(value.verification, NewsletterVerification::Verified),
        picture_url: value.picture_url.or(value.preview_url).map(|p| if p.starts_with('/') { format!("https://mmg.whatsapp.net{p}") } else { p }),
        link: value.invite_code.map(|c| if c.contains("://") { c } else { format!("https://whatsapp.com/channel/{c}") }),
        role: value.role.as_ref().and_then(role),
        created: value.creation_time.map(|t| seconds(t as i64)),
        muted: value.muted.unwrap_or_default(),
        suspended: !matches!(value.state, NewsletterState::Active),
    }
}

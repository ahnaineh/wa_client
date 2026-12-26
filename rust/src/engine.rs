//! Holds the engine where the bridge can share it.
use crate::api::error::{Result, WaErrorKind, WaException};
use crate::api::message::{Message, MessageKey};
use crate::convert::*;
use crate::{dispatch, incoming};
use std::sync::{Arc, RwLock};
use std::time::Duration;
use wacore::runtime::Runtime;
use whatsapp_rust::wacore_binary::JidExt as _;
use whatsapp_rust::{prelude::*, wacore};

/// Lets the bridge hold what a browser ties to its thread.
#[derive(Clone)]
pub struct OneThread<T>(pub T);
// SAFETY: without the `atomics` feature a wasm module has exactly one thread.
#[cfg(all(target_arch = "wasm32", not(target_feature = "atomics")))]
unsafe impl<T> Send for OneThread<T> {}
#[cfg(all(target_arch = "wasm32", not(target_feature = "atomics")))]
unsafe impl<T> Sync for OneThread<T> {}
impl<T> std::ops::Deref for OneThread<T> {
    type Target = T;
    fn deref(&self) -> &T {
        &self.0
    }
}

/// The engine, shared by everything that Dart holds, until the client is closed.
///
/// Dart lets go of its objects when it pleases, but the database has to be closed at once:
/// until then Windows neither deletes nor moves its file.
#[derive(Clone)]
pub struct Engine(Arc<RwLock<Option<OneThread<Arc<Client>>>>>);

impl Engine {
    pub fn new(client: Arc<Client>) -> Self {
        Self(Arc::new(RwLock::new(Some(OneThread(client)))))
    }

    pub fn get(&self) -> Result<OneThread<Arc<Client>>> {
        let closed = || WaException { kind: WaErrorKind::NotConnected, message: "this client was closed; open a new one".into(), code: None };
        self.0.read().unwrap().clone().ok_or_else(closed)
    }

    /// Lets go of the engine, which closes the database.
    pub async fn release(&self) {
        let Some(OneThread(mut client)) = self.0.write().unwrap().take() else { return };
        // Requests that were under way are still failing.
        for _ in 0..300 {
            match Arc::try_unwrap(client) {
                Ok(_) => return,
                Err(shared) => client = shared,
            }
            runtime().sleep(Duration::from_millis(10)).await;
        }
        log::warn!("something still uses the closed client");
    }
}

/// Runs something in the background.
#[cfg(not(target_arch = "wasm32"))]
pub fn spawn(task: impl Future<Output = ()> + Send + 'static) {
    flutter_rust_bridge::spawn(task);
}
#[cfg(target_arch = "wasm32")]
pub fn spawn(task: impl Future<Output = ()> + 'static) {
    wasm_bindgen_futures::spawn_local(task);
}

/// Sleeps and spawns for the engine's helpers.
pub fn runtime() -> impl Runtime {
    #[cfg(not(target_arch = "wasm32"))]
    return whatsapp_rust::TokioRuntime;
    #[cfg(target_arch = "wasm32")]
    return crate::browser::BrowserRuntime;
}

/// A [`MessageKey`] in the engine's types, which it borrows.
pub struct Target {
    pub chat: Jid,
    pub sender: Option<Jid>,
    pub id: MessageId,
    pub from_me: bool,
    pub server_id: Option<u32>,
}

impl Target {
    pub fn new(key: &MessageKey) -> Result<Self> {
        Ok(Self {
            chat: jid(&key.chat)?,
            sender: key.sender.as_deref().map(jid).transpose()?,
            id: MessageId::new(&key.id)?,
            from_me: key.from_me,
            server_id: key.server_id,
        })
    }

    pub fn message(&self) -> Result<MessageRef<'_>> {
        Ok(MessageRef::new(&self.chat, self.id.clone(), self.sender.as_ref(), self.from_me)?)
    }

    pub fn channel_id(&self) -> Result<u64> {
        self.server_id.map(u64::from).ok_or_else(|| WaException::invalid("this channel message has no server id yet"))
    }
}

/// What was just sent, as a [`Message`].
pub fn sent(client: &Client, to: &Jid, id: String, proto: &wa::Message) -> Message {
    let own = dispatch::own(client);
    let sender = if to.is_newsletter() { None } else { own.first().map(plain) };
    let key = MessageKey { chat: plain(to), id, sender, from_me: true, server_id: None };
    let now = time(whatsapp_rust::time::now_utc());
    let mut message = incoming::message(key, now, proto, &own);
    message.push_name = Some(client.push_name()).filter(|n| !n.is_empty());
    message
}

pub fn result(client: &Client, result: &SendResult) -> Message {
    sent(client, &result.to, result.message_id.to_string(), &result.message)
}

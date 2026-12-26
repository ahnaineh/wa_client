//! What a browser supplies to the engine: socket, HTTP, timers and clock.
use async_trait::async_trait;
use bytes::Bytes;
use std::{future::Future, pin::Pin, sync::Arc, time::Duration};
use wacore::net::*;
use wacore::runtime::{AbortHandle, Runtime};
use wasm_bindgen::{JsCast, prelude::*};
use wasm_bindgen_futures::{JsFuture, spawn_local};
use whatsapp_rust::{async_channel, wacore};

type LocalFuture = Pin<Box<dyn Future<Output = ()>>>;

struct DateNow;
impl wacore::time::TimeProvider for DateNow {
    fn now_millis(&self) -> i64 {
        js_sys::Date::now() as i64
    }
}
/// Never jumps when the computer's clock is set.
struct PerformanceNow(js_sys::Object, js_sys::Function);
// SAFETY: without the `atomics` feature a wasm module has exactly one thread.
unsafe impl Send for PerformanceNow {}
unsafe impl Sync for PerformanceNow {}
impl wacore::time::MonotonicProvider for PerformanceNow {
    fn now_nanos(&self) -> u64 {
        let millis = self.1.call0(&self.0).ok().and_then(|v| v.as_f64()).unwrap_or_default();
        (millis * 1e6) as u64
    }
}

pub fn install() {
    use js_sys::Reflect;
    // Without this a panic leaves no trace.
    std::panic::set_hook(Box::new(|info| web_sys::console::error_1(&format!("wa_client: {info}").into())));
    let _ = wacore::time::set_time_provider(DateNow);
    let clock = Reflect::get(&js_sys::global(), &"performance".into()).and_then(|p| Ok((Reflect::get(&p, &"now".into())?.dyn_into()?, p.dyn_into()?)));
    if let Ok((now, performance)) = clock {
        let _ = wacore::time::set_monotonic_provider(PerformanceNow(performance, now));
    }
}

pub struct BrowserRuntime;
#[async_trait(?Send)]
impl Runtime for BrowserRuntime {
    fn spawn(&self, future: LocalFuture) -> AbortHandle {
        let (future, handle) = futures::future::abortable(future);
        spawn_local(async move {
            let _ = future.await;
        });
        AbortHandle::new(move || handle.abort())
    }
    fn sleep(&self, duration: Duration) -> LocalFuture {
        Box::pin(gloo_timers::future::sleep(duration))
    }
    fn spawn_blocking(&self, f: Box<dyn FnOnce() + 'static>) -> LocalFuture {
        f();
        Box::pin(std::future::ready(()))
    }
    fn yield_now(&self) -> Option<LocalFuture> {
        Some(Box::pin(gloo_timers::future::sleep(Duration::ZERO)))
    }
    fn yield_frequency(&self) -> u32 {
        1
    }
}

fn failure(value: JsValue) -> TransportError {
    format!("{value:?}").into()
}

struct Socket {
    socket: web_sys::WebSocket,
    _callbacks: (Closure<dyn FnMut(web_sys::MessageEvent)>, Closure<dyn FnMut(web_sys::CloseEvent)>),
}
impl Drop for Socket {
    fn drop(&mut self) {
        self.socket.set_onmessage(None);
        self.socket.set_onclose(None);
        let _ = self.socket.close();
    }
}
#[async_trait(?Send)]
impl Transport for Socket {
    async fn send(&self, data: Bytes) -> Result<(), TransportError> {
        self.socket.send_with_u8_array(&data).map_err(failure)
    }
    async fn disconnect(&self) {
        let _ = self.socket.close();
    }
}

pub struct BrowserSocketFactory {
    pub url: Option<String>,
}
#[async_trait(?Send)]
impl TransportFactory for BrowserSocketFactory {
    async fn create_transport(&self) -> Result<(Arc<dyn Transport>, async_channel::Receiver<TransportEvent>), TransportError> {
        let socket = web_sys::WebSocket::new(self.url.as_deref().unwrap_or(WHATSAPP_WEB_WS_URL)).map_err(failure)?;
        socket.set_binary_type(web_sys::BinaryType::Arraybuffer);
        let (events, receiver) = async_channel::unbounded();
        let (opened, open) = async_channel::bounded::<bool>(2);
        let on_open = Closure::<dyn FnMut()>::new({
            let opened = opened.clone();
            move || {
                let _ = opened.try_send(true);
            }
        });
        socket.set_onopen(Some(on_open.as_ref().unchecked_ref()));
        let on_message = Closure::<dyn FnMut(_)>::new({
            let events = events.clone();
            move |event: web_sys::MessageEvent| {
                let data = js_sys::Uint8Array::new(&event.data()).to_vec();
                let _ = events.try_send(TransportEvent::DataReceived(data.into()));
            }
        });
        socket.set_onmessage(Some(on_message.as_ref().unchecked_ref()));
        let on_close = Closure::<dyn FnMut(_)>::new({
            let events = events.clone();
            move |event: web_sys::CloseEvent| {
                let _ = opened.try_send(false);
                let reason = DisconnectReason::ServerClose { code: Some(event.code()), reason: event.reason() };
                let _ = events.try_send(TransportEvent::Disconnected(reason));
            }
        });
        socket.set_onclose(Some(on_close.as_ref().unchecked_ref()));
        let connection = Socket { socket, _callbacks: (on_message, on_close) };
        let is_open = open.recv().await.unwrap_or(false);
        connection.socket.set_onopen(None);
        if !is_open {
            return Err("the WebSocket did not open".into());
        }
        let _ = events.try_send(TransportEvent::Connected);
        Ok((Arc::new(connection), receiver))
    }
}

pub struct Fetch;
#[async_trait(?Send)]
impl HttpClient for Fetch {
    async fn execute(&self, request: HttpRequest) -> Result<HttpResponse, HttpError> {
        let run = async {
            let init = web_sys::RequestInit::new();
            init.set_method(&request.method);
            if let Some(body) = &request.body {
                init.set_body(&js_sys::Uint8Array::from(&body[..]).into());
            }
            let headers = web_sys::Headers::new()?;
            for (name, value) in &request.headers {
                headers.set(name, value)?;
            }
            init.set_headers(&headers);
            // A page and a worker both have `fetch`; only the method is used.
            let window: web_sys::Window = js_sys::global().unchecked_into();
            let response: web_sys::Response = JsFuture::from(window.fetch_with_str_and_init(&request.url, &init)).await?.dyn_into()?;
            let body = JsFuture::from(response.array_buffer()?).await?;
            Ok::<_, JsValue>(HttpResponse::new(response.status(), js_sys::Uint8Array::new(&body).to_vec()))
        };
        run.await.map_err(|e| HttpError::adapter(std::io::Error::other(format!("{e:?}"))))
    }
}

#![recursion_limit = "512"]
pub mod api;
#[cfg(target_arch = "wasm32")]
mod browser;
#[cfg(target_arch = "wasm32")]
mod browser_storage;
#[cfg(target_arch = "wasm32")]
mod browser_relay;
mod calls;
mod catalog;
mod convert;
mod dispatch;
mod engine;
mod frb_generated;
mod incoming;
#[cfg(not(target_arch = "wasm32"))]
mod library;
mod outgoing;
mod storage;
mod test_http;
mod voice;

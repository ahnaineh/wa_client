//! Sends all HTTP to a test server, because real media hosts are fixed.
use async_trait::async_trait;
use std::sync::Arc;
use whatsapp_rust::wacore::net::{HttpClient, HttpError, HttpRequest, HttpResponse};

pub struct Redirected {
    pub client: Arc<dyn HttpClient>,
    /// `https://host/path` becomes `<to>/host/path`.
    pub to: String,
}

#[cfg_attr(target_arch = "wasm32", async_trait(?Send))]
#[cfg_attr(not(target_arch = "wasm32"), async_trait)]
impl HttpClient for Redirected {
    async fn execute(&self, mut request: HttpRequest) -> Result<HttpResponse, HttpError> {
        if let Some(rest) = request.url.strip_prefix("https://") {
            request.url = format!("{}/{rest}", self.to);
        }
        self.client.execute(request).await
    }
}

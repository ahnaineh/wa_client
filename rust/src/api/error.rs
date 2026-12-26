use whatsapp_rust::ErrorChainExt;
use flutter_rust_bridge::frb;

/// Why a call failed.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum WaErrorKind {
    /// An argument was not usable. Retrying will not help.
    InvalidInput,
    /// There is no connection right now.
    NotConnected,
    /// No answer arrived in time.
    Timeout,
    /// WhatsApp refused the request. See the `code`.
    Rejected,
    /// A media server refused the transfer. See the `code`.
    Media,
    /// Anything else, such as a storage failure.
    Other,
}

/// Every call in this package fails with this.
#[frb(dart_code = r#"
  @override
  String toString() => 'WaException(${kind.name}): $message${code == null ? '' : ' (code $code)'}';
"#)]
#[derive(Debug, Clone)]
pub struct WaException {
    pub kind: WaErrorKind,
    pub message: String,
    /// WhatsApp's error code or the media server's HTTP status.
    pub code: Option<u16>,
}

impl WaException {
    pub(crate) fn invalid(message: impl Into<String>) -> Self {
        Self { kind: WaErrorKind::InvalidInput, message: message.into(), code: None }
    }

    pub(crate) fn rejected(message: impl Into<String>) -> Self {
        Self { kind: WaErrorKind::Rejected, message: message.into(), code: None }
    }
}

pub(crate) type Result<T> = std::result::Result<T, WaException>;

impl<E: std::error::Error + 'static> From<E> for WaException {
    fn from(error: E) -> Self {
        let (kind, code) = if let Some(rejection) = error.server_rejection() {
            (WaErrorKind::Rejected, Some(rejection.code))
        } else if let Some(status) = error.http_status() {
            (WaErrorKind::Media, Some(status))
        } else if error.is_timeout() {
            (WaErrorKind::Timeout, None)
        } else if error.is_transport_unavailable() {
            (WaErrorKind::NotConnected, None)
        } else if error.sources().any(|e| e.is::<whatsapp_rust::MessageRefError>()) {
            (WaErrorKind::InvalidInput, None)
        } else {
            (WaErrorKind::Other, None)
        };
        // The outer errors only say what was tried.
        let mut message = error.to_string();
        for source in error.sources().skip(1) {
            let text = source.to_string();
            if !message.contains(&text) {
                message = format!("{message}: {text}");
            }
        }
        Self { kind, message, code }
    }
}

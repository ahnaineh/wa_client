//! Small conversions between the engine's types and Dart's.
use crate::api::error::{Result, WaException};
use chrono::{DateTime, Utc};
use whatsapp_rust::{Jid, Timestamp};

/// Accepts a JID or a phone number.
pub fn jid(text: &str) -> Result<Jid> {
    let text = text.trim();
    if !text.contains('@') {
        let digits: String = text.chars().filter(|c| !matches!(c, '+' | ' ' | '-' | '(' | ')')).collect();
        if !digits.is_empty() && digits.bytes().all(|b| b.is_ascii_digit()) {
            return Ok(Jid::pn(digits));
        }
    }
    text.parse().map_err(|_| WaException::invalid(format!("not a JID or phone number: {text}")))
}

pub fn jids(texts: &[String]) -> Result<Vec<Jid>> {
    texts.iter().map(|t| jid(t)).collect()
}

/// A user, group or channel without the device part.
pub fn plain(jid: &Jid) -> String {
    jid.to_non_ad_string()
}

pub fn time(timestamp: Timestamp) -> DateTime<Utc> {
    millis(timestamp.as_millis())
}

pub fn seconds(value: i64) -> DateTime<Utc> {
    DateTime::from_timestamp(value, 0).unwrap_or_default()
}

pub fn millis(value: i64) -> DateTime<Utc> {
    DateTime::from_timestamp_millis(value).unwrap_or_default()
}

/// Dart has no unsigned 64-bit integer on the web, and none of these values need one.
pub fn small(value: u64) -> u32 {
    value.min(u32::MAX as u64) as u32
}

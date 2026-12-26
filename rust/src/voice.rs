//! Turns a recording into a voice message.
use crate::api::error::WaException;
use opus_pure::{Application, OpusEncoder};

/// `samples` are 16 kHz mono; the result is Opus in an Ogg file.
pub fn encode(samples: &[i16]) -> Result<Vec<u8>, WaException> {
    let encoded = OpusEncoder::new(16_000, 1, Application::Voip).and_then(|mut encoder| {
        encoder.bitrate_bps = 24_000;
        encoder.encode_ogg_s16(samples, Vec::new())
    });
    encoded.map_err(|e| WaException::invalid(format!("the recording could not be encoded: {e}")))
}

/// How loud each 64th of the recording is, from 0 to 100, as WhatsApp draws it.
pub fn waveform(samples: &[i16]) -> Vec<u8> {
    let part = |i: usize| &samples[i * samples.len() / 64..(i + 1) * samples.len() / 64];
    let loudness = |s: &[i16]| s.iter().map(|s| f64::from(s.unsigned_abs())).sum::<f64>() / s.len().max(1) as f64;
    let bars = (0..64).map(|i| loudness(part(i))).collect::<Vec<_>>();
    let most = bars.iter().copied().fold(1.0, f64::max);
    bars.iter().map(|bar| (bar / most * 100.0).round() as u8).collect()
}

//! The part of the `opus` crate that whatsapp-rust uses, on [`opus_pure`].
//!
//! The real one builds libopus with cmake and a C compiler, which every target would need, and
//! the browser has none. This is one codec in Rust for all of them.
use opus_pure::{OpusDecoder, OpusEncoder};
pub use opus_pure::{Bandwidth, Error};

pub type Result<T> = std::result::Result<T, Error>;

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Application {
    Voip,
    Audio,
    LowDelay,
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Channels {
    Mono = 1,
    Stereo = 2,
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Bitrate {
    Bits(i32),
}

pub struct Encoder(OpusEncoder);

impl Encoder {
    pub fn new(sample_rate: u32, channels: Channels, application: Application) -> Result<Self> {
        let application = match application {
            Application::Voip => opus_pure::Application::Voip,
            Application::Audio => opus_pure::Application::Audio,
            Application::LowDelay => opus_pure::Application::RestrictedLowDelay,
        };
        Ok(Self(OpusEncoder::new(sample_rate as i32, channels as usize, application)?))
    }

    pub fn encode_vec(&mut self, pcm: &[i16], max_size: usize) -> Result<Vec<u8>> {
        let mut packet = vec![0; max_size];
        let length = self.0.encode_s16(pcm, pcm.len() / self.0.channels(), &mut packet)?;
        packet.truncate(length);
        Ok(packet)
    }

    pub fn set_bitrate(&mut self, Bitrate::Bits(bits): Bitrate) -> Result<()> {
        self.0.bitrate_bps = bits;
        Ok(())
    }

    pub fn set_complexity(&mut self, complexity: i32) -> Result<()> {
        self.0.complexity = complexity;
        Ok(())
    }

    pub fn set_dtx(&mut self, enabled: bool) -> Result<()> {
        self.0.use_dtx = enabled;
        Ok(())
    }

    pub fn set_bandwidth(&mut self, bandwidth: Bandwidth) -> Result<()> {
        self.0.force_bandwidth = Some(bandwidth);
        Ok(())
    }

    pub fn set_max_bandwidth(&mut self, bandwidth: Bandwidth) -> Result<()> {
        self.0.max_bandwidth = bandwidth;
        Ok(())
    }
}

pub struct Decoder(OpusDecoder);

impl Decoder {
    pub fn new(sample_rate: u32, channels: Channels) -> Result<Self> {
        Ok(Self(OpusDecoder::new(sample_rate as i32, channels as usize)?))
    }

    /// Returns the samples per channel. An empty packet conceals a lost one.
    pub fn decode(&mut self, packet: &[u8], pcm: &mut [i16], fec: bool) -> Result<usize> {
        // 120 ms, the most a packet holds.
        let longest = self.0.sample_rate() as usize * 3 / 25;
        let samples = (pcm.len() / self.0.channels()).min(longest);
        if fec { self.0.decode_fec_s16(packet, samples, pcm) } else { self.0.decode_s16(packet, samples, pcm) }
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    /// Speech-like enough for the encoder to keep it.
    fn tone(from: usize, count: usize) -> Vec<i16> {
        (from..from + count).map(|i| (8000.0 * (i as f32 * 440.0 * std::f32::consts::TAU / 16000.0).sin()) as i16).collect()
    }

    fn round_trip(application: Application, frame: usize) {
        let mut encoder = Encoder::new(16000, Channels::Mono, application).unwrap();
        encoder.set_bitrate(Bitrate::Bits(24000)).unwrap();
        encoder.set_complexity(5).unwrap();
        encoder.set_dtx(true).unwrap();
        let mut decoder = Decoder::new(16000, Channels::Mono).unwrap();
        let mut heard = Vec::new();
        for i in 0..20 {
            let packet = encoder.encode_vec(&tone(i * frame, frame), 1275).unwrap();
            // More room than the packet fills, like the engine gives.
            let mut pcm = vec![0; 1920];
            let samples = decoder.decode(&packet, &mut pcm, false).unwrap();
            assert_eq!(samples, frame);
            heard.extend_from_slice(&pcm[..samples]);
        }
        let end = &heard[heard.len() / 2..];
        let crossings = end.windows(2).filter(|w| w[0] < 0 && w[1] >= 0).count() as f32;
        let pitch = crossings * 16000.0 / end.len() as f32;
        assert!((pitch - 440.0).abs() < 5.0, "heard {pitch} Hz");
        let loudness = (end.iter().map(|s| (*s as f32).powi(2)).sum::<f32>() / end.len() as f32).sqrt();
        assert!((4000.0..7500.0).contains(&loudness), "loudness {loudness}");
    }

    #[test]
    fn speech_survives() {
        round_trip(Application::Voip, 960);
        round_trip(Application::Voip, 320);
        round_trip(Application::LowDelay, 960);
    }
}

import 'dart:async';
import 'dart:typed_data';

import 'package:mp_audio_stream/mp_audio_stream.dart';
import 'package:record/record.dart';
import 'package:wa_client/wa_client.dart';

/// WhatsApp calls exchange 16-bit signed mono PCM at 16,000 Hz in both directions.
const int callSampleRate = 16000;

/// Decodes little-endian 16-bit PCM byte chunks into [Int16List], carrying any odd byte.
class Pcm16ByteDecoder {
  int? _carry;

  Int16List decode(Uint8List chunk) {
    if (chunk.isEmpty) return Int16List(0);
    final hasCarry = _carry != null;
    final out = Int16List((chunk.length + (hasCarry ? 1 : 0)) ~/ 2);
    var src = 0;
    var dst = 0;
    if (hasCarry && out.isNotEmpty) {
      out[dst++] = _le16(_carry!, chunk[src++]);
      _carry = null;
    }
    while (src + 1 < chunk.length) {
      out[dst++] = _le16(chunk[src], chunk[src + 1]);
      src += 2;
    }
    if (src < chunk.length) _carry = chunk[src];
    return out;
  }

  void reset() => _carry = null;

  static int _le16(int lo, int hi) {
    final u = (hi << 8) | lo;
    return u >= 0x8000 ? u - 0x10000 : u;
  }
}

Float32List pcm16ToFloat32(Int16List samples) =>
    Float32List.fromList([for (final s in samples) s / 32768.0]);

/// Bridges microphone capture (`record`) and speaker playback (`mp_audio_stream`).
class CallAudio {
  CallAudio({
    this._requestPermission,
    this._openMicStream,
    this._cancelMic,
    this._disposeMic,
    AudioStream Function()? createOutput,
  }) : _createOutput = createOutput ?? getAudioStream;

  final Future<bool> Function()? _requestPermission;
  final Future<Stream<Uint8List>> Function()? _openMicStream;
  final Future<void> Function()? _cancelMic;
  final Future<void> Function()? _disposeMic;
  final AudioStream Function() _createOutput;

  AudioRecorder? _recorder;
  AudioStream? _output;
  bool _outputReady = false;
  StreamSubscription<Int16List>? _playbackSub;
  StreamSubscription<Uint8List>? _micSub;
  final _decoder = Pcm16ByteDecoder();
  int _gen = 0;
  bool _disposed = false;

  /// Call directly inside the Call/Answer tap so browsers allow audio playback.
  String? preparePlayback() {
    if (_disposed) return null;
    if (_outputReady) {
      _output?.resume();
      return null;
    }
    try {
      final stream = _output ??= _createOutput();
      final rc = stream.init(sampleRate: callSampleRate, channels: 1, bufferMilliSec: 600, waitingBufferMilliSec: 60, fadeOnExhaust: true);
      if (rc != 0) return 'Could not open audio output (error $rc).';
      _outputReady = true;
      stream.resume();
      return null;
    } catch (e) {
      return 'Could not start audio output: $e';
    }
  }

  Future<String?> start(Call call, {required bool Function() isMuted, required void Function(String) onWarning}) async {
    if (_disposed) return null;
    final gen = ++_gen;
    await _cancelSubs();
    if (gen != _gen || _disposed) return null;

    final outWarn = preparePlayback();
    _playbackSub = call.audio().listen(
      (samples) {
        if (gen == _gen && _outputReady && samples.isNotEmpty) _output?.push(pcm16ToFloat32(samples));
      },
      onError: (Object e) => onWarning('Incoming audio error: $e'),
    );

    String? micWarn;
    try {
      final granted = _requestPermission != null
          ? await _requestPermission()
          : await (_recorder ??= AudioRecorder()).hasPermission();
      // Abort if the call ended while the OS permission dialog was open.
      if (gen != _gen || _disposed) return null;
      if (!granted) {
        micWarn = 'Microphone permission was denied. You can still hear the call.';
      } else {
        final stream = _openMicStream != null
            ? await _openMicStream()
            : await (_recorder ??= AudioRecorder()).startStream(
                const RecordConfig(
                  encoder: AudioEncoder.pcm16bits,
                  sampleRate: callSampleRate,
                  numChannels: 1,
                  echoCancel: true,
                  noiseSuppress: true,
                  autoGain: true,
                ),
              );
        if (gen != _gen || _disposed) {
          await _cancelRecorder();
          return null;
        }
        _micSub = stream.listen(
          (bytes) {
            if (gen != _gen || isMuted() || !call.isConnected) return;
            final samples = _decoder.decode(bytes);
            if (samples.isNotEmpty) call.sendAudio(samples: samples);
          },
          onError: (Object e) => onWarning('Microphone error: $e'),
        );
      }
    } catch (e) {
      micWarn = 'Could not start the microphone: $e';
    }
    final parts = [?outWarn, ?micWarn];
    return parts.isEmpty ? null : parts.join(' ');
  }

  Future<void> stop() async {
    _gen++;
    await _cancelSubs();
    await _cancelRecorder();
    if (_outputReady) {
      try {
        _output?.uninit();
      } catch (_) {}
      _outputReady = false;
    }
  }

  Future<void> _cancelSubs() async {
    final (mic, play) = (_micSub, _playbackSub);
    _micSub = _playbackSub = null;
    _decoder.reset();
    await mic?.cancel();
    await play?.cancel();
  }

  Future<void> _cancelRecorder() async {
    try {
      // cancel() also releases temporary web blob URLs.
      await (_cancelMic != null ? _cancelMic() : _recorder?.cancel());
    } catch (_) {}
  }

  Future<void> dispose() async {
    _disposed = true;
    await stop();
    final recorder = _recorder;
    _recorder = null;
    try {
      await (_disposeMic != null ? _disposeMic() : recorder?.dispose());
    } catch (_) {}
  }
}

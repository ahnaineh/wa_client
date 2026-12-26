# Calls

`wa_client` supports 1:1 calls, group calls, and call links, for both voice and video. The package handles signalling, encryption, relay connections, and audio coding. Recording, playback, camera capture, and H.264 video encoding or decoding are up to your app.

## Starting, answering, and declining calls

Incoming calls arrive on `client.events()` as `CallChangedEvent(call: CallChange(...))`. Check `call.state`:

- `CallState.ringing`: someone is calling you (`call.video` tells you whether it is a video call; `call.group` is set for group calls).
- `CallState.accepted`, `CallState.rejected`, `CallState.ended`, `CallState.missed`, `CallState.answeredElsewhere`, `CallState.rejectedElsewhere`: updates on ringing or missed calls.

```dart
import 'package:wa_client/wa_client.dart';

Future<void> handleIncomingCall(WaClient client, CallChange incoming) async {
  if (incoming.state != CallState.ringing) return;

  // Answer as voice only (pass video: true only when incoming.video is true)
  final call = await client.calls.answer(callId: incoming.callId, video: false);

  call.events().listen((event) {
    switch (event) {
      case CallConnected():
        print('Call connected with ${call.peer}');
      case CallMuteChanged(:final person, :final muted):
        print('$person muted: $muted');
      case CallTrouble(:final message):
        print('Call trouble: $message');
      case CallEnded(:final reason, :final message):
        print('Call ended: $reason (${message ?? 'no detail'})');
      default:
        break;
    }
  });
}

Future<Call> startVoiceCall(WaClient client, String person) async {
  // Returns once the other person's devices ring; CallConnected follows when they answer.
  return await client.calls.start(to: person, video: false);
}
```

Other ways to place or join calls on `client.calls`:

- `decline(callId: ...)`: decline a ringing call.
- `startInGroup(group: ..., video: ...)`: ring everyone in a group.
- `startWith(people: [...], group: ..., video: ...)`: call several people at once (optional `group` labels it as a call of that group).
- `createLink(video: ...)`, `previewLink(link: ...)`, and `joinLink(link: ..., video: ...)`: create, inspect, and join WhatsApp call links (`joinLink` waits until an admin lets you in if the link uses a waiting room; `video: true` only works for a video link).

Listen to `call.events()` as soon as you receive a `Call`. The first listener also receives events that happened before it subscribed.

A `Call` stays alive until someone hangs up or the call ends, even if your Dart code drops the reference to the `Call` object. Always call `await call.hangUp()` when ending a call.

## Audio format

`wa_client` does not open your microphone or speaker. Your app records audio, feeds raw samples into the `Call`, and plays the raw samples that come out of it.

Both directions use the same PCM format:

- **Sample format:** 16-bit signed linear PCM (`Int16List` / `List<int>`, range `-32768` to `32767`)
- **Channels:** 1 (mono)
- **Sample rate:** 16,000 Hz

**Receiving audio:** `call.audio()` yields `Int16List` chunks of **20 ms** (320 samples each). Play them through your audio output library.

**Sending live microphone audio:** call `call.sendAudio(samples: ...)` with chunks of any length.

- Everything sent before `call.isConnected` is `true` is dropped.
- If more than **300 ms** (4,800 samples) are queued waiting to be sent, the oldest samples are dropped to keep latency low.
- If your microphone stops sending for 200 ms, the engine automatically sends silence frames so the other side does not think the connection died.

**Sending a recording:** call `await call.playAudio(samples: ...)`. Unlike `sendAudio`, `playAudio` paces the whole recording at real-time speed without dropping samples and completes when it finishes playing or the call ends.

```dart
import 'dart:math';
import 'dart:typed_data';

import 'package:wa_client/wa_client.dart';

Future<void> playTestTone(Call call) async {
  // 1 second of 440 Hz tone at 16,000 Hz mono 16-bit PCM
  final samples = Int16List.fromList([
    for (var i = 0; i < 16000; i++) (8000 * sin(2 * pi * 440 * i / 16000)).round(),
  ]);
  await call.playAudio(samples: samples);
}
```

Use `await call.setMuted(muted: true)` to mute yourself (the engine silences outbound audio and notifies the other side; check `call.isMuted`). For a working Flutter audio bridge using `record` and `mp_audio_stream`, see [`example/lib/call_audio.dart`](../example/lib/call_audio.dart).

In browsers, start or resume your Web Audio output directly inside the user's button tap (Start Call or Answer), or browser autoplay policies may keep playback silent.

## Video format

`wa_client` does not capture camera frames or include an H.264 encoder, decoder, or video renderer. Your app encodes outgoing frames to H.264 and decodes incoming H.264 frames for display.

**Sending pictures:** call `call.sendVideo(picture: bytes, time: millis)`:

- Each `picture` must be one complete **H.264 access unit with Annex B start codes** (`00 00 00 01` or `00 00 01`).
- Use the **Constrained Baseline** profile.
- Include **SPS and PPS** NAL units right before every keyframe.
- WhatsApp itself sends up to **1280x720 at 20 pictures a second and 2 Mbit/s**.
- `time` is the capture timestamp in milliseconds from any starting point (if omitted, `wa_client` uses the current time).
- When `CallKeyframeNeeded` arrives on `call.events()`, make sure the next picture you pass to `sendVideo` is a keyframe (with SPS and PPS), or the other side will see nothing or stay frozen.

**Receiving pictures:** `call.video()` yields `CallPicture` items:

- `data` (`Uint8List`): one complete Annex B H.264 access unit.
- `keyframe` (`bool`): `true` when your decoder can start decoding from this picture.
- `rotation` (`int`): quarter turns (0 to 3) needed to display the picture upright.
- `from` (`String?`): who sent it in a group call (`null` in 1:1 calls).
- `time` (`int`): capture time in milliseconds (wraps around after about 13 hours).

If your decoder loses a frame or gets corrupted output, call `call.requestKeyframe()` to ask the sender for a fresh keyframe. Repeated calls are coalesced, so it is safe to call on every dropped frame.

### Turning video on and off mid-call

- `await call.startVideo()`: turns your camera on. In a voice call, this sends an upgrade request to the other side.
- When `CallVideoRequested` arrives, answer with `await call.acceptVideo()` to turn your camera on and switch to video, or ignore it.
- `CallVideoChanged(visible, rotation)` reports when the other person turns their camera on, turns it off, or rotates their device.
- `await call.stopVideo()`: turns your camera off while you keep seeing the other side.
- `await call.setVideoRotation(quarterTurns: 0)`: tells the other side how your camera is held (0 to 3 quarter turns).

## Group calls and waiting rooms

- `call.participants` lists everyone in a group call (empty for 1:1 calls), and `CallParticipantsChanged` updates the list as people join, leave, or are invited.
- `await call.invite(person: ...)` adds someone to the call, or rings a group member again who has not joined yet.
- `await call.raiseHand(raised: true)`, `call.react(emoji: '\u{1F44D}')`, and `await call.setScreenSharing(sharing: true)` send group call signals (`CallHandRaised`, `CallReacted`, `CallScreenShared`).
- For call links with a waiting room, toggle approval with `await call.setApprovalRequired(enabled: true)`, listen to `CallWaitingRoomChanged(people: ...)`, and call `await call.admit(person: ..., admitted: true)` (or `admitted: false` to turn someone away).

## End reasons

Every call ends with `CallEnded(reason, message)` as its final event. `reason` is one of:

| `CallEnd` | Meaning |
| --- | --- |
| `CallEnd.hungUp` | You called `call.hangUp()` |
| `CallEnd.hungUpByPeer` | The other side hung up |
| `CallEnd.declined` | The other side declined the call |
| `CallEnd.busy` | The other side was already in another call |
| `CallEnd.notAnswered` | Nobody answered in time |
| `CallEnd.failed` | The relay or media setup failed, or the relay connection was lost (`message` says why) |

`message` is populated only when `reason == CallEnd.failed`.

## When no sound arrives

If audio stops arriving in a 1:1 call, arrives in a format `wa_client` cannot decode, cannot be played, or outbound video packets are being dropped because the connection is too slow, `call.events()` emits `CallTrouble(message)`.

**A call with no sound arriving does not hang up on its own.** It keeps going until someone calls `hangUp()` (or the relay connection itself disconnects), even if nothing is heard anymore. Show `CallTrouble.message` to the user, or hang up automatically after your own timeout if that fits your app.

## Calls in browsers

Browsers cannot open raw UDP sockets, so `wa_client` talks to WhatsApp's call relays over a WebRTC `RTCPeerConnection` data channel. Calls in the browser require WebRTC to be enabled.

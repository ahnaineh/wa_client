# wa_client

`wa_client` is a WhatsApp Web client for Dart and Flutter. It connects to a WhatsApp account as a linked device, just like WhatsApp Web, and wraps the Rust engine [whatsapp-rust](https://github.com/oxidezap/whatsapp-rust) through `flutter_rust_bridge`.

> **Unofficial client.** This package is not affiliated with or endorsed by WhatsApp or Meta. WhatsApp can temporarily or permanently ban accounts that use unofficial clients. Always test with a spare phone number, never your main account.

## What it can do

- **Linking and sessions:** link with a QR code or an 8-character pairing code, keep your login in SQLite (native) or IndexedDB (browsers), reconnect automatically, and pause or resume when a mobile app moves to the background.
- **Messages and media:** send and receive text, link previews, photos, videos, GIFs, round video notes, audio, voice messages, documents, stickers, sticker packs, locations, contact cards, albums, polls, quizzes, and calendar events. Reply, mention, react, edit, delete, pin, keep, star, forward, schedule, mark read or played, and download or re-request media.
- **Groups, communities, channels, and status:** create and manage groups and communities, handle invite links and join requests, follow or run channels with live reaction counts, and post or read status updates.
- **Calls:** make, answer, and decline 1:1, group, and call-link voice and video calls. The package handles signalling, encryption, and Opus audio coding; your app supplies the microphone, speaker, camera, and H.264 encoder or decoder.
- **Account, chats, and business:** pin, mute, archive, lock, clear, or delete chats; check numbers, look up profiles, watch presence, and block contacts; update your own profile and privacy settings; manage labels, business profiles, catalogs, collections, orders, and quick replies.
- **Escape hatches:** unhandled protobuf payloads stay accessible through `Message.proto`, `Outgoing.proto`, and `OtherEvent`.

## Supported platforms

| Platform | Current state |
| --- | --- |
| Linux | Tested by our test suite, and by hand with a real account |
| Web (Chrome) | Tested by our test suite; with real servers only as far as the login code |
| Android | Engine and example app build; not yet run on a device |
| Windows | Tested by our test suite; the example app builds, but nobody has tried it by hand |
| macOS | Tested by our test suite; the example app builds, but nobody has tried it by hand |
| iOS | Engine and example app build; not yet run on a device |

Requires Dart SDK `^3.12.0`.

## Install

Add `wa_client` to your `pubspec.yaml`. It is not on pub.dev yet, so name a release of this repository:

```yaml
dependencies:
  wa_client:
    git:
      url: https://github.com/ahnaineh/wa_client.git
      ref: v0.1.0
```

A release brings the engine for browsers. For native platforms, a build hook downloads the prebuilt library during `dart` or `flutter` builds and checks its SHA-256. Where there is none for your system, or on the `main` branch, the hook compiles the engine instead: install Rust from [rustup.rs](https://rustup.rs) first, and for Android also the NDK. The `main` branch does not contain the engine for browsers; build it with `tool/install_web_tools.sh` and `tool/build_web.sh`.

To always compile it yourself:

```yaml
hooks:
  user_defines:
    wa_client:
      download: false
```

Browsers use the prebuilt WebAssembly files in `web/` (`wa_client_core.js` and `wa_client_core_bg.wasm`). Flutter bundles them automatically on web; plain Dart web apps serve them themselves. See [The browser](doc/browser.md).

## Minimal example

Open a client, listen to `events()` before calling `connect()`, link by scanning the QR code (or requesting a pairing code), and reply to incoming messages.

```dart
import 'package:wa_client/wa_client.dart';

Future<void> main(List<String> args) async {
  final client = await WhatsApp.open(
    storage: 'login.db',
    deviceName: 'My Dart App',
  );

  client.events().listen((event) async {
    switch (event) {
      case QrCodeEvent(:final code):
        print('Scan this QR string on your phone:\n$code');
      case PairingCodeEvent(:final code):
        print('Enter this code on your phone: $code');
      case ConnectedEvent():
        print('Connected as ${client.me?.name}');
      case MessageEvent(:final message):
        if (message case Message(
          key: MessageKey(fromMe: false),
          content: TextContent(:final text),
        )) {
          print('${message.pushName ?? message.key.sender}: $text');
          if (text == 'ping') {
            await client.messages.send(
              to: message.key.chat,
              content: const Outgoing.text(text: 'pong'),
              options: SendOptions(replyTo: message),
            );
          }
        }
      case LoggedOutEvent(:final reason):
        print('Logged out: $reason');
        await client.close();
      default:
        break;
    }
  });

  await client.connect();

  // Optional: pass a phone number with country code to link with a pairing
  // code instead of scanning the QR code.
  if (args.isNotEmpty && client.me == null) {
    await client.requestPairingCode(phoneNumber: args.first);
  }
}
```

For a full Flutter app covering chat lists, media, and voice calls, see the [`example/`](example/) folder.

## Guides

- [Linking and staying linked](doc/linking.md): storage, one client per storage, pause and resume on phones, reconnecting, and what to do after a logout.
- [Messages and media](doc/messages-and-media.md): receiving, sending, media downloads, expired files, edits, reactions, polls, and receipts.
- [Groups, communities, channels, and status](doc/groups-channels-status.md): managing groups and communities, running channels, and posting status updates.
- [Calls](doc/calls.md): audio and video formats, what your app must provide, end reasons, and stalled audio.
- [The browser](doc/browser.md): which files to serve, IndexedDB storage, and single-threaded execution.
- [Addresses](doc/addresses.md): phone numbers, `@s.whatsapp.net`, `@lid`, `@g.us`, and merging a person's two addresses.
- [Keeping your own history](doc/history.md): what the built-in storage keeps and how to store chats and messages yourself.

## Credits and licences

`wa_client` is licensed under the [MIT License](LICENSE). [NOTICES](NOTICES) has the licences of what is inside the engine; Flutter adds them to your app's licences page.

It builds on the work of:

- **[whatsapp-rust](https://github.com/oxidezap/whatsapp-rust)** by João Lucas (MIT License), which provides the WhatsApp protocol, encryption, media, calls, and SQLite storage engine.
- **[opus-pure](https://github.com/stephenberry/opus-pure)** (BSD-3-Clause License), a pure-Rust Opus audio codec used for voice calls without needing a C toolchain.
- **[flutter_rust_bridge](https://github.com/fzyzcjy/flutter_rust_bridge)** (MIT License), which generates the Dart and WebAssembly bindings.

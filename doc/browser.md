# The browser

`wa_client` runs in browsers using WebAssembly, `WebSocket`, `fetch`, IndexedDB, and (for calls) WebRTC. It does not require Cross-Origin Isolation (`COOP` / `COEP`) headers, and connects directly to WhatsApp's WebSocket server without a proxy.

## Which files to serve and where

The browser engine consists of two files shipped in the package's `web/` folder:

- `wa_client_core.js` (about 67 KB)
- `wa_client_core_bg.wasm` (about 15 MB uncompressed)

Configure your web server to compress `.wasm` and `.js` with gzip or brotli so browsers transfer a few megabytes instead of 15 MB.

### Flutter web apps

Flutter bundles both files automatically because `wa_client`'s `pubspec.yaml` declares `web/` as a web-only asset:

```yaml
flutter:
  assets:
    - path: web/
      platforms: [web]
```

Flutter places them at `assets/packages/wa_client/web/`, which is the default folder `wa_client` loads from. You do not need to copy files or call `WhatsApp.load` yourself; call `WhatsApp.open` directly.

### Plain Dart web apps (without Flutter)

Copy `web/wa_client_core.js` and `web/wa_client_core_bg.wasm` from the `wa_client` package into a folder served by your web server. Serve `.js` as `text/javascript` and `.wasm` as `application/wasm`.

Before calling `WhatsApp.open`, call `WhatsApp.load` with the address of that folder:

```dart
import 'package:wa_client/wa_client.dart';

Future<WaClient> openInPlainDartWeb() async {
  await WhatsApp.load(webFolder: '/engine/');
  final client = await WhatsApp.open(
    storage: 'my_web_account',
    deviceName: 'My Web App',
    deviceKind: DeviceKind.chrome,
  );
  return client;
}
```

## IndexedDB storage

In a browser, pass a plain non-empty name for `storage`, not a file path (for example, `'my_web_account'`).

Inside the browser, SQLite runs on an in-memory virtual filesystem and writes changed 16 KB blocks to IndexedDB right after every commit, under the database name `wa_client:<storage>` (object store `blocks`).

A few things to keep in mind:

- **Consistency:** each flush writes all changed blocks in one IndexedDB transaction, so stored state is always a consistent SQLite commit, at most a few milliseconds behind if the tab is closed abruptly. Calling `await client.close()` flushes everything before closing.
- **One tab per storage:** on HTTPS and `localhost`, `wa_client` acquires a Web Lock (`navigator.locks` named `wa_client:<storage>`) so a second tab cannot corrupt the login. Opening the same storage in two tabs throws `WaException(WaErrorKind.invalidInput)`. On a page reload, `open` retries the lock for about 2 seconds so the closing page has time to release it. On plain HTTP (insecure origins), browsers do not provide `navigator.locks`, so your app must prevent two tabs from opening the same storage.
- **Clearing site data:** IndexedDB is scoped to your origin. Private browsing, clearing site data, or browser storage eviction wipes the login, after which the user must link again (and remove the old entry under Linked devices on the phone).

As on native platforms, IndexedDB holds only the login, encryption keys, and address mappings. Store chats and messages in your own IndexedDB database if you want them to survive reloads. See [Keeping your own history](history.md).

## Runs on the page's own thread

The WebAssembly engine runs on the browser page's main JavaScript thread, not in a Web Worker.

This is a deliberate choice: running on the main thread avoids `SharedArrayBuffer` and special `Cross-Origin-Opener-Policy` / `Cross-Origin-Embedder-Policy` hosting headers, so your app works on any plain static host.

The trade-off is that synchronous engine work (cryptography, decrypting media, processing history sync chunks, and Opus call audio) shares the main thread with your UI. `wa_client` yields between chunks during history sync (every 500 messages) so the browser can paint, but heavy traffic or active calls can still compete with animations on slower devices.

## Differences from native platforms

- **No file paths:** `MediaSource.file` and `client.messages.downloadToFile` throw `WaException(WaErrorKind.invalidInput)` in browsers. Use `MediaSource.bytes` and `client.messages.download` instead.
- **Link previews and CORS:** `client.messages.preview(url: ...)` uses browser `fetch`, so it only succeeds for pages whose server sends CORS headers permitting your origin.
- **Calls:** browser calls connect to WhatsApp's relays through a WebRTC `RTCPeerConnection` data channel and need WebRTC enabled. Initialize Web Audio output inside a user click or tap handler so autoplay rules do not mute call audio.

# Linking and staying linked

A `WaClient` connects to your WhatsApp account as a linked device. You open it, subscribe to events, and call `connect()` once.

## Opening a client

Start with `WhatsApp.open`. It loads the native or browser engine and prepares storage without connecting yet.

```dart
import 'package:wa_client/wa_client.dart';

Future<WaClient> openClient(String storage) async {
  final client = await WhatsApp.open(
    storage: storage,
    deviceName: 'My App',
    deviceKind: DeviceKind.desktop,
    history: HistoryAmount.recent,
    appearOnline: true,
  );
  return client;
}
```

A few options to know about:

- `deviceName` and `deviceKind`: shown on your phone under **Linked devices**. They are sent when linking.
- `history`: how much chat history to ask the phone for after linking (`HistoryAmount.none`, `HistoryAmount.recent`, or `HistoryAmount.full`).
- `appearOnline`: defaults to `true`. While your client is online, WhatsApp stops sending push notifications to your phone. Set `appearOnline: false` if you want the phone to keep notifying you, or toggle it later with `client.profile.setOnline(online: false)`.

Always listen to `client.events()` **before** calling `await client.connect()`, so you do not miss early `QrCodeEvent` or `ConnectedEvent` updates. You can call `client.events()` more than once if different parts of your app need the stream.

Call `connect()` only once on a given `WaClient`. Calling it a second time throws a `WaException` with `WaErrorKind.invalidInput`. Once a client stops (`StoppedEvent`), close it and open a new one.

## Linking by QR code or pairing code

Before a client has linked, `client.me` is `null`.

**QR code.** After `await client.connect()`, the stream emits `QrCodeEvent(code, validSeconds)`. Render `code` as a QR code (for example, with `qr_flutter` in a Flutter app) and scan it on the phone under **Linked devices > Link a device**. When a QR code expires, a new `QrCodeEvent` arrives to replace it. If none is scanned before WhatsApp stops issuing codes, `PairingFailedEvent` arrives and the client stops with `StoppedEvent`.

**Pairing code.** Call `requestPairingCode` after `connect()` if you want to link by phone number instead of scanning a camera QR code:

```dart
import 'package:wa_client/wa_client.dart';

Future<void> linkWithCode(WaClient client, String phoneNumber) async {
  await client.connect();
  if (client.me == null) {
    final code = await client.requestPairingCode(phoneNumber: phoneNumber);
    print('Type this code on your phone: $code');
  }
}
```

Include the country code in `phoneNumber`. Spaces, dashes, and `+` are stripped automatically. You can also pass your own 8-character alphanumeric `code`. On the phone, open **Linked devices > Link a device > Link with phone number instead** and type the code. The same code also arrives as `PairingCodeEvent`.

When the phone accepts the link, `PairedEvent(id, lid, platform)` arrives, followed by `ConnectedEvent`. You can also wait for readiness with `await client.waitUntilConnected(timeoutSeconds: 30)`.

## Storage

`storage` tells `wa_client` where to keep your login and encryption keys:

- **Native (Linux, Android, Windows, macOS, iOS):** pass a file path, such as `'${supportDir.path}/wa_client.db'`. Missing parent folders are created automatically. On Unix systems, the database file permissions are set to `0600`. SQLite may also create sibling `-wal`, `-shm`, or `-journal` files next to it.
- **Browser:** pass a plain non-empty name, such as `'my_app'`. The login is stored in IndexedDB under the database name `wa_client:<name>`. See [The browser](browser.md).

Treat the storage file like a password. Anyone who gets a copy can read and send messages as your account.

The storage keeps only your login, encryption keys, and address mappings. It does not store your chats or messages. See [Keeping your own history](history.md).

## One client per storage

Only one `WaClient` at a time may use a given `storage`.

- In **browsers** on HTTPS or `localhost`, `wa_client` takes a Web Lock (`navigator.locks`) on `wa_client:<name>`. Opening the same storage in a second tab fails with `WaException(WaErrorKind.invalidInput)`. On plain HTTP, browsers do not provide Web Locks, so your app must avoid opening two tabs on the same name.
- On **native platforms**, `wa_client` does not take an exclusive OS file lock on open. Opening the same database twice causes SQLite lock contention and causes WhatsApp to kick one connection off with `ReplacedEvent`.

Always call `await client.close()` before opening the same `storage` again. Never copy a live database file and run two clients from it at the same time.

## Pause and resume on phones

Mobile operating systems suspend background apps and drop their sockets. In a Flutter app on Android or iOS, pause the client when the app goes to the background and resume it when it comes back. Skip pausing if a call is active.

```dart
import 'package:wa_client/wa_client.dart';

Future<void> onAppBackgrounded(WaClient client, {required bool inCall}) async {
  if (!inCall && client.isConnected) {
    await client.pause();
  }
}

void onAppForegrounded(WaClient client) {
  client.resume();
}
```

`pause()` flushes pending writes and receipts, closes the socket, and stays offline without emitting `DisconnectedEvent`. `client.isConnected` becomes `false`.

`resume()` is synchronous and returns immediately. The client reconnects right away with no backoff delay, emits `ConnectedEvent`, delivers any messages that arrived while paused with `message.wasOffline == true`, and finishes with `CaughtUpEvent`.

## Reconnecting

When a connection drops on its own, `DisconnectedEvent(reason)` arrives and `wa_client` reconnects automatically with backoff. When it comes back, `ConnectedEvent` arrives.

If your app detects a network change (for example, switching from Wi-Fi to mobile data) and does not want to wait for a dead socket to time out, call:

```dart
import 'package:wa_client/wa_client.dart';

Future<void> onNetworkChanged(WaClient client) async {
  await client.reconnect();
}
```

`reconnect()` flushes pending state, closes the current socket, and dials a fresh one immediately. It only applies while the client is running. Once `StoppedEvent` has arrived, `reconnect()` cannot restart it.

## Logged out and other stop events

Some events end the session permanently. Auto-reconnect stops and `StoppedEvent` follows.

- **`LoggedOutEvent(reason, message)`:** the phone unlinked this device, or WhatsApp refused the login. `wa_client` automatically clears the saved login (on native platforms it writes a `<storage>-logged-out` marker so the next `open` deletes the database files; in browsers it clears the IndexedDB store). To link again:
  1. Call `await client.close()`.
  2. Clear your app's in-memory session state (and local chat cache if you want a fresh slate).
  3. Call `WhatsApp.open(storage: sameStorage)` again, listen to `events()`, and call `await client.connect()`. Because the old login was cleared, the new client emits `QrCodeEvent`.
- **`ReplacedEvent`:** another client connected with the same login. Do not reconnect in a tight loop, or the two clients will keep disconnecting each other. Make sure the other instance is closed, then close this client and open a new one.
- **`BannedEvent(reason, seconds)`:** WhatsApp temporarily restricted the account. Wait out `seconds` before trying again.
- **`ClientOutdatedEvent`:** WhatsApp no longer accepts this version of the protocol. Update `wa_client`.
- **`PairingFailedEvent(reason)`:** linking failed. If all QR codes expired, `StoppedEvent` follows; close the client and open a new one to get fresh QR codes.

```dart
import 'package:wa_client/wa_client.dart';

Future<WaClient> relinkAfterLogout(WaClient oldClient, String storage) async {
  await oldClient.close();
  final fresh = await WhatsApp.open(storage: storage);
  fresh.events().listen((event) {
    if (event case QrCodeEvent(:final code)) {
      print('New QR code:\n$code');
    }
  });
  await fresh.connect();
  return fresh;
}
```

### Logging out yourself vs. closing

- **`await client.close()`** disconnects cleanly, flushes pending state (including IndexedDB in browsers), and keeps the login. The next `WhatsApp.open` on the same storage logs straight back in without a QR code. The database file is closed when this returns, so you can move or delete it. Requests to a closed client fail with `WaErrorKind.notConnected`.
- **`await client.logout()`** asks WhatsApp to unlink this device, clears the saved login, and waits until the client stops. If called while offline, it still deletes the local login and throws `WaException(WaErrorKind.notConnected)` to warn you that the phone may still list the device. Call `await client.close()` afterward before opening a new client on the same storage.

## Reading engine logs

To diagnose connection or login failures, subscribe to `logs` after `WhatsApp.load()` (or `WhatsApp.open()`). A second call replaces the first listener.

```dart
import 'package:wa_client/wa_client.dart';

Future<void> enableLogs() async {
  await WhatsApp.load();
  logs(level: LogLevel.debug).listen((line) {
    print(line);
  });
}
```

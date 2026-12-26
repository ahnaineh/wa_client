# wa_client Example

Example Flutter app demonstrating [`wa_client`](../) on Android, iOS, Linux, macOS, Windows, and web:

- Linking via QR code (`QrCodeEvent`) or phone-number pairing code (`WaClient.requestPairingCode`)
- Persistent account storage (app support directory on native platforms, named browser store on web)
- Responsive chat list and conversation view (text, pictures, files, received image previews, delivery/read ticks, replies, reactions)
- Voice calls over 16 kHz mono 16-bit PCM using `record` and `mp_audio_stream`
- Clear banners for connection drops, logouts, call trouble, and `WaException` errors

A minimal command-line ping/pong example is in [bin/echo.dart](bin/echo.dart).

## Running

```sh
flutter pub get
flutter run
```

On Linux, microphone capture via `record` requires `pulseaudio-utils` (`parecord`, `pactl`) and `ffmpeg`.

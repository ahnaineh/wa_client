# Changelog

## 0.1.0

Initial release of `wa_client`, a Dart and Flutter WhatsApp Web client around `whatsapp-rust`.

- Account linking by QR code or 8-character pairing code, with SQLite storage on native platforms and IndexedDB storage in browsers.
- Automatic reconnection, manual `reconnect`, mobile `pause` and `resume`, and typed lifecycle events.
- Messages and media: text, link previews, photos, videos, GIFs, video notes, audio, voice messages, documents, stickers, sticker packs, locations, contact cards, albums, polls, quizzes, calendar events, replies, mentions, reactions, edits, deletions, pins, starring, forwarding, scheduling, receipts, and history sync.
- Groups, communities, channels, and status updates.
- Voice and video calls (1:1, group, and call links) with raw 16 kHz mono PCM audio and Annex B H.264 video streams.
- Contacts, chat list actions, profile and privacy settings, labels, and WhatsApp Business profiles, catalogs, collections, orders, and quick replies.
- Bundled WebAssembly engine for browsers and Dart build hook for native targets.

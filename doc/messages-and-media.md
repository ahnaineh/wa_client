# Messages and media

Messages arrive on `client.events()` as `MessageEvent` and are sent through `client.messages`.

## Receiving messages

Every incoming message arrives as a `MessageEvent(message: ...)`. Its `message.content` is a sealed `MessageContent` class. The package exports short type aliases so pattern matching stays concise:

```dart
import 'package:wa_client/wa_client.dart';

Future<void> handleMessage(WaClient client, Message message) async {
  switch (message.content) {
    case TextContent(:final text):
      print('Text: $text');
    case ImageContent(:final media, :final caption):
      final bytes = await client.messages.download(media: media);
      print('Image (${bytes.length} bytes): ${caption ?? ''}');
    case VideoContent(:final media, :final gif, :final round):
      print('Video (${media.size} bytes, gif: $gif, round: $round)');
    case AudioContent(:final media, :final voice):
      print('${voice ? 'Voice note' : 'Audio'} (${media.seconds ?? 0}s)');
    case DocumentContent(:final fileName, :final media):
      print('Document ${fileName ?? 'unnamed'} (${media.size} bytes)');
    case ReactionContent(:final target, :final emoji):
      print(emoji.isEmpty ? 'Removed reaction on ${target.id}' : 'Reacted $emoji on ${target.id}');
    case EditContent(:final target, :final content):
      print('Edited ${target.id}: $content');
    case DeletedContent(:final target):
      print('Deleted ${target.id} for everyone');
    case PollVoteContent(:final poll, :final optionHashes):
      print('Vote on ${poll.id}: $optionHashes');
    default:
      print('Other content: ${message.content}');
  }
}
```

Keep `message.key` (`MessageKey`) to react, edit, delete, pin, star, or mark messages read later. Keep the whole `Message` (or at least its `proto` bytes) if you plan to reply to it, forward it, edit its caption, vote in a poll, or reply to a calendar event later.

### Edits, reactions, deletions, and other updates

Reactions (`ReactionContent`), edits (`EditContent`), deletions for everyone (`DeletedContent`), pins (`PinnedContent`), kept disappearing messages (`KeptContent`), poll votes (`PollVoteContent`), event replies (`EventReplyContent`), and album items (`AlbumItemContent`) all arrive as `MessageEvent`s. Match `target.id` (or `poll.id`, `event.id`, `album.id`) against your stored messages to update them in place.

Two sync events also modify messages across your own devices: `MessageStarredEvent(key, starred)` and `MessageDeletedForMeEvent(key)`.

### Unreadable messages

If a message cannot be decrypted or opened on a linked device, `MessageUnreadableEvent(key, timestamp, pushName, why)` arrives instead of `MessageEvent`:

- `UnreadableReason.undecryptable`: the encryption keys did not match. `wa_client` automatically asks the sender to retry; if that succeeds, a normal `MessageEvent` with the same `key.id` arrives later.
- `UnreadableReason.viewOnce`: view-once media can only be opened on the phone.
- `UnreadableReason.notForThisDevice`: sent by a business service or bot that linked devices cannot read.

### Raw protobuf access

If WhatsApp adds a message kind that `wa_client` does not model yet, `message.content` is `OtherContent(kind: ...)` where `kind` is the protobuf field name. The raw encoded `Message` protobuf is always available in `message.proto`, and you can send custom protobufs with `Outgoing.proto(bytes: ...)`.

## Sending messages

`client.messages.send` sends to a person (phone number or JID), group (`@g.us`), or channel (`@newsletter`), and returns the sent `Message`.

```dart
import 'dart:typed_data';

import 'package:wa_client/wa_client.dart';

Future<void> sendExamples(WaClient client, String chat, Message original, Uint8List photoBytes) async {
  // Plain text
  await client.messages.send(
    to: chat,
    content: const Outgoing.text(text: 'Hello there'),
  );

  // Text with a link preview
  final preview = await client.messages.preview(url: 'https://example.com');
  await client.messages.send(
    to: chat,
    content: Outgoing.text(text: 'See https://example.com', preview: preview),
  );

  // Reply with a mention and a disappearing timer
  await client.messages.send(
    to: chat,
    content: const Outgoing.text(text: 'Got it, @15550001234'),
    options: SendOptions(
      replyTo: original,
      mentions: const ['15550001234@s.whatsapp.net'],
      disappearsAfter: 86400,
    ),
  );

  // Photo from bytes (dimensions, mimetype, and thumbnail are computed for you)
  await client.messages.send(
    to: chat,
    content: Outgoing.image(
      source: MediaSource.bytes(bytes: photoBytes),
      caption: 'Lunch',
    ),
  );

  // Document from a local file path (native platforms only)
  await client.messages.send(
    to: chat,
    content: const Outgoing.document(
      source: MediaSource.file(path: '/tmp/report.pdf'),
      fileName: 'report.pdf',
      mimetype: 'application/pdf',
    ),
  );
}
```

### Supported `Outgoing` types

- `Outgoing.text(text, preview)`: plain text or text with a `LinkPreview`. `client.messages.preview(url: ...)` fetches the page from your device, so the site sees your IP address; in browsers it only works for sites whose CORS headers allow it.
- `Outgoing.image(source, caption, mimetype, thumbnail)`: detects PNG, GIF, WebP, or JPEG, reads width and height, and generates a small JPEG thumbnail automatically when omitted.
- `Outgoing.video(source, caption, mimetype, thumbnail, seconds, width, height, gif, round)`: defaults to `video/mp4`. H.264 MP4 plays on all clients. Set `gif: true` for a silent loop, or `round: true` for a round video note. Supply `thumbnail` (JPEG), `seconds`, `width`, and `height` yourself if you have them.
- `Outgoing.voice(samples)`: a voice message from a raw recording (16-bit mono samples at 16 kHz, the same as in calls). Encoding, duration and waveform are done for you, on every platform.
- `Outgoing.audio(source, mimetype, seconds, voice, waveform)`: an audio file. Set `voice: true` to show it as a voice message (must be mono Opus in an Ogg container; duration is read from the Ogg header when `seconds` is omitted, and `waveform` is 64 values from 0 to 100).
- `Outgoing.document(source, fileName, mimetype, caption, title, pageCount, thumbnail)`: defaults to `application/octet-stream` and uses `fileName` as `title` when omitted.
- `Outgoing.sticker(source, animated)`: must be WebP (ideally 512x512). Dimensions and animation are detected automatically when omitted.
- `Outgoing.location(location)`: static location pin.
- `Outgoing.contacts(contacts)`: one or more `ContactCard(name, vcard)` entries.
- `Outgoing.groupInvite(group, code, name, caption, expires, thumbnail)`: private group invite card.
- `Outgoing.proto(bytes)`: raw `Message` protobuf bytes.

### `SendOptions`

- `replyTo`: quotes the given `Message`.
- `mentions`: addresses mentioned with `@` in the text.
- `mentionEveryone`: notifies everyone in a group.
- `disappearsAfter`: seconds until the message disappears (match the chat's timer).
- `viewOnce`: allowed only on photos, regular videos (not round video notes), and audio/voice messages.
- `messageId`: reuse a specific id, for example when retrying a send.

### Albums, polls, events, sticker packs, forwarding, and scheduling

```dart
import 'dart:typed_data';

import 'package:wa_client/wa_client.dart';

Future<void> sendMore(
  WaClient client,
  String chat,
  Uint8List photoA,
  Uint8List photoB,
  Message toForward,
) async {
  // Album (two or more photos or videos)
  await client.messages.sendAlbum(
    to: chat,
    items: [
      Outgoing.image(source: MediaSource.bytes(bytes: photoA)),
      Outgoing.image(source: MediaSource.bytes(bytes: photoB)),
    ],
  );

  // Poll (selectable: 0 lets people pick any number; set correctOption for a quiz)
  final poll = await client.messages.sendPoll(
    to: chat,
    question: 'Tea or coffee?',
    options: const ['Tea', 'Coffee'],
    selectable: 1,
  );

  // Vote by option name; pass an empty list to withdraw your vote
  await client.messages.vote(poll: poll, options: const ['Tea']);

  // Calendar event
  final event = await client.messages.sendEvent(
    to: chat,
    event: CalendarEvent(
      name: 'Standup',
      start: DateTime.now().toUtc().add(const Duration(hours: 1)),
      cancelled: false,
      extraGuestsAllowed: false,
    ),
  );
  await client.messages.replyToEvent(event: event, reply: EventReply.going);

  // Forward without re-uploading media
  await client.messages.forward(message: toForward, to: chat);
}
```

Other specialized send methods:

- `sendStickerPack` bundles up to 60 WebP stickers (512x512) and a cover picture into a sticker pack; `fetchStickerPack` looks up one of WhatsApp's own packs.
- `schedule` and `unschedule` hand a text, photo, or video message to WhatsApp for later delivery to a person or group (even if your device is offline then). WhatsApp is still rolling this feature out, so accounts without it get a `WaException`.

## Uploading, downloading, and expired media

Pass media to `Outgoing` through `MediaSource`:

- `MediaSource.bytes(bytes: ...)` works on every platform.
- `MediaSource.file(path: ...)` reads from disk on native platforms and throws `WaException(WaErrorKind.invalidInput)` in browsers.

To download media from a received message:

- `await client.messages.download(media: media)` downloads and decrypts into memory as `Uint8List`. Works everywhere, including browsers and unencrypted channel media.
- `await client.messages.downloadToFile(media: media, path: path)` streams directly to a `.part` file and renames it when finished, using little memory. Not available in browsers.

WhatsApp removes old media from its servers after a while. If `download` or `downloadToFile` throws `WaException` with `kind == WaErrorKind.media` and `code == 404` or `410`, ask the sender's phone to upload it again, then download the returned `Media`:

```dart
import 'dart:typed_data';

import 'package:wa_client/wa_client.dart';

Future<Uint8List> downloadWithRetry(WaClient client, MessageKey key, Media media) async {
  try {
    return await client.messages.download(media: media);
  } on WaException catch (error) {
    if (error.kind == WaErrorKind.media && (error.code == 404 || error.code == 410)) {
      final fresh = await client.messages.requestMedia(key: key, media: media);
      return await client.messages.download(media: fresh);
    }
    rethrow;
  }
}
```

## Editing, deleting, reacting, pinning, and starring

```dart
import 'package:wa_client/wa_client.dart';

Future<void> messageActions(WaClient client, Message sent) async {
  // Edit text or media caption (your own messages sent less than 15 minutes ago)
  await client.messages.edit(key: sent.key, text: 'Corrected text');

  // React with an emoji, or pass '' to remove your reaction
  await client.messages.react(key: sent.key, emoji: '\u{1F44D}'); // thumbs up
  await client.messages.react(key: sent.key, emoji: '');

  // Pin, keep (in disappearing chats), and star
  await client.messages.pin(key: sent.key, time: PinTime.week);
  await client.messages.unpin(key: sent.key);
  await client.messages.keep(key: sent.key, keep: true);
  await client.messages.star(key: sent.key, starred: true);

  // Delete for everyone (your own message, or anyone's as a group admin)
  await client.messages.delete(key: sent.key);

  // Or delete only on your own devices
  await client.messages.deleteForMe(
    key: sent.key,
    sentAt: sent.timestamp,
    deleteMedia: true,
  );
}
```

Use `client.messages.editCaption(message: sent, caption: 'New caption')` to edit the caption of a photo, video, or document.

## Receipts and delivery status

- `MessageAcceptedEvent(chat, id, error)`: WhatsApp's server accepted your sent message, or refused it with an `error` string.
- `ReceiptEvent(receipt)`: reports `ReceiptKind.delivered`, `ReceiptKind.read`, or `ReceiptKind.played` (for voice notes and view-once). When `receipt.byMe` is `true`, you read or played it on another of your own devices.
- Send blue ticks with `await client.messages.markRead(keys: [...])` (respects your privacy settings).
- Report played voice messages with `await client.messages.markPlayed(keys: [...])`.

Note that `client.chats.setRead(...)` only marks a chat read or unread in your chat list across devices. Blue ticks come from `client.messages.markRead(...)`.

## Handling errors

Every method in `wa_client` reports failures as `WaException(kind, message, code)`. Check `error.kind`:

- `WaErrorKind.invalidInput`: bad argument or unsupported action (retrying will not help).
- `WaErrorKind.notConnected`: the client is offline right now.
- `WaErrorKind.timeout`: WhatsApp did not answer in time.
- `WaErrorKind.rejected`: WhatsApp refused the request (`error.code` holds WhatsApp's code).
- `WaErrorKind.media`: media server upload, download, or preview failed (`error.code` holds the HTTP status).
- `WaErrorKind.other`: storage or other internal failure.

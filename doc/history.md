# Keeping your own history

`wa_client`'s built-in storage holds your login and keys, not your chats and messages. If your app needs a chat list or message history that survives restarts, save it in your own database.

## What `wa_client`'s storage keeps

The SQLite database (native) and IndexedDB store (browsers) hold only what the WhatsApp protocol needs to stay logged in and decrypt messages:

- Your device credentials (`me`, keys, push name, status privacy)
- Signal encryption sessions, prekeys, signed prekeys, Kyber prekeys, and group sender keys
- App-state sync keys and versions
- Known contact device lists, cached group metadata, and `@s.whatsapp.net` / `@lid` address mappings
- Short-lived records needed for message retries and poll or event decryption

It does **not** store your chat list, your message history, or downloaded media files. There is no `messages.list()` or `chats.list()` method. When you reopen a linked client on the same storage, it logs straight back in, delivers messages that arrived while it was offline (`message.wasOffline == true`, ending with `CaughtUpEvent`), and does not ask the phone to replay earlier history.

## How history arrives from the phone

### Right after linking

Choose how much history to ask the phone for when you call `WhatsApp.open`:

- `HistoryAmount.none`: the phone sends no history sync.
- `HistoryAmount.recent` (default): the phone sends your latest chats (`HistoryKind.initial` and `HistoryKind.recent`, plus `HistoryKind.names` for push names and `HistoryKind.status` for recent status updates).
- `HistoryAmount.full`: asks the phone for everything it is willing to send, up to about a year (`HistoryKind.full`).

### On demand later

While connected, you can ask your phone for older messages at any time:

```dart
import 'package:wa_client/wa_client.dart';

Future<void> requestOlderHistory(WaClient client, Message oldestInChat) async {
  // Ask for up to 50 messages older than `oldestInChat` in that chat
  final chatRequestId = await client.messages.fetchHistory(
    oldest: oldestInChat.key,
    sentAt: oldestInChat.timestamp,
    count: 50,
  );
  print('Requested chat history: $chatRequestId');

  // Or ask for everything from the last 90 days (omit `days` for all the phone has)
  final fullRequestId = await client.messages.fetchFullHistory(days: 90);
  print('Requested full history: $fullRequestId');
}
```

Requested history arrives as `HistoryEvent`s whose `history.requestId` matches the returned string (and `history.kind == HistoryKind.requested`). Each `HistoryChat` also has `complete == true` when the phone has no older messages left for that chat.

### Chunking

A large sync arrives as many `HistoryEvent`s (up to 500 messages per event). Each `History` carries:

- `chats` (`List<HistoryChat>`): chat metadata (name, `otherId`, unread count, pinned, archived, locked, muted, disappearing timer, `lastMessage`, `complete`).
- `messages` (`List<Message>`): messages from those chats (or status updates).
- `names` (`List<PushName>`): display names people chose for themselves.
- `progress` (`int?`): rough percent complete when reported by the phone.

## Practical tips for storing chats and messages

Keep a local store (such as SQLite, Drift, or IndexedDB in browsers) and fold events into it as they arrive:

```dart
import 'package:wa_client/wa_client.dart';

void ingestHistory(
  History history, {
  required void Function(HistoryChat chat) upsertChat,
  required void Function(Message message) upsertMessage,
  required void Function(Message mutation) applyMutation,
}) {
  for (final chat in history.chats) {
    if (chat.id == 'status@broadcast') continue;
    upsertChat(chat);
  }

  // Insert regular messages before reactions, edits, and deletions so targets exist first.
  final mutations = <Message>[];
  for (final message in history.messages) {
    if (message.key.chat == 'status@broadcast') continue;
    if (message.content is ReactionContent ||
        message.content is EditContent ||
        message.content is DeletedContent) {
      mutations.add(message);
    } else {
      upsertMessage(message);
    }
  }
  for (final mutation in mutations) {
    applyMutation(mutation);
  }
}
```

A few details that save headaches later:

1. **Deduplicate by chat and `message.key.id`.** The same message can show up from `messages.send()`, live `MessageEvent`, history sync, and retry after `MessageUnreadableEvent`. If you stored a placeholder for `MessageUnreadableEvent`, replace it when a clean `MessageEvent` with the same `key.id` arrives.
2. **Apply mutations in order.** In history chunks, insert normal messages before `ReactionContent`, `EditContent`, and `DeletedContent` so target messages already exist in your store. Also apply `MessageStarredEvent`, `MessageDeletedForMeEvent`, and `ChatChangedEvent` (`ChatPinned`, `ChatMuted`, `ChatArchived`, `ChatLocked`, `ChatRead`, `ChatCleared`, `ChatDeleted`).
3. **Save `message.proto` if you want actions across restarts.** Methods like `messages.edit`, `delete`, `react`, `pin`, `star`, `markRead`, `fetchHistory`, and `requestMedia` only need `MessageKey`. However, `SendOptions(replyTo: message)`, `messages.forward`, `messages.editCaption`, `messages.vote`, `messages.replyToEvent`, `groups.shareHistory`, and `contacts.report` take a full `Message` and read `message.proto` (which also holds the encryption secret for polls and events you sent). Saving `message.proto` in your database lets all of those keep working after a restart.
4. **Save `Media` metadata (or cache downloaded files).** Media URLs expire on WhatsApp's servers over time. If a later download fails with HTTP 404 or 410, use `client.messages.requestMedia(key: ..., media: ...)` to ask the sender's phone to upload the file again.
5. **Merge `@s.whatsapp.net` and `@lid` aliases.** Save pairs from `HistoryChat.otherId` and `Message.chatAlt` so a person's history never splits into two chats. See [Addresses](addresses.md).
6. **Fetch group names after connecting.** History sync carries chat names, and `await client.groups.list()` gives you the current names of every group you belong to.
7. **Filter `status@broadcast`.** Status updates arrive in both `HistoryEvent` and `MessageEvent` under `chat == 'status@broadcast'`; keep them separate from your normal chat list.

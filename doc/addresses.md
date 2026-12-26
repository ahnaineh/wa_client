# Addresses

WhatsApp names people, groups, channels, and status feeds with JIDs ("Jabber IDs"). `wa_client` returns every address without a device suffix (for example `15550001234@s.whatsapp.net`, never `15550001234:1@s.whatsapp.net`).

## Address formats

| Format | What it names | Example |
| --- | --- | --- |
| Phone number (input only) | Shorthand for `@s.whatsapp.net` | `+1 (555) 000-1234` |
| `@s.whatsapp.net` | A person by phone number (country code + digits) | `15550001234@s.whatsapp.net` |
| `@lid` | A person by private linked ID | `915550001234@lid` |
| `@g.us` | A group or a community (and its subgroups) | `120363000000000000@g.us` |
| `@newsletter` | A channel | `120363000000000000@newsletter` |
| `status@broadcast` | The status feed | `status@broadcast` |

Anywhere a method accepts a person's address (`messages.send`, `contacts.info`, `groups.add`, `calls.start`, and others), you can pass either a full JID or a phone number with country code. If the string has no `@`, `wa_client` strips `+`, spaces, `-`, `(`, and `)`, checks that only digits remain, and turns it into `<digits>@s.whatsapp.net`. Anything else throws `WaException(WaErrorKind.invalidInput)`.

## Why one person has two addresses

WhatsApp is moving away from exposing phone numbers everywhere. Because of that, the same person often shows up under two addresses:

- Their phone-number address (`15550001234@s.whatsapp.net`), for example when you start a chat by phone number or import older history.
- Their private ID (`915550001234@lid`), used in groups, calls, and many direct messages.

Your own account has both too: `client.me?.id` is your `@s.whatsapp.net` address and `client.me?.lid` is your `@lid` address.

If your app keys chats strictly by `message.key.chat` without merging aliases, you can end up with two separate chat threads for the same person.

## Where `wa_client` tells you both addresses

`wa_client` surfaces both addresses wherever WhatsApp provides them:

1. **`Message.chatAlt` and `Message.senderAlt`:** on a live message (`MessageEvent`) in a direct chat, `chatAlt` is the other address of `message.key.chat`, also for what you wrote on your phone. `senderAlt` is the other address of `message.key.sender`, in groups too.
2. **`HistoryChat.otherId`:** in `HistoryEvent`, each `HistoryChat` includes both `id` and `otherId` when known.
3. **`client.contacts.addresses(id: ...)`:** looks up the engine's learned mapping and returns `Addresses(phone, lid)` once this device has seen both, or `null` if it has not yet learned the pair.
4. **Metadata objects:** `GroupMember` (`phone`, `lid`), `PersonInfo` (`phone`, `lid`), `NumberCheck` (`id`, `lid`), `CallParticipant` (`id`, `phone`), and `ChannelFollower` (`id`, `phone`).

## Merging a person's two addresses

Keep an alias map in your app that resolves any known address for a person to one canonical ID (for example, preferring `@s.whatsapp.net` over `@lid` once both are known). Whenever you learn a pair, merge any separate chat already stored under the secondary ID into the canonical chat.

```dart
import 'package:wa_client/wa_client.dart';

class AddressBook {
  final Map<String, String> _aliasToCanonical = {};

  /// Returns the single chat/person id your app uses for [id].
  String canonical(String id) => _aliasToCanonical[id] ?? id;

  /// Records that [a] and [b] belong to the same person.
  /// Returns `(kept, merged)` if two distinct ids were just linked, or `null`
  /// if they already pointed to the same canonical id.
  (String kept, String merged)? link(String a, String b) {
    final canonA = canonical(a);
    final canonB = canonical(b);
    if (canonA == canonB) return null;

    // Prefer @s.whatsapp.net over @lid when both are known.
    final kept = canonB.endsWith('@s.whatsapp.net') && !canonA.endsWith('@s.whatsapp.net')
        ? canonB
        : canonA;
    final merged = kept == canonA ? canonB : canonA;

    _aliasToCanonical[merged] = kept;
    for (final entry in _aliasToCanonical.entries.toList()) {
      if (entry.value == merged) {
        _aliasToCanonical[entry.key] = kept;
      }
    }
    return (kept, merged);
  }

  /// Learns from a message which addresses belong together.
  (String kept, String merged)? learnFrom(Message message) {
    final MessageKey(:chat, :sender) = message.key;
    if (message.chatAlt case final other?) return link(chat, other);
    if ((sender, message.senderAlt) case (final sender?, final other?)) return link(sender, other);
    return null;
  }
}
```

Also call `link(chat.id, chat.otherId!)` for every `HistoryChat` in `HistoryEvent` where `otherId != null`.

When `link` returns `(kept, merged)`:

1. Move any messages, unread counts, pin/mute/archive flags, and display names stored under `merged` into `kept`, deduplicating messages by `key.id`.
2. If the user currently has `merged` open in the UI, switch the open chat to `kept`.
3. Persist the alias mapping alongside your chat store so future restarts merge incoming events immediately.

Also listen for `NumberChangedEvent(oldId, newId)` when a contact changes their phone number, and check both `client.me?.id` and `client.me?.lid` (or use `message.key.fromMe` and `receipt.byMe`) when testing whether something came from your own account.

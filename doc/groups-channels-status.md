# Groups, communities, channels, and status

Groups and communities use `@g.us` addresses. Channels use `@newsletter` addresses. Status updates use `status@broadcast`.

## Groups

Send messages to a group with `client.messages.send(to: group.id, ...)`. Manage groups through `client.groups`.

```dart
import 'package:wa_client/wa_client.dart';

Future<void> runGroup(WaClient client, String member) async {
  final group = await client.groups.create(
    name: 'Weekend Hike',
    members: [member],
    settings: const GroupSettings(
      description: 'Trail plans and photos',
      disappearsAfter: 604800, // 7 days
    ),
  );

  // List every group you are in (including communities and their subgroups)
  final all = await client.groups.list();
  print('In ${all.length} groups');

  // Inspect members and settings
  final info = await client.groups.info(id: group.id);
  print('${info.name}: ${info.memberCount} members');

  // Update settings
  await client.groups.rename(id: group.id, name: 'Sunday Hike');
  await client.groups.describe(id: group.id, description: 'Meet at 8:00');
  await client.groups.setAdminsOnly(id: group.id, enabled: false);
  await client.groups.setInfoLocked(id: group.id, locked: true);
  await client.groups.setApprovalRequired(id: group.id, enabled: true);
}
```

### Adding members and handling privacy limits

`add`, `remove`, `promote`, and `demote` return a `List<MemberResult>`, one per person. Check `result.error`:

- `null`: the change worked.
- `403`: the person's privacy settings only allow group invitations. Send them an `Outgoing.groupInvite` using `result.inviteCode` and `result.inviteExpires`.
- `409`: the person is already in the group.

```dart
import 'package:wa_client/wa_client.dart';

Future<void> addOrInvite(WaClient client, Group group, String person) async {
  final results = await client.groups.add(id: group.id, members: [person]);
  for (final result in results) {
    if (result.error == 403 && result.inviteCode != null) {
      await client.messages.send(
        to: result.id,
        content: Outgoing.groupInvite(
          group: group.id,
          code: result.inviteCode!,
          name: group.name ?? 'Group',
          expires: result.inviteExpires,
        ),
      );
    }
  }
}
```

### Invite links and join approval

- `inviteLink(id: ...)` returns the `https://chat.whatsapp.com/...` URL; `resetInviteLink(id: ...)` revokes the old one and returns a new link.
- `preview(link: ...)` and `join(link: ...)` accept either the full link or just the invite code. `join` returns `Joined(group, pending)`, where `pending == true` means an admin must approve the request.
- When you receive a private invitation message (`GroupInviteContent`), accept it with `await client.groups.acceptInvite(message: message)`.
- Admins can inspect and process pending requests with `joinRequests`, `approve`, and `reject`.

Other group tools:

- `setPicture` crops any common picture format to a square JPEG (up to 640x640); `removePicture` clears it.
- `setAddingRestricted`, `setLinkRestricted`, `setHistoryRestricted`, `setForwardsRefused`, `setReportsAllowed`, `setAdvancedPrivacy`, and `setDisappearing` (0 turns it off; WhatsApp offers 1, 7, and 90 days).
- `setOwnTag` sets your personal label inside that group (pass `''` to clear it).
- `report` reports messages to group admins; admins list them with `reported`.
- `shareHistory` sends earlier `Message`s of the group to newer members.
- `leave` leaves the group.

### Group events

Changes made by anyone arrive on `client.events()` as `GroupChangedEvent(group: GroupChange(group, author, timestamp, kind))`. Match `group.kind` against `GroupAdded`, `GroupRemoved` (when `author` is the only entry in `members`, they left on their own), `GroupPromoted`, `GroupDemoted`, `GroupRenamed`, `GroupDescribed`, `GroupInfoLocked`, `GroupAdminsOnly`, `GroupDisappearing`, `GroupApprovalRequired`, `GroupJoinRequested`, `GroupJoinRequestWithdrawn`, `GroupAddingRestricted`, `GroupInviteLink`, `GroupCreated`, `GroupDeleted`, `GroupLinksChanged`, `GroupSuspended`, or `GroupOther`.

## Communities

A community groups related chats under one roof. It has a `@g.us` id (`GroupKind.community`) and automatically includes an announcements group (`GroupKind.announcements`) and typically a general group (`GroupKind.general`). Use `client.groups` for a community's name, picture, description, and settings, and `client.communities` for community structure:

```dart
import 'package:wa_client/wa_client.dart';

Future<void> runCommunity(WaClient client, String existingGroupId, String member) async {
  final community = await client.communities.create(
    name: 'Neighborhood',
    description: 'Local updates and clubs',
    approvalRequired: false,
    openGroups: false,
  );

  // Create a new subgroup inside the community
  final garden = await client.communities.createGroup(
    community: community.id,
    name: 'Garden Club',
    members: [member],
    hidden: false,
  );

  // Link an existing group; check any failures
  final failures = await client.communities.link(
    community: community.id,
    groups: [existingGroupId],
    hidden: false,
  );
  print('Link failures: ${failures.length}');

  // List subgroups (including ones you have not joined yet)
  final subgroups = await client.communities.groups(community: community.id);
  print('Subgroups: ${subgroups.map((g) => g.name).toList()}');

  // Unlink a group; removeOrphans removes people who are in no other subgroup
  await client.communities.unlink(
    community: community.id,
    groups: [garden.id],
    removeOrphans: false,
  );
}
```

Also available on `client.communities`:

- `list()`: all communities you are in.
- `joinGroup(community: ..., group: ...)`: join a subgroup of a community you belong to.
- `members(community: ...)`: everyone across the community's groups.
- `remove(community: ..., members: ...)`: remove people from the community and all its groups.
- `deactivate(community: ...)`: dissolve the community while leaving its groups intact.

To comment on a post in a community's announcements group, call `client.messages.comment(key: post.key, text: 'Thanks!')`. Incoming comments arrive as `CommentContent(target, content)`.

## Channels

Channels (newsletters) are one-to-many broadcast feeds with `@newsletter` addresses. Manage them with `client.channels`, and post, edit, delete, react, or vote through `client.messages`.

```dart
import 'package:wa_client/wa_client.dart';

Future<void> useChannels(WaClient client) async {
  final channel = await client.channels.create(
    name: 'Release Notes',
    description: 'Package updates',
  );

  // Post to your channel with client.messages
  await client.messages.send(
    to: channel.id,
    content: const Outgoing.text(text: 'Version 0.1.0 is out.'),
  );

  // Read posts, newest first, paginating with before: serverId
  final posts = await client.channels.messages(id: channel.id, count: 20);
  if (posts.isNotEmpty) {
    final older = await client.channels.messages(
      id: channel.id,
      count: 20,
      before: posts.last.serverId,
    );
    print('Loaded ${older.length} older posts');
  }

  // Subscribe to live reaction, vote, and forward counts
  final ttlSeconds = await client.channels.watch(id: channel.id);
  print('Watching counts for $ttlSeconds seconds');
}
```

Key details for channels:

- **Follow and browse:** `list`, `info`, `preview(link: ...)` (link or invite code), `follow`, `unfollow`, and `setMuted`.
- **Manage your channel:** `create`, `update`, `setPicture`, `removePicture`, `delete`, `setActivityMuted`, `followers(id: ..., count: ...)`, `transfer(id: ..., newOwner: ...)`, and `demote(id: ..., admin: ...)`.
- **Deleted posts:** in `channels.messages(...)`, a deleted post still has a `ChannelMessage` entry with `message == null`.
- **Public media:** media in channels is not encrypted (`media.mediaKey` is empty; `client.messages.download` handles it automatically). Channels do not accept documents or sticker packs.
- **Live counts:** `channels.watch(id: ...)` returns how many seconds WhatsApp will send `ChannelUpdatedEvent` updates. Call `watch` again when that time expires to keep receiving counts.
- **Reactions and votes:** pass the post's `MessageKey` (which includes `serverId`) to `client.messages.react` or `client.messages.vote`.

## Status updates

Status updates disappear after 24 hours.

- **Reading others' status updates:** they arrive on `client.events()` as normal `MessageEvent`s whose `message.key.chat` is `'status@broadcast'`. React or mark them read with `client.messages.react` and `client.messages.markRead`. Filter out `'status@broadcast'` if you build a regular chat list.
- **Posting and deleting:** WhatsApp does not keep your recipient list on its servers for linked devices. You must pass the contact addresses who should receive the status in `recipients`. Check `client.status.privacy` (`StatusPrivacy?`, `null` until synced from the phone) to see the audience rule configured on the phone (`StatusAudience.contacts`, `StatusAudience.contactsExcept`, or `StatusAudience.only`).
- **Supported content:** text, photo, video, or voice message (`Outgoing.text`, `.image`, `.video`, `.audio`).

```dart
import 'package:wa_client/wa_client.dart';

Future<void> postAndDeleteStatus(WaClient client, List<String> contacts) async {
  // Check the phone's status privacy setting if available
  final privacy = client.status.privacy;
  final recipients = switch (privacy?.audience) {
    StatusAudience.only => privacy!.people,
    StatusAudience.contactsExcept =>
      contacts.where((c) => !privacy!.people.contains(c)).toList(),
    _ => contacts,
  };

  final posted = await client.status.post(
    content: const Outgoing.text(text: 'Out for a walk'),
    recipients: recipients,
    style: const StatusStyle(
      background: 0xFF1F7A63,
      font: StatusFont.systemBold,
    ),
  );

  // Pass the same recipients list to delete it
  await client.status.delete(key: posted.key, recipients: recipients);
}
```

Use `await client.status.setMuted(person: ..., muted: true)` to hide someone's status updates.

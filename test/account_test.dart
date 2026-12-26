@TestOn('vm')
library;

import 'dart:convert';

import 'package:test/test.dart';
import 'package:wa_client/wa_client.dart';

import 'support.dart';

const me = '15550005001@s.whatsapp.net';

void main() {
  late World world;
  late TestClient dart;
  late WaClient client;
  late Peer peer;

  setUpAll(() async {
    world = await World.start();
    (peer, dart) = await (world.peer('15550005002'), world.client(phone: '15550005001')).wait;
    client = dart.client;
  });
  tearDownAll(() => world.stop());

  /// What the phone sees as the last value of a synced setting.
  Future<Map<String, dynamic>> setting(String collection, List<String> index) async {
    final all = await world.call('/settings?jid=$me&collection=$collection') as List;
    return (all.lastWhere((s) => jsonEncode(s['index']).startsWith(jsonEncode(index).replaceAll(']', ''))) as Map)['value'] as Map<String, dynamic>;
  }

  Future<void> change(String collection, List<String> index, Map<String, Object?> value, [int version = 1]) =>
      world.call('/setting', {'jid': me, 'collection': collection, 'index': index, 'value': value, 'version': version});

  test('changes chats, and the phone follows', () async {
    await client.chats.setPinned(chat: peer.jid, pinned: true);
    expect((await setting('regular_low', ['pin_v1']))['pinAction'], {'pinned': true});
    await client.chats.mute(chat: peer.jid);
    expect((await setting('regular_high', ['mute']))['muteAction']['muted'], isTrue);
    await client.chats.unmute(chat: peer.jid);
    expect((await setting('regular_high', ['mute']))['muteAction']['muted'], isFalse);
    await client.chats.setArchived(chat: peer.jid, archived: true);
    expect((await setting('regular_low', ['archive']))['archiveChatAction']['archived'], isTrue);
    await client.chats.setRead(chat: peer.jid, read: false);
    expect((await setting('regular_low', ['markChatAsRead']))['markChatAsReadAction']['read'], isFalse);
    final sent = await client.messages.send(to: peer.jid, content: const Outgoing.text(text: 'star me'));
    await client.messages.star(key: sent.key, starred: true);
    expect((await setting('regular_high', ['star']))['starAction'], {'starred': true});
    await client.contacts.save(id: peer.jid, name: 'Bo Baileys', firstName: 'Bo', onPhone: false);
    expect((await setting('critical_unblock_low', ['contact']))['contactAction']['fullName'], 'Bo Baileys');
  });

  test('follows changes on the phone', () async {
    await change('regular_low', ['pin_v1', peer.jid], {'pinAction': {'pinned': false}}, 5);
    final pinned = await dart.next<ChatChangedEvent>((e) => e.change is ChatPinned && !(e.change as ChatPinned).pinned);
    expect(pinned.chat, anyOf(peer.jid, peer.lid));
    await change('critical_unblock_low', ['contact', peer.jid], {'contactAction': {'fullName': 'New Name', 'firstName': 'New'}}, 2);
    await dart.next<ContactChangedEvent>((e) => e.name == 'New Name');
    await change('critical_block', ['setting_pushName'], {'pushNameSetting': {'name': 'Me Again'}});
    await dart.next<OwnNameChangedEvent>((e) => e.name == 'Me Again');
    expect(client.profile.name, 'Me Again');
  });

  test('labels chats', () async {
    final id = await client.labels.create(name: 'Customer', color: 3);
    await client.labels.add(label: id, chat: peer.jid);
    final labels = await client.labels.list();
    expect(labels.single.name, 'Customer');
    expect(labels.single.chats, hasLength(1));
    await change('regular', ['label_edit', '7'], {'labelEditAction': {'name': 'From phone', 'color': 1, 'deleted': false}}, 3);
    expect((await dart.next<LabelChangedEvent>((e) => e.id == '7')).name, 'From phone');
    expect(await client.labels.create(name: 'Next', color: 0), '8');
  });

  test('shows typing and presence', () async {
    await client.contacts.watch(id: peer.jid);
    await peer.call('sendPresenceUpdate', ['available']);
    final online = await dart.next<PresenceChangedEvent>();
    expect(online.online, isTrue);
    await peer.call('sendPresenceUpdate', ['composing', me]);
    final typing = await dart.next<TypingEvent>();
    expect(typing.state, TypingState.typing);
    await client.chats.setTyping(chat: peer.jid, state: TypingState.recording);
    await peer.next('presence.update', (d) => jsonEncode(d).contains('recording'));
  });

  test('looks people up', () async {
    final [known, unknown] = await client.contacts.check(numbers: ['+1 555 000-5002', '15559999999']);
    expect((known.exists, unknown.exists), (true, false));
    final info = await client.contacts.info(ids: [peer.jid]);
    expect(info.single.about, 'Hey there');
    expect(info.single.devices, contains(1));
    final addresses = await client.contacts.addresses(id: peer.jid);
    expect(addresses, Addresses(phone: peer.jid, lid: peer.lid));
    expect(await client.contacts.picture(id: peer.jid, full: true), isNull);
  });

  test('blocks and unblocks', () async {
    await client.contacts.block(id: peer.jid);
    expect(await client.contacts.blocked(), hasLength(1));
    await client.contacts.unblock(id: peer.jid);
    expect(await client.contacts.blocked(), isEmpty);
  });

  test('changes the profile and privacy', () async {
    await client.profile.setAbout(text: 'Busy');
    await client.profile.setPicture(picture: MediaSource.bytes(bytes: base64Decode(png)));
    expect((await client.contacts.picture(id: me, full: false))?.url, endsWith('-preview.jpg'));
    await client.profile.removePicture();
    expect(await client.contacts.picture(id: me, full: false), isNull);
    await client.profile.setName(name: 'Dart');
    expect(client.profile.name, 'Dart');
    await client.profile.setPrivacy(setting: PrivacySetting.lastSeen, choice: PrivacyChoice.contacts);
    expect(await client.profile.privacy(), contains(const Privacy(setting: PrivacySetting.lastSeen, choice: PrivacyChoice.contacts)));
  });

  test('posts and reads status updates', () async {
    final posted = await client.status.post(content: const Outgoing.text(text: 'my day'), recipients: [peer.jid]);
    final got = await peer.text('my day');
    expect(got['key']['remoteJid'], 'status@broadcast');
    await client.status.delete(key: posted.key, recipients: [peer.jid]);
    await peer.send('status@broadcast', {'text': 'their day'}, {'statusJidList': [me]});
    final theirs = await dart.text('their day');
    expect(theirs.key.chat, 'status@broadcast');
    expect([theirs.key.sender, theirs.senderAlt], contains(peer.jid));
  });

  test('gets history from the phone', () async {
    await world.call('/history', {
      'jid': '15550005001:1@s.whatsapp.net',
      'sync': {
        'syncType': 'RECENT',
        'conversations': [
          {
            'id': peer.jid,
            'name': 'Bo',
            'unreadCount': 2,
            'messages': [
              {'message': {'key': {'remoteJid': peer.jid, 'fromMe': false, 'id': 'OLD1'}, 'messageTimestamp': 1700000000, 'message': {'conversation': 'long ago'}}},
            ],
          },
        ],
        'pushnames': [{'id': peer.jid, 'pushname': 'Bo'}],
      },
    });
    final chats = <HistoryChat>[], old = <Message>[];
    while (chats.isEmpty || old.isEmpty) {
      final history = (await dart.next<HistoryEvent>()).history;
      chats.addAll(history.chats);
      old.addAll(history.messages);
    }
    expect((chats.single.name, chats.single.unread), ('Bo', 2));
    expect((old.single.content as TextContent).text, 'long ago');
  });
}

const png = 'iVBORw0KGgoAAAANSUhEUgAAAAIAAAACCAIAAAD91JpzAAAAEElEQVR4nGP4z8AARAwQCgAf7gP9i18U1AAAAABJRU5ErkJggg==';

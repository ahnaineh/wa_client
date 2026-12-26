@TestOn('vm')
library;

import 'package:test/test.dart';
import 'package:wa_client/wa_client.dart';

import 'support.dart';

void main() {
  late World world;
  late TestClient dart;
  late Peer peer;
  late Groups groups;

  setUpAll(() async {
    world = await World.start();
    (peer, dart) = await (world.peer('15550004002'), world.client(phone: '15550004001')).wait;
    groups = dart.client.groups;
  });
  tearDownAll(() => world.stop());

  Future<T> change<T extends GroupChangeKind>(String group) async {
    final event = await dart.next<GroupChangedEvent>((e) => e.group.group == group && e.group.kind is T);
    return event.group.kind as T;
  }

  test('makes a group and talks in it', () async {
    final group = await groups.create(name: 'Friends', members: [peer.jid], settings: const GroupSettings(description: 'All of us'));
    expect(group.name, 'Friends');
    expect(group.members, hasLength(2));
    await peer.next('groups.upsert', (d) => d[0]['subject'] == 'Friends');

    await dart.client.messages.send(to: group.id, content: const Outgoing.text(text: 'hi all'));
    await peer.text('hi all');
    await peer.send(group.id, {'text': 'hi from Baileys'});
    final answer = await dart.text('hi from Baileys');
    expect(answer.key.chat, group.id);
    expect(answer.key.sender, peer.lid);
    await dart.client.messages.react(key: answer.key, emoji: '🙂');
    await peer.next('messages.reaction', (d) => '$d'.contains('🙂'));
    await dart.client.messages.markRead(keys: [answer.key]);
    await peer.next('message-receipt.update', (d) => '$d'.contains(answer.key.id));

    final found = await groups.info(id: group.id);
    expect(found.description, 'All of us');
    expect(found.members.map((m) => m.phone), containsAll([peer.jid, '15550004001@s.whatsapp.net']));
    expect(found.members.singleWhere((m) => m.lid != peer.lid).role, GroupRole.superAdmin);
    expect((await groups.list()).map((g) => g.id), contains(group.id));
  });

  test('changes a group', () async {
    final group = await groups.create(name: 'Changing', members: [peer.jid]);
    final id = group.id;
    await groups.rename(id: id, name: 'Changed');
    await peer.next('groups.update', (d) => d[0]['subject'] == 'Changed');
    await groups.describe(id: id, description: 'New');
    await groups.setAdminsOnly(id: id, enabled: true);
    await groups.setInfoLocked(id: id, locked: true);
    await groups.setDisappearing(id: id, seconds: 86400);
    await groups.setApprovalRequired(id: id, enabled: true);
    await groups.setAddingRestricted(id: id, adminsOnly: true);
    final changed = await groups.info(id: id);
    expect((changed.name, changed.description, changed.adminsOnly, changed.infoLocked), ('Changed', 'New', true, true));
    expect((changed.disappearsAfter, changed.approvalRequired, changed.addingRestricted), (86400, true, true));

    final promoted = await groups.promote(id: id, members: [peer.jid]);
    expect(promoted.single.error, isNull);
    await peer.call('groupUpdateSubject', [id, 'By Baileys']);
    expect((await change<GroupRenamed>(id)).name, 'By Baileys');
    await peer.call('groupSettingUpdate', [id, 'not_announcement']);
    expect((await change<GroupAdminsOnly>(id)).enabled, isFalse);
    await groups.demote(id: id, members: [peer.jid]);
    await expectLater(peer.call('groupUpdateSubject', [id, 'No']), throwsStateError);
    await groups.remove(id: id, members: [peer.jid]);
    expect((await groups.info(id: id)).members, hasLength(1));
    await groups.leave(id: id);
    await expectLater(groups.rename(id: id, name: 'x'), throwsA(isA<WaException>().having((e) => e.code, 'code', 403)));
  });

  test('invites and joins', () async {
    final group = await groups.create(name: 'Open', members: []);
    final link = await groups.inviteLink(id: group.id);
    expect(link, startsWith('https://chat.whatsapp.com/'));
    await peer.call('groupAcceptInvite', [link.split('/').last]);
    expect((await change<GroupAdded>(group.id)).members, [peer.lid]);
    expect(await groups.resetInviteLink(id: group.id), isNot(link));

    final theirs = await peer.call('groupCreate', ['Theirs', <String>[]]);
    final code = await peer.call('groupInviteCode', [theirs['id']]);
    final preview = await groups.preview(link: 'https://chat.whatsapp.com/${code['value']}');
    expect(preview.name, 'Theirs');
    final joined = await groups.join(link: 'https://chat.whatsapp.com/${code['value']}?mode=x');
    expect(joined, Joined(group: theirs['id'] as String, pending: false));
    await peer.send(theirs['id'] as String, {'text': 'welcome'});
    await dart.text('welcome');
  });

  test('lets admins approve who joins', () async {
    final group = await groups.create(name: 'Door', members: [], settings: const GroupSettings(approvalRequired: true));
    final link = await groups.inviteLink(id: group.id);
    await peer.call('groupAcceptInvite', [link.split('/').last]);
    expect((await change<GroupJoinRequested>(group.id)).members, [peer.lid]);
    expect((await groups.joinRequests(id: group.id)).single.id, peer.lid);
    expect((await groups.approve(id: group.id, people: [peer.jid])).single.error, isNull);
    expect((await groups.info(id: group.id)).members, hasLength(2));
  });

  test('runs a community', () async {
    final communities = dart.client.communities;
    final town = await communities.create(name: 'Town', description: 'Everyone', approvalRequired: true, openGroups: false);
    expect(town.kind, GroupKind.community);
    expect((await communities.list()).map((c) => c.id), [town.id]);
    final own = await communities.groups(community: town.id);
    expect(own.map((g) => g.kind), unorderedEquals([GroupKind.announcements, GroupKind.general]));

    final choir = await communities.createGroup(community: town.id, name: 'Choir', members: [peer.jid], hidden: false);
    expect((choir.name, choir.community), ('Choir', town.id));
    expect(await communities.members(community: town.id), hasLength(2));
    final chess = await groups.create(name: 'Chess', members: []);
    final failed = await communities.link(community: town.id, groups: [chess.id, '1@g.us'], hidden: false);
    expect(failed, [const LinkFailure(group: '1@g.us', code: 404)]);
    expect((await communities.groups(community: town.id)).map((g) => g.name), containsAll(['Choir', 'Chess']));
    expect(await communities.unlink(community: town.id, groups: [chess.id], removeOrphans: false), isEmpty);
    expect((await communities.joinGroup(community: town.id, group: choir.id)).id, choir.id);
    await communities.remove(community: town.id, members: [peer.jid]);
    expect((await groups.info(id: choir.id)).members, hasLength(1));
    await communities.deactivate(community: town.id);
    expect(await communities.list(), isEmpty);
  });
}

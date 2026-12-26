@TestOn('vm')
library;

import 'package:test/test.dart';
import 'package:wa_client/wa_client.dart';

import 'support.dart';

void main() {
  late World world;
  late WaClient owner;
  late TestClient fan;

  setUpAll(() async {
    world = await World.start();
    final (a, b) = await (world.client(phone: '15550006001'), world.client(phone: '15550006002')).wait;
    (owner, fan) = (a.client, b);
  });
  tearDownAll(() => world.stop());

  test('runs a channel that others follow', () async {
    final channel = await owner.channels.create(name: 'News', description: 'Daily');
    final id = channel.id;
    expect((channel.name, channel.description, channel.role), ('News', 'Daily', ChannelRole.owner));
    final channels = fan.client.channels;
    final preview = await channels.preview(link: channel.link!);
    expect((preview.id, preview.role), (id, ChannelRole.guest));
    expect((await channels.follow(id: id)).role, ChannelRole.follower);
    expect((await channels.list()).map((c) => c.id), [id]);
    expect((await owner.channels.followers(id: id, count: 10)).map((f) => f.role), [ChannelRole.owner, ChannelRole.follower]);

    await owner.messages.send(to: id, content: const Outgoing.text(text: 'Extra!'));
    final post = await fan.text('Extra!');
    expect((post.key.chat, post.key.serverId, post.key.fromMe), (id, 101, false));

    expect(await channels.watch(id: id), 300);
    await fan.client.messages.react(key: post.key, emoji: '👍');
    final counts = (await fan.next<ChannelUpdatedEvent>()).messages.single;
    expect(counts.serverId, 101);
    expect(counts.reactions, [const ReactionCount(key: '👍', count: 1)]);

    await owner.messages.edit(key: (await owner.channels.messages(id: id, count: 1)).single.message!.key, text: 'Extra, extra!');
    final edit = (await fan.message((m) => m.content is EditContent)).content as EditContent;
    expect((edit.target.id, (edit.content as TextContent).text), (post.key.id, 'Extra, extra!'));

    await owner.messages.sendPoll(to: id, question: 'Good?', options: ['Yes', 'No'], selectable: 1);
    final poll = await fan.message((m) => m.content is PollContent);
    await fan.client.messages.vote(poll: poll, options: ['Yes']);
    final votes = (await fan.next<ChannelUpdatedEvent>()).messages.single.votes.single;
    expect(votes.count, 1);
    expect(votes.key, (poll.content as PollContent).poll.options.first.hash);

    final all = await channels.messages(id: id, count: 10);
    expect(all.map((m) => m.serverId), [102, 101]);
    expect(((all.last.message!.content as TextContent).text, all.last.edited, all.last.views), ('Extra, extra!', true, 7));
    expect((await channels.messages(id: id, count: 10, before: 102)).map((m) => m.serverId), [101]);

    await owner.messages.delete(key: poll.key);
    expect(((await fan.message((m) => m.content is DeletedContent)).content as DeletedContent).target.id, poll.key.id);

    await channels.setMuted(id: id, muted: true);
    expect((await channels.info(id: id)).muted, isTrue);
    final changed = await owner.channels.update(id: id, name: 'Old news');
    expect((changed.name, changed.description), ('Old news', 'Daily'));
    await channels.unfollow(id: id);
    expect(await channels.list(), isEmpty);
    await owner.channels.delete(id: id);
    await expectLater(channels.info(id: id), throwsA(isA<WaException>()));
  });
}

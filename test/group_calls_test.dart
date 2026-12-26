@TestOn('vm')
library;

import 'package:test/test.dart';
import 'package:wa_client/wa_client.dart';

import 'call_support.dart';
import 'support.dart';

void main() {
  late World world;
  late TestClient alice, bob, carol;
  const phones = ['15550007101', '15550007102', '15550007103'];
  final people = [for (final phone in phones.skip(1)) '$phone@s.whatsapp.net'];

  setUpAll(() async {
    world = await World.start();
    (alice, bob, carol) = await (world.client(phone: phones[0]), world.client(phone: phones[1]), world.client(phone: phones[2])).wait;
  });
  tearDownAll(() => world.stop());

  Future<Side> answer(TestClient client, String id, String? group) async {
    final ring = await client.next<CallChangedEvent>((e) => e.call.callId == id && e.call.state == CallState.ringing);
    expect(ring.call.group, group);
    expect(ring.call.from, startsWith('9${phones.first}@'));
    return Side(await client.client.calls.answer(callId: id));
  }

  List<CallParticipant> roster(int connected) => [
    for (final (i, phone) in phones.indexed)
      CallParticipant(id: '9$phone@lid', phone: '$phone@s.whatsapp.net', connected: i < connected),
  ];

  Future<void> changed(Side side, int connected) async {
    final expected = unorderedEquals(roster(connected));
    final update = await side.next<CallParticipantsChanged>((e) => expected.matches(e.participants, {}));
    expect(update.participants, expected);
    expect(side.call.participants, expected);
  }

  Future<void> speak(Side side, int pitch, List<Side> others) async {
    await (side.call.playAudio(samples: tone(pitch, seconds: 1.5)), Future.wait(others.map((other) => other.hears(pitch)))).wait;
  }

  Future<void> leave(Side side) async {
    await side.call.hangUp();
    expect((await side.next<CallEnded>()).reason, CallEnd.hungUp);
    expect(side.call.isConnected, isFalse);
  }

  test('calls several people and keeps talking when one leaves', () async {
    final a = Side(await alice.client.calls.startWith(people: people));
    expect(a.call.participants, unorderedEquals(roster(1)));
    final b = await answer(bob, a.call.id, null);
    await (a.next<CallConnected>(), b.next<CallConnected>(), changed(a, 2)).wait;
    final c = await answer(carol, a.call.id, null);
    await (c.next<CallConnected>(), changed(a, 3), changed(b, 3)).wait;
    expect(c.call.participants, unorderedEquals(roster(3)));

    await speak(a, 440, [b, c]);
    await speak(b, 660, [a, c]);
    await speak(c, 880, [a, b]);
    await c.call.raiseHand(raised: true);
    for (final side in [a, b]) {
      final hand = await side.next<CallHandRaised>();
      expect((hand.person, hand.raised), ('9${phones[2]}@lid', true));
    }
    b.call.react(emoji: '👍');
    for (final side in [a, c]) {
      final reaction = await side.next<CallReacted>();
      expect((reaction.person, reaction.emoji), ('9${phones[1]}@lid', '👍'));
    }

    await leave(c);
    await (changed(a, 2), changed(b, 2)).wait;
    await speak(a, 550, [b]);
    await speak(b, 770, [a]);
    await (leave(a), leave(b)).wait;
  }, timeout: const Timeout(Duration(seconds: 60)));

  test('rings the members of a group', () async {
    final group = await alice.client.groups.create(name: 'Friends', members: people);
    final a = Side(await alice.client.calls.startInGroup(group: group.id));
    final b = await answer(bob, a.call.id, group.id);
    final c = await answer(carol, a.call.id, group.id);
    await (a.next<CallConnected>(), b.next<CallConnected>(), c.next<CallConnected>(), changed(a, 3)).wait;
    await speak(c, 500, [a, b]);
    await (leave(a), leave(b), leave(c)).wait;
  });

  test('previews and joins a call link', () async {
    final link = await alice.client.calls.createLink();
    expect(link, startsWith('https://call.whatsapp.com/voice/'));
    final preview = await bob.client.calls.previewLink(link: link);
    expect(preview.creator, '9${phones.first}@lid');
    expect(preview.creatorPhone, '${phones.first}@s.whatsapp.net');
    expect(preview.video, isFalse);
    expect(preview.needsApproval, isFalse);
    final (first, second) = await (alice.client.calls.joinLink(link: link), bob.client.calls.joinLink(link: link)).wait;
    final (a, b) = (Side(first), Side(second));
    await (a.next<CallConnected>(), b.next<CallConnected>()).wait;
    final c = Side(await carol.client.calls.joinLink(link: link));
    await (c.next<CallConnected>(), changed(a, 3), changed(b, 3)).wait;
    expect(c.call.id, a.call.id);
    expect(b.call.id, a.call.id);
    await speak(c, 600, [a, b]);
    await (leave(a), leave(b), leave(c)).wait;
  });

  test('joins a video link with the camera off or on', () async {
    final link = await alice.client.calls.createLink(video: true);
    // A shared link may look different and still lead to the same call.
    final shared = '${link.replaceFirst('/video/', '/VIDEO/')}?ref=/voice/';
    expect((await bob.client.calls.previewLink(link: shared)).video, isTrue);
    final (first, second) = await (alice.client.calls.joinLink(link: link, video: true), bob.client.calls.joinLink(link: shared)).wait;
    final (a, b) = (Side(first), Side(second));
    await (a.next<CallConnected>(), b.next<CallConnected>()).wait;
    await speak(b, 600, [a]);
    await (leave(a), leave(b)).wait;
  });
}

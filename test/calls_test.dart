@TestOn('vm')
library;

import 'dart:async';

import 'package:test/test.dart';
import 'package:wa_client/wa_client.dart';

import 'call_support.dart';
import 'support.dart';

void main() {
  late World world;
  late TestClient alice, bob;

  setUpAll(() async {
    world = await World.start();
    (alice, bob) = await (world.client(phone: '15550007001'), world.client(phone: '15550007002')).wait;
  });
  tearDownAll(() => world.stop());

  Future<CallChange> ring(String id) async => (await bob.next<CallChangedEvent>((e) => e.call.callId == id && e.call.state == CallState.ringing)).call;

  Future<(Side, Side)> connected({bool video = false}) async {
    final out = Side(await alice.client.calls.start(to: '15550007002@s.whatsapp.net', video: video));
    final ringing = await ring(out.call.id);
    expect(ringing.video, video);
    final into = Side(await bob.client.calls.answer(callId: ringing.callId, video: video));
    await (out.next<CallConnected>(), into.next<CallConnected>()).wait;
    return (out, into);
  }

  test('talks both ways', () async {
    final (out, into) = await connected();
    expect(out.call.isConnected, isTrue);
    unawaited(out.call.playAudio(samples: tone(440, seconds: 3)));
    unawaited(into.call.playAudio(samples: tone(660, seconds: 3)));
    await (into.hears(440), out.hears(660)).wait;

    await out.call.setMuted(muted: true);
    expect((await into.next<CallMuteChanged>()).muted, isTrue);
    expect(out.call.isMuted, isTrue);

    await out.call.hangUp();
    expect((await out.next<CallEnded>()).reason, CallEnd.hungUp);
    expect((await into.next<CallEnded>()).reason, CallEnd.hungUpByPeer);
    expect(into.call.isConnected, isFalse);
  });

  test('sends a live microphone', () async {
    final (out, into) = await connected();
    final sound = tone(500, seconds: 2);
    for (var i = 0; i < sound.length; i += 320) {
      out.call.sendAudio(samples: sound.sublist(i, i + 320));
      await Future<void>.delayed(const Duration(milliseconds: 20));
    }
    await into.hears(500);
    await into.call.hangUp();
    expect((await out.next<CallEnded>()).reason, CallEnd.hungUpByPeer);
  });

  test('declines a call', () async {
    final out = Side(await alice.client.calls.start(to: '15550007002@s.whatsapp.net'));
    final ringing = await ring(out.call.id);
    await bob.client.calls.decline(callId: ringing.callId);
    expect((await out.next<CallEnded>()).reason, CallEnd.declined);
    await expectLater(bob.client.calls.answer(callId: ringing.callId), throwsA(isA<WaException>()));
  });

  test('gives up a call that nobody answered', () async {
    final out = Side(await alice.client.calls.start(to: '15550007002@s.whatsapp.net'));
    final ringing = await ring(out.call.id);
    expect(ringing.from, startsWith('915550007001'));
    await out.call.hangUp();
    expect((await out.next<CallEnded>()).reason, CallEnd.hungUp);
    await bob.next<CallChangedEvent>((e) => e.call.callId == ringing.callId && e.call.state != CallState.ringing);
    await expectLater(bob.client.calls.answer(callId: ringing.callId), throwsA(isA<WaException>()));
  });

  test('refuses a number without WhatsApp', () async {
    await expectLater(
      alice.client.calls.start(to: '15559999999@s.whatsapp.net'),
      throwsA(isA<WaException>().having((e) => e.message, 'message', contains('not on WhatsApp'))),
    );
  });

  test('shows pictures', () async {
    final (out, into) = await connected(video: true);
    Future<void> film(Side from, int count) async {
      for (var i = 0; i < count; i++) {
        from.call.sendVideo(picture: picture(i, key: i % 10 == 0), time: i * 50);
        await Future<void>.delayed(const Duration(milliseconds: 50));
      }
    }

    await (film(out, 40), film(into, 40)).wait;
    for (final side in [out, into]) {
      await until(() => side.pictures.length > 20, () => 'only ${side.pictures.length} pictures');
      final first = side.pictures.first;
      expect(first.keyframe, isTrue);
      expect(first.data, anyOf([for (var i = 0; i < 40; i += 10) picture(i, key: true)]));
      expect(side.pictures[1].time - first.time, 50);
    }
    await out.call.hangUp();
    await into.next<CallEnded>();
  });

  test('switches to video and back', () async {
    final (out, into) = await connected();
    await out.call.startVideo();
    await into.next<CallVideoRequested>();
    await into.call.acceptVideo();
    await out.next<CallVideoChanged>((e) => e.visible);
    // It is on already. Refusing that must not turn the camera off.
    await expectLater(out.call.startVideo(), throwsA(isA<WaException>()));
    for (var i = 0; i < 30; i++) {
      out.call.sendVideo(picture: picture(i, key: i % 10 == 0), time: i * 50);
      into.call.sendVideo(picture: picture(i, key: i % 10 == 0), time: i * 50);
      await Future<void>.delayed(const Duration(milliseconds: 50));
    }
    await until(() => out.pictures.length > 10 && into.pictures.length > 10, () => '${out.pictures.length} and ${into.pictures.length} pictures; saw ${out.seen} and ${into.seen}');
    await out.call.stopVideo();
    expect((await into.next<CallVideoChanged>((e) => !e.visible)).visible, isFalse);
    await out.call.hangUp();
    await into.next<CallEnded>();
  });

  test('ends for both when one side loses the relay', () async {
    final (out, into) = await connected();
    await world.call('/call/lose', {'id': out.call.id});
    await (out.next<CallEnded>(), into.next<CallEnded>()).wait;
  }, timeout: const Timeout(Duration(minutes: 2)));
}

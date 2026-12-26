@TestOn('browser')
library;

import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:http/http.dart' as http;
import 'package:test/test.dart';
import 'package:wa_client/wa_client.dart';

import 'call_support.dart';

const jid = '15550003001@s.whatsapp.net';
const friend = '15550003002@s.whatsapp.net';

void main() {
  late int port;
  late String relay;

  setUpAll(() async {
    final channel = spawnHybridUri('server/hybrid.dart', stayAlive: true);
    final server = jsonDecode(await channel.stream.first as String) as Map;
    port = server['port'] as int;
    relay = server['relay'] as String;
    await WhatsApp.load(webFolder: 'http://127.0.0.1:$port/engine/');
  });

  Future<Object?> call(String path, Map<String, Object?> body) async {
    final response = await http.post(Uri.parse('http://127.0.0.1:$port$path'), body: jsonEncode(body));
    if (response.statusCode != 200) throw StateError(response.body);
    return jsonDecode(response.body);
  }

  Future<List<Object?>> phone(String jid) async =>
      jsonDecode((await http.get(Uri.parse('http://127.0.0.1:$port/phone?jid=$jid'))).body) as List;

  Future<(WaClient, List<WaEvent>)> open(String storage, {String? phone}) async {
    final client = await WhatsApp.open(
      storage: storage,
      testServer: TestServer(url: 'ws://127.0.0.1:$port/ws/chat', mediaUrl: 'http://127.0.0.1:$port/media', relayFingerprint: relay),
    );
    final seen = <WaEvent>[];
    client.events().listen((event) {
      seen.add(event);
      if (event is QrCodeEvent && phone != null) {
        unawaited(call('/scan', {'qr': event.code, 'phone': phone}));
        phone = null;
      }
    });
    await client.connect();
    return (client, seen);
  }

  Future<T> event<T extends WaEvent>(List<WaEvent> seen, [bool Function(T)? test]) async {
    for (var i = 0; i < 400; i++) {
      for (final one in seen) {
        if (one is T && (test == null || test(one))) return one;
      }
      await Future<void>.delayed(const Duration(milliseconds: 50));
    }
    throw TimeoutException('no $T in $seen');
  }

  test('links, talks, and is still logged in after a restart', () async {
    final (other, otherSeen) = await open('friend', phone: '15550003002');
    await event<ConnectedEvent>(otherSeen);
    final (client, seen) = await open('restart', phone: '15550003001');
    await event<ConnectedEvent>(seen);

    await client.messages.send(to: friend, content: const Outgoing.text(text: 'from a browser'));
    await event<MessageEvent>(otherSeen, (e) => '${e.message.content}'.contains('from a browser'));
    final bytes = Uint8List.fromList(List.generate(100000, (i) => i % 256));
    await client.messages.send(to: friend, content: Outgoing.document(source: MediaSource.bytes(bytes: bytes), fileName: 'a.bin'));
    final file = await event<MessageEvent>(otherSeen, (e) => e.message.content is DocumentContent);
    expect(await other.messages.download(media: (file.message.content as DocumentContent).media), bytes);
    await client.close();

    // Written while it was away.
    await other.messages.send(to: jid, content: const Outgoing.text(text: 'welcome back'));
    final (again, seenAgain) = await open('restart');
    await event<ConnectedEvent>(seenAgain);
    await event<MessageEvent>(seenAgain, (e) => '${e.message.content}'.contains('welcome back'));
    expect(seenAgain.whereType<QrCodeEvent>(), isEmpty);
    await again.messages.send(to: friend, content: const Outgoing.text(text: 'thanks'));
    await event<MessageEvent>(otherSeen, (e) => '${e.message.content}'.contains('thanks'));
    expect(jsonEncode(await phone(friend)), isNot(contains('"error"')));

    await again.logout();
    final (fresh, seenFresh) = await open('restart');
    await event<QrCodeEvent>(seenFresh);
    await fresh.close();
    await other.close();
  });

  test('refuses to open one login twice', () async {
    final (client, _) = await open('twice');
    await expectLater(open('twice'), throwsA(isA<WaException>()));
    await client.close();
    final (again, _) = await open('twice');
    await again.close();
  });

  test('calls and is called', () async {
    final (alice, aliceSeen) = await open('caller', phone: '15550003003');
    final (bob, bobSeen) = await open('called', phone: '15550003004');
    await (event<ConnectedEvent>(aliceSeen), event<ConnectedEvent>(bobSeen)).wait;

    final out = Side(await alice.calls.start(to: '15550003004@s.whatsapp.net', video: true));
    final ringing = await event<CallChangedEvent>(bobSeen, (e) => e.call.state == CallState.ringing);
    final into = Side(await bob.calls.answer(callId: ringing.call.callId, video: true));
    await (out.next<CallConnected>(), into.next<CallConnected>()).wait;

    unawaited(out.call.playAudio(samples: tone(440, seconds: 3)));
    unawaited(into.call.playAudio(samples: tone(660, seconds: 3)));
    for (var i = 0; i < 40; i++) {
      out.call.sendVideo(picture: picture(i, key: i % 10 == 0), time: i * 50);
      await Future<void>.delayed(const Duration(milliseconds: 50));
    }
    await (into.hears(440), out.hears(660)).wait;
    expect(into.pictures.length, greaterThan(20));

    await into.call.hangUp();
    expect((await out.next<CallEnded>()).reason, CallEnd.hungUpByPeer);
    await (alice.close(), bob.close()).wait;
  });
}

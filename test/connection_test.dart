@TestOn('vm')
library;

import 'dart:io';

import 'package:test/test.dart';
import 'package:wa_client/wa_client.dart';

import 'support.dart';

void main() {
  late World world;
  setUp(() async => world = await World.start());
  tearDown(() => world.stop());

  test('links with a QR code, connects, and logs in again after a restart', () async {
    final first = await world.client(phone: '15550001001');
    final paired = await first.next<PairedEvent>();
    expect(paired.id, '15550001001@s.whatsapp.net');
    expect(first.client.me?.lid, '915550001001@lid');
    final messages = first.client.messages;
    await first.client.close();
    await first.next<StoppedEvent>();
    // SQLite removes this file when it closes the database, however long Dart keeps the client.
    expect(File('${first.storage}-wal').existsSync(), isFalse);
    expect(first.client.me, isNull);
    await expectLater(
      messages.send(to: '15550001001@s.whatsapp.net', content: const Outgoing.text(text: 'x')),
      throwsA(isA<WaException>().having((e) => e.kind, 'kind', WaErrorKind.notConnected)),
    );

    final second = await world.client(storage: first.storage);
    expect(second.client.me?.id, '15550001001@s.whatsapp.net');
    expect(second.seen.whereType<QrCodeEvent>(), isEmpty);
  });

  test('starts fresh after a logout', () async {
    final first = await world.client(phone: '15550001002');
    await first.client.logout();
    await first.next<LoggedOutEvent>();
    expect(File('${first.storage}-wal').existsSync(), isFalse);

    final again = await WhatsApp.open(storage: first.storage, testServer: TestServer(url: 'ws://127.0.0.1:${world.port}/ws/chat'));
    expect(again.me, isNull);
    final test = TestClient(again, first.storage);
    await again.connect();
    await test.next<QrCodeEvent>();
    await again.close();
  });

  test('comes back after a dropped connection', () async {
    final client = await world.client(phone: '15550001003');
    await world.call('/drop', {'jid': '15550001003:1@s.whatsapp.net'});
    await client.next<DisconnectedEvent>();
    await client.next<ConnectedEvent>();
  });

  test('says what is wrong with an argument', () async {
    final client = await world.client(phone: '15550001004');
    await expectLater(
      client.client.messages.send(to: 'nonsense', content: const Outgoing.text(text: 'x')),
      throwsA(isA<WaException>().having((e) => e.kind, 'kind', WaErrorKind.invalidInput)),
    );
  });

  test('asks for a code to type on the phone', () async {
    final client = await world.client();
    await client.next<QrCodeEvent>();
    final code = await client.client.requestPairingCode(phoneNumber: '+1 (555) 000-1005');
    expect(code.replaceAll('-', ''), hasLength(8));
  });
}

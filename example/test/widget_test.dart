import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:wa_client/wa_client.dart';
import 'package:wa_client_example/main.dart';
import 'package:wa_client_example/models.dart';
import 'package:wa_client_example/session_state.dart';

final Uint8List _samplePng = base64Decode(
  'iVBORw0KGgoAAAANSUhEUgAAAAIAAAACCAIAAAD91JpzAAAAEElEQVR4nGP4z8AARAwQCgAf7gP9i18U1AAAAABJRU5ErkJggg==',
);

Message _msg(String chat, String id, MessageContent content, {bool fromMe = false, String? pushName, QuotedMessage? quoted}) =>
    Message(
      key: MessageKey(chat: chat, id: id, sender: fromMe ? null : chat, fromMe: fromMe),
      timestamp: DateTime.utc(2026, 6, 1, 10, 0),
      pushName: pushName,
      content: content,
      quoted: quoted,
      mentions: const <String>[],
      mentionsEveryone: false,
      forwards: 0,
      viewOnce: false,
      wasOffline: false,
      proto: Uint8List(0),
    );

void main() {
  testWidgets('LinkScreen displays QR code and pairing code modes', (tester) async {
    final session = SessionState();
    addTearDown(session.dispose);

    await tester.pumpWidget(WhatsAppExampleApp(session: session, autoStart: false));
    expect(find.text('Link this device'), findsOneWidget);

    session.applyEvent(const WaEvent.qrCode(code: '2@test-qr', validSeconds: 60));
    await tester.pump();
    expect(find.byType(QrImageView), findsOneWidget);

    await tester.tap(find.text('Phone number'));
    await tester.pumpAndSettle();
    session.applyEvent(const WaEvent.pairingCode(code: 'WXYZ1234', validSeconds: 180));
    await tester.pump();
    expect(find.text('WXYZ-1234'), findsOneWidget);

    session.applyEvent(const WaEvent.pairingFailed(reason: 'QR expired'));
    await tester.pump();
    expect(find.textContaining('QR expired'), findsOneWidget);
  });

  testWidgets('wide layout shows chat, image, reactions, call trouble, hang up, and disconnect', (tester) async {
    tester.view.physicalSize = const Size(1100, 760);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final session = SessionState();
    addTearDown(session.dispose);

    const alice = '15550001001@s.whatsapp.net';
    session.applyEvent(const WaEvent.paired(id: '15550009999@s.whatsapp.net', lid: '9@lid', platform: 'desktop'));
    session.applyEvent(const WaEvent.connected());

    final m1 = _msg(alice, 'M1', const MessageContent.text(text: 'Got the photo?'), pushName: 'Alice');
    session.applyEvent(WaEvent.message(message: m1));
    session.applyEvent(
      WaEvent.message(
        message: _msg(
          alice,
          'M2',
          const MessageContent.text(text: 'Yes, thanks!'),
          fromMe: true,
          quoted: QuotedMessage(key: m1.key, content: m1.content),
        ),
      ),
    );
    session.applyEvent(
      WaEvent.message(
        message: _msg(
          alice,
          'M3',
          const MessageContent.reaction(target: MessageKey(chat: alice, id: 'M2', fromMe: true), emoji: '❤️'),
        ),
      ),
    );
    session.applyEvent(
      WaEvent.message(
        message: _msg(
          alice,
          'M4',
          MessageContent.image(
            media: Media(
              kind: MediaKind.image,
              mimetype: 'image/png',
              size: _samplePng.length,
              directPath: '/p.png',
              mediaKey: Uint8List(32),
              sha256: Uint8List(32),
              encryptedSha256: Uint8List(32),
            ),
            caption: 'Sunset',
          ),
        ),
      ),
    );
    session.chats.cacheMediaForTest('M4', _samplePng);

    await tester.pumpWidget(WhatsAppExampleApp(session: session, autoStart: false));
    await tester.pump();

    expect(find.text('Alice'), findsOneWidget);
    await tester.tap(find.text('Alice'));
    await tester.pump();

    expect(find.text('Yes, thanks!'), findsOneWidget);
    expect(find.text('Sunset'), findsOneWidget);
    expect(find.text('❤️'), findsOneWidget);
    expect(find.byType(Image), findsOneWidget);

    // Incoming call -> active call -> trouble("no sound arrives") -> user hangs up.
    session.applyEvent(
      const WaEvent.callChanged(call: CallChange(callId: 'C1', from: alice, video: false, state: CallState.ringing)),
    );
    await tester.pump();
    expect(find.text('Incoming voice call'), findsOneWidget);

    session.calls.setActiveCallForTest(
      const ActiveCall(callId: 'C1', peerId: alice, phase: ActiveCallPhase.connected),
    );
    session.calls.applyCallEvent(const CallEvent.trouble(message: 'no sound arrives'));
    await tester.pump();

    expect(find.text('no sound arrives'), findsOneWidget);
    expect(find.text('Hang up'), findsOneWidget);

    await tester.tap(find.text('Hang up'));
    await tester.pump();
    expect(find.text('Call ended'), findsOneWidget);

    // Disconnected banner appears and clears on reconnect.
    session.applyEvent(const WaEvent.disconnected(reason: 'socket closed'));
    await tester.pump();
    expect(find.textContaining('socket closed'), findsOneWidget);

    session.applyEvent(const WaEvent.connected());
    await tester.pump();
    expect(find.textContaining('socket closed'), findsNothing);
  });

  testWidgets('narrow phone layout navigates between chat list and conversation', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final session = SessionState();
    addTearDown(session.dispose);

    const bob = '15550002002@s.whatsapp.net';
    session.applyEvent(const WaEvent.paired(id: '15550009999@s.whatsapp.net', lid: '9@lid', platform: 'android'));
    session.applyEvent(const WaEvent.connected());
    session.applyEvent(WaEvent.message(message: _msg(bob, 'B1', const MessageContent.text(text: 'On mobile?'), pushName: 'Bob')));

    await tester.pumpWidget(WhatsAppExampleApp(session: session, autoStart: false));
    await tester.pump();

    await tester.tap(find.text('Bob'));
    await tester.pump();
    expect(find.byTooltip('Back to chats'), findsOneWidget);
    expect(find.text('On mobile?'), findsOneWidget);

    await tester.tap(find.byTooltip('Back to chats'));
    await tester.pump();
    expect(find.byTooltip('Back to chats'), findsNothing);
  });
}

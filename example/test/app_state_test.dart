import 'dart:async';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:mp_audio_stream/mp_audio_stream.dart';
import 'package:wa_client/wa_client.dart';
import 'package:wa_client_example/call_audio.dart';
import 'package:wa_client_example/models.dart';
import 'package:wa_client_example/session_state.dart';

Message _msg(String chat, String id, MessageContent content, {bool fromMe = false, DateTime? at, String? chatAlt}) => Message(
  chatAlt: chatAlt,
  key: MessageKey(chat: chat, id: id, sender: fromMe ? null : chat, fromMe: fromMe),
  timestamp: at ?? DateTime.utc(2026, 6, 1, 12),
  content: content,
  mentions: const <String>[],
  mentionsEveryone: false,
  forwards: 0,
  viewOnce: false,
  wasOffline: false,
  proto: Uint8List(0),
);

class _FakeOutput implements AudioStream {
  @override
  int init({int bufferMilliSec = 3000, int waitingBufferMilliSec = 100, int channels = 1, int sampleRate = 44100, bool fadeOnExhaust = false}) => 0;
  @override
  int push(Float32List buf) => 0;
  @override
  void resetStat() {}
  @override
  void resume() {}
  @override
  AudioStreamStat stat() => AudioStreamStat.empty();
  @override
  void uninit() {}
}

class _FakeCall implements Call {
  final eventsCtrl = StreamController<CallEvent>.broadcast();
  final audioCtrl = StreamController<Int16List>.broadcast();
  int hangUpCount = 0;

  @override
  String get id => 'CALL-1';
  @override
  bool get isConnected => true;
  @override
  bool get isMuted => false;
  @override
  Stream<CallEvent> events() => eventsCtrl.stream;
  @override
  Stream<Int16List> audio() => audioCtrl.stream;
  @override
  Future<void> hangUp() async {
    hangUpCount++;
    eventsCtrl.add(const CallEvent.ended(reason: CallEnd.hungUp));
  }

  @override
  Never noSuchMethod(Invocation i) => throw UnimplementedError('${i.memberName}');
}

class _FakeMessages implements Messages {
  int sendCount = 0;
  Completer<Message>? nextSend;

  @override
  Future<Message> send({required String to, required Outgoing content, SendOptions? options}) async {
    sendCount++;
    return nextSend != null ? nextSend!.future : _msg(to, 'S$sendCount', const MessageContent.text(text: 'hi'), fromMe: true);
  }

  @override
  Future<void> markRead({required List<MessageKey> keys}) async {}

  @override
  Never noSuchMethod(Invocation i) => throw UnimplementedError('${i.memberName}');
}

class _FakeCalls implements Calls {
  int startCount = 0;
  Completer<Call>? nextStart;

  @override
  Future<Call> start({required String to, bool? video}) async {
    startCount++;
    return nextStart != null ? nextStart!.future : _FakeCall();
  }

  @override
  Never noSuchMethod(Invocation i) => throw UnimplementedError('${i.memberName}');
}

class _FakeClient implements WaClient {
  _FakeClient({this.meValue});
  final Me? meValue;
  final eventsCtrl = StreamController<WaEvent>.broadcast();
  final fakeMessages = _FakeMessages();
  final fakeCalls = _FakeCalls();
  int connectCount = 0;
  int logoutCount = 0;
  int closeCount = 0;

  @override
  Me? get me => meValue;
  @override
  Messages get messages => fakeMessages;
  @override
  Calls get calls => fakeCalls;
  @override
  Stream<WaEvent> events() => eventsCtrl.stream;
  @override
  Future<void> connect() async => connectCount++;
  @override
  Future<void> logout() async {
    logoutCount++;
    eventsCtrl.add(const WaEvent.loggedOut(reason: 'user'));
  }

  @override
  Future<void> close() async => closeCount++;

  @override
  Never noSuchMethod(Invocation i) => throw UnimplementedError('${i.memberName}');
}

void main() {
  const alice = '15550001001@s.whatsapp.net';

  test('tracks history, unread count, ticks, reactions, edits, and deletions', () {
    final session = SessionState();
    addTearDown(session.dispose);
    session.applyEvent(const WaEvent.paired(id: '15550009999@s.whatsapp.net', lid: '9@lid', platform: 'android'));
    session.applyEvent(const WaEvent.connected());
    session.applyEvent(
      WaEvent.history(
        history: History(
          kind: HistoryKind.initial,
          chats: [HistoryChat(id: alice, name: 'Alice', unread: 1, markedUnread: false, archived: false, pinned: false, locked: false, lastMessage: DateTime.utc(2026, 6, 1, 11), complete: true)],
          messages: [_msg(alice, 'H1', const MessageContent.text(text: 'Old'))],
          names: const [PushName(id: alice, name: 'Alice')],
        ),
      ),
    );
    expect(session.chats.chats.single.unreadCount, 1);
    session.chats.selectChat(alice);
    expect(session.chats.chats.single.unreadCount, 0);

    final out = _msg(alice, 'O1', const MessageContent.text(text: 'Draft'), fromMe: true);
    session.applyEvent(WaEvent.message(message: out));
    session.applyEvent(WaEvent.receipt(receipt: Receipt(chat: alice, by: alice, messageIds: const ['O1'], kind: ReceiptKind.read, byMe: false, timestamp: DateTime.utc(2026, 6, 1, 12, 1))));
    session.applyEvent(WaEvent.receipt(receipt: Receipt(chat: alice, by: alice, messageIds: const ['O1'], kind: ReceiptKind.delivered, byMe: false, timestamp: DateTime.utc(2026, 6, 1, 12, 2))));
    expect(session.chats.selectedChat!.messages.last.status, DeliveryStatus.read);

    session.applyEvent(WaEvent.message(message: _msg(alice, 'R1', MessageContent.reaction(target: out.key, emoji: '👍'))));
    expect(session.chats.selectedChat!.messages.last.reactionCounts, {'👍': 1});
    session.applyEvent(WaEvent.message(message: _msg(alice, 'E1', MessageContent.edit(target: out.key, content: const MessageContent.text(text: 'Edited')), fromMe: true)));
    expect(session.chats.selectedChat!.messages.last.edited, isTrue);
    session.applyEvent(WaEvent.message(message: _msg(alice, 'D1', MessageContent.deleted(target: out.key), fromMe: true)));
    expect(session.chats.selectedChat!.messages.last.deleted, isTrue);
  });

  test('keeps one chat for the two addresses of a person', () {
    const private = '91@lid';
    final session = SessionState();
    addTearDown(session.dispose);
    session.applyEvent(const WaEvent.connected());
    session.applyEvent(WaEvent.message(message: _msg(alice, 'O1', const MessageContent.text(text: 'Hi'), fromMe: true)));
    session.chats.selectChat(alice);
    // A receipt can name the other address before any message showed that they belong together.
    session.applyEvent(WaEvent.receipt(receipt: Receipt(chat: private, by: private, messageIds: const ['O1'], kind: ReceiptKind.read, byMe: false, timestamp: DateTime.utc(2026))));
    expect(session.chats.selectedChat!.messages.single.status, DeliveryStatus.read);

    session.applyEvent(WaEvent.message(message: _msg(private, 'I1', const MessageContent.text(text: 'Hello'), chatAlt: alice)));
    session.applyEvent(WaEvent.message(message: _msg(private, 'I2', const MessageContent.text(text: 'Again'))));
    expect(session.chats.chats.single.messages.map((m) => m.key.id), unorderedEquals(['O1', 'I1', 'I2']));
  });

  test('logout closes old client, cancels listener, and opens a fresh client', () async {
    final opened = <_FakeClient>[];
    final session = SessionState(
      resolveStorage: () async => 'test.db',
      openClient: (_) async {
        final client = _FakeClient(meValue: opened.isEmpty ? const Me(id: '15550009999@s.whatsapp.net', name: 'Me') : null);
        opened.add(client);
        return client;
      },
    );
    addTearDown(session.dispose);

    await session.start();
    expect(opened[0].eventsCtrl.hasListener, isTrue);

    await session.logout();
    expect((opened[0].logoutCount, opened[0].closeCount, opened[0].eventsCtrl.hasListener), (1, 1, false));
    expect(opened, hasLength(2));
    expect((opened[1].connectCount, opened[1].eventsCtrl.hasListener), (1, true));
  });

  test('two quick taps on send or call run once, and Trouble still allows hang up', () async {
    final client = _FakeClient(meValue: const Me(id: '15550009999@s.whatsapp.net', name: 'Me'));
    final session = SessionState(
      resolveStorage: () async => 'test.db',
      openClient: (_) async => client,
      callAudio: CallAudio(requestPermission: () async => false, createOutput: _FakeOutput.new),
    );
    addTearDown(session.dispose);

    await session.start();
    session.applyEvent(const WaEvent.connected());
    session.chats.openChatByInput(alice);

    final pendingSend = Completer<Message>();
    client.fakeMessages.nextSend = pendingSend;
    final sends = Future.wait<void>([session.chats.sendText('hi'), session.chats.sendText('hi')]);
    pendingSend.complete(_msg(alice, 'S1', const MessageContent.text(text: 'hi'), fromMe: true));
    await sends;
    expect(client.fakeMessages.sendCount, 1);

    final pendingCall = Completer<Call>();
    client.fakeCalls.nextStart = pendingCall;
    final calls = Future.wait<void>([session.calls.startVoiceCall(alice), session.calls.startVoiceCall(alice)]);
    final fakeCall = _FakeCall();
    pendingCall.complete(fakeCall);
    await calls;
    expect(client.fakeCalls.startCount, 1);

    fakeCall.eventsCtrl.add(const CallEvent.trouble(message: 'no sound arrives'));
    await Future<void>.delayed(Duration.zero);
    expect(session.calls.active?.troubleMessage, 'no sound arrives');

    await session.calls.hangUp();
    await Future<void>.delayed(Duration.zero);
    expect((fakeCall.hangUpCount, session.calls.active, fakeCall.eventsCtrl.hasListener), (1, null, false));
    expect(session.calls.lastEndedMessage, 'Call ended');
  });

  test('microphone does not start if call ends while permission dialog is open', () async {
    final permission = Completer<bool>();
    var micOpened = false;
    var micCancelled = false;
    final audio = CallAudio(
      requestPermission: () => permission.future,
      openMicStream: () async {
        micOpened = true;
        return const Stream<Uint8List>.empty();
      },
      cancelMic: () async => micCancelled = true,
      disposeMic: () async {},
      createOutput: _FakeOutput.new,
    );
    final call = _FakeCall();

    final starting = audio.start(call, isMuted: () => false, onWarning: (_) {});
    await audio.stop();
    permission.complete(true);
    await starting;

    expect((micOpened, micCancelled, call.audioCtrl.hasListener), (false, true, false));
    await audio.dispose();
  });

  test('PCM byte decoder handles odd split chunks and formats WaException', () {
    final decoder = Pcm16ByteDecoder();
    expect(decoder.decode(Uint8List.fromList([0x01, 0x00, 0xFF])), Int16List.fromList([1]));
    expect(decoder.decode(Uint8List.fromList([0xFF, 0x00, 0x80])), Int16List.fromList([-1, -32768]));
    expect(pcm16ToFloat32(Int16List.fromList([-32768, 0, 16384]))[2], closeTo(0.5, 1e-6));
    expect(
      formatWaError(const WaException(kind: WaErrorKind.rejected, message: 'forbidden', code: 403)),
      'WhatsApp refused the request: forbidden (code 403)',
    );
    expect(formatPairingCode('abcd1234'), 'ABCD-1234');
  });
}

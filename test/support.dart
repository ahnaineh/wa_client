import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:wa_client/wa_client.dart';

/// Starts the helper processes that stand in for WhatsApp and for other people.
class World {
  World._(this._server, this.port, this.rootKey, this.folder);

  final Process _server;
  final int port;
  final String rootKey;
  final Directory folder;
  final _peers = <Peer>[];
  final _clients = <TestClient>[];

  static Future<World> start() async {
    // WA_LOG=1 shows what the engine does.
    if (Platform.environment.containsKey('WA_LOG')) {
      await WhatsApp.load();
      logs(level: LogLevel.debug).listen((line) => stderr.writeln('${DateTime.now()} $line'));
    }
    final server = await Process.start('node', ['server.mjs'], workingDirectory: 'test/server');
    server.stderr.transform(utf8.decoder).listen((text) => stderr.write('server: $text'));
    final first = await server.stdout.transform(utf8.decoder).transform(const LineSplitter()).first;
    final {'port': int port, 'rootKey': String rootKey} = jsonDecode(first) as Map;
    return World._(server, port, rootKey, Directory.systemTemp.createTempSync('wa_client'));
  }

  Future<void> stop() async {
    for (final client in _clients) {
      if (!client.stopped) await client.client.close();
    }
    for (final peer in _peers) {
      peer._process.kill();
    }
    _server.kill();
    folder.deleteSync(recursive: true);
  }

  Future<Object?> call(String path, [Map<String, Object?>? body]) async {
    final http = HttpClient();
    try {
      final uri = Uri.parse('http://127.0.0.1:$port$path');
      final request = body == null ? await http.getUrl(uri) : await http.postUrl(uri);
      if (body != null) request.write(jsonEncode(body));
      final response = await request.close();
      final text = await utf8.decodeStream(response);
      if (response.statusCode != 200) throw StateError(text);
      return jsonDecode(text);
    } finally {
      http.close();
    }
  }

  /// What the phone of an account received.
  Future<List<Object?>> phone(String jid) async => await call('/phone?jid=$jid') as List;

  /// The real Baileys, linked to the phone with this number.
  Future<Peer> peer(String phone) async {
    final process = await Process.start('node', ['baileys_peer.mjs', '$port', rootKey, phone], workingDirectory: 'test/server');
    final peer = Peer._(process, phone);
    _peers.add(peer);
    await peer.next('open');
    return peer;
  }

  /// Our own client. With a [phone] it links to it and waits until it is ready.
  Future<TestClient> client({String? phone, String? storage, HistoryAmount history = HistoryAmount.recent}) async {
    final path = storage ?? '${folder.path}/${phone ?? 'client'}-${_clients.length}.db';
    final client = await WhatsApp.open(
      storage: path,
      deviceName: 'Test',
      history: history,
      testServer: TestServer(url: 'ws://127.0.0.1:$port/ws/chat', mediaUrl: 'http://127.0.0.1:$port/media'),
    );
    final test = TestClient(client, path);
    _clients.add(test);
    if (phone != null) {
      var scanned = false;
      client.events().listen((event) {
        if (event is QrCodeEvent && !scanned) {
          scanned = true;
          unawaited(call('/scan', {'qr': event.code, 'phone': phone}));
        }
      });
    }
    await client.connect();
    if (phone != null || storage != null) await test.next<ConnectedEvent>();
    return test;
  }
}

/// Remembers what happened, so that a test can ask for it later.
class TestClient {
  TestClient(this.client, this.storage) {
    client.events().listen((event) {
      if (event is StoppedEvent) stopped = true;
      _seen.add(event);
      _news.add(null);
    });
  }

  final WaClient client;
  final String storage;
  final _seen = <WaEvent>[];
  final _news = StreamController<void>.broadcast();
  bool stopped = false;

  List<WaEvent> get seen => List.unmodifiable(_seen);

  /// The first event of this kind that nobody asked for yet.
  Future<T> next<T extends WaEvent>([bool Function(T event)? test]) async {
    final deadline = DateTime.now().add(const Duration(seconds: 20));
    while (true) {
      final index = _seen.indexWhere((e) => e is T && (test == null || test(e)));
      if (index >= 0) return _seen.removeAt(index) as T;
      final left = deadline.difference(DateTime.now());
      if (left.isNegative) throw TimeoutException('no $T; saw ${_seen.map((e) => e.runtimeType).toList()}');
      await _news.stream.first.timeout(left, onTimeout: () {});
    }
  }

  Future<Message> message([bool Function(Message message)? test]) async =>
      (await next<MessageEvent>((e) => test == null || test(e.message))).message;

  Future<Message> text(String text) => message((m) => switch (m.content) {
    TextContent(text: final t) => t == text,
    _ => false,
  });
}

class Peer {
  Peer._(this._process, this.phone) {
    _process.stderr.transform(utf8.decoder).transform(const LineSplitter()).listen((line) {
      if (!line.contains('"515"')) stderr.writeln(line);
    });
    _process.stdout.transform(utf8.decoder).transform(const LineSplitter()).listen((line) {
      final message = jsonDecode(line) as Map<String, Object?>;
      if (message['id'] case final int id) {
        final answer = _calls.remove(id)!;
        final error = message['error'];
        error == null ? answer.complete(message['result']) : answer.completeError(StateError('$error'));
      } else {
        _seen.add(message);
        _news.add(null);
      }
    });
  }

  final Process _process;
  final String phone;
  final _calls = <int, Completer<Object?>>{};
  final _seen = <Map<String, Object?>>[];
  final _news = StreamController<void>.broadcast();
  int _id = 0;

  String get jid => '$phone@s.whatsapp.net';
  String get lid => '9$phone@lid';

  Future<Map<String, dynamic>> call(String method, List<Object?> args) async {
    final answer = _calls[++_id] = Completer();
    _process.stdin.writeln(jsonEncode({'id': _id, 'method': method, 'args': args}));
    return switch (await answer.future) {
      final Map<String, dynamic> map => map,
      final other => {'value': other},
    };
  }

  Future<Map<String, dynamic>> send(String to, Map<String, Object?> content, [Map<String, Object?> options = const {}]) =>
      call('sendMessage', [to, content, options]);

  Future<Object?> next(String event, [bool Function(dynamic data)? test]) async {
    final deadline = DateTime.now().add(const Duration(seconds: 20));
    while (true) {
      final index = _seen.indexWhere((e) => e['event'] == event && (test == null || test(e['data'])));
      if (index >= 0) return _seen.removeAt(index)['data'];
      final left = deadline.difference(DateTime.now());
      if (left.isNegative) throw TimeoutException('no $event; saw ${_seen.map((e) => jsonEncode(e)).join('\n')}');
      await _news.stream.first.timeout(left, onTimeout: () {});
    }
  }

  /// The next message with a [field] such as `conversation` that passes [test].
  Future<Map<String, dynamic>> message(String field, [bool Function(dynamic value)? test]) async {
    Map<String, dynamic>? found;
    await next('messages.upsert', (data) {
      for (final message in data['messages'] as List) {
        final content = message['message'];
        if (content is Map && content[field] != null && (test == null || test(content[field]))) {
          found = message as Map<String, dynamic>;
        }
      }
      return found != null;
    });
    return found!;
  }

  Future<Map<String, dynamic>> text(String text) async {
    Map<String, dynamic>? found;
    await next('messages.upsert', (data) {
      for (final message in data['messages'] as List) {
        final content = message['message'];
        if (content is Map && (content['conversation'] ?? content['extendedTextMessage']?['text']) == text) {
          found = message as Map<String, dynamic>;
        }
      }
      return found != null;
    });
    return found!;
  }
}

/// Bytes the way Baileys' JSON writes them.
Map<String, Object?> buffer(List<int> bytes) => {'type': 'Buffer', 'data': base64Encode(bytes)};

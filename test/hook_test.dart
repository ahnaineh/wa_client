@TestOn('vm')
library;

import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:test/test.dart';

import '../hook/download.dart';

void main() {
  const asset = 'x86_64-unknown-linux-gnu-libwa_client_core.so';
  const content = 'test library';
  final digest = sha256.convert(utf8.encode(content)).toString();
  late Directory shared;
  late HttpServer server;
  late String base;
  late List<String> requests;
  late String body;
  late int status;

  setUp(() async {
    shared = await Directory.systemTemp.createTemp('wa_hook');
    server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    base = 'http://127.0.0.1:${server.port}/v1';
    requests = [];
    body = content;
    status = HttpStatus.ok;
    server.listen((request) async {
      requests.add(request.uri.path);
      request.response.statusCode = status;
      request.response.write(body);
      await request.response.close();
    });
  });

  tearDown(() async {
    await server.close(force: true);
    await shared.delete(recursive: true);
  });

  Future<Uri?> fetch({bool enabled = true, String name = asset}) =>
      downloadLibrary(shared: shared.uri, asset: name, enabled: enabled, base: base, checksums: {asset: digest});

  test('disabled downloads and unlisted targets leave the build to Rust', () async {
    expect(await fetch(enabled: false), isNull);
    expect(await fetch(name: 'another-target'), isNull);
    expect(requests, isEmpty);
    expect(shared.listSync(), isEmpty);
  });

  test('the verified cache works offline and is checked on every read', () async {
    final uri = (await fetch())!;
    expect(requests, ['/v1/$asset']);
    final file = File.fromUri(uri);
    expect(await file.readAsString(), content);
    await server.close(force: true);
    expect(await fetch(), uri);
    expect(await fetch(enabled: false), isNull);
    await file.writeAsString('corrupted');
    await expectLater(fetch(), throwsA(isA<StateError>().having((e) => e.message, 'message', contains('SHA-256 mismatch'))));
  });

  test('bad bytes are never published to the cache', () async {
    body = 'wrong library';
    await expectLater(fetch(), throwsA(isA<StateError>().having((e) => e.message, 'message', contains(asset))));
    expect(shared.listSync(recursive: true).whereType<File>(), isEmpty);
    body = content;
    expect(await fetch(), isNotNull);
    expect(requests, hasLength(2));
  });

  test('even a matching error body cannot be used as a library', () async {
    status = HttpStatus.notFound;
    expect(await fetch(), isNull);
    expect(shared.listSync(recursive: true).whereType<File>(), isEmpty);
  });
}

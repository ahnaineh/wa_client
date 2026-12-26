import 'dart:convert';
import 'dart:io';

import 'package:stream_channel/stream_channel.dart';

/// Starts the test server for a test that runs in a browser.
Future<void> hybridMain(StreamChannel<Object?> channel) async {
  final server = await Process.start('node', ['test/server/server.mjs']);
  server.stderr.listen(stderr.add);
  channel.sink.add(await server.stdout.transform(utf8.decoder).transform(const LineSplitter()).first);
  await channel.stream.drain<void>();
  server.kill();
}

import 'dart:async';
import 'dart:io';

import 'package:crypto/crypto.dart';

import 'release.dart';

/// A missing pin or an unavailable server leaves the source build as a fallback.
Future<Uri?> downloadLibrary({
  required Uri shared,
  required String asset,
  required bool enabled,
  String base = releaseBase,
  Map<String, String> checksums = releaseChecksums,
}) async {
  final expected = checksums[asset];
  if (!enabled || expected == null) return null;

  final folder = Directory.fromUri(shared.resolve('downloads/'));
  final cached = File.fromUri(folder.uri.resolve(expected));
  if (await cached.exists()) {
    await _verify(cached, asset, expected);
    return cached.uri;
  }

  await folder.create(recursive: true);
  // A rename on the same filesystem makes the file visible only after verification.
  final temp = await folder.createTemp();
  final file = File.fromUri(temp.uri.resolve(asset));
  const timeout = Duration(seconds: 60);
  final client = HttpClient()..connectionTimeout = timeout;
  try {
    final request = await client.getUrl(Uri.parse('$base/$asset')).timeout(timeout);
    final response = await request.close().timeout(timeout);
    if (response.statusCode != HttpStatus.ok) throw HttpException('HTTP ${response.statusCode}');
    await response.timeout(timeout).pipe(file.openWrite());
    await _verify(file, asset, expected);
    await file.rename(cached.path);
    return cached.uri;
  } on IOException catch (error) {
    stderr.writeln('wa_client could not download $asset ($error). Building from source.');
    return null;
  } on TimeoutException {
    stderr.writeln('wa_client timed out downloading $asset. Building from source.');
    return null;
  } finally {
    client.close(force: true);
    await temp.delete(recursive: true);
  }
}

Future<void> _verify(File file, String asset, String expected) async {
  final actual = await sha256.bind(file.openRead()).first;
  if (actual.toString() != expected) {
    throw StateError('wa_client SHA-256 mismatch for $asset at ${file.path}. Expected $expected, got $actual.');
  }
}

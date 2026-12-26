import 'dart:io';

import 'package:crypto/crypto.dart';

/// Writes hook/release.dart, so that apps download the libraries of a release.
///
///     dart tool/pin_release.dart <address of the release's files> <folder with the same files>
Future<void> main(List<String> args) async {
  if (args.length != 2 || Uri.tryParse(args[0])?.isScheme('https') != true || !Directory(args[1]).existsSync()) {
    stderr.writeln('usage: dart tool/pin_release.dart https://… <folder>');
    exit(64);
  }
  final base = args[0].replaceFirst(RegExp(r'/+$'), '');
  final files = [
    for (final entry in Directory(args[1]).listSync())
      if (entry is File && entry.uri.pathSegments.last.contains('wa_client_core')) entry,
  ]..sort((a, b) => a.path.compareTo(b.path));
  if (files.isEmpty) {
    stderr.writeln('no libraries in ${args[1]}');
    exit(66);
  }
  final out = StringBuffer()
    ..writeln('// Written by tool/pin_release.dart. Without checksums, everyone builds from source.')
    ..writeln("const releaseBase = '$base';")
    ..writeln('const releaseChecksums = <String, String>{');
  for (final file in files) {
    out.writeln("  '${file.uri.pathSegments.last}': '${await sha256.bind(file.openRead()).first}',");
  }
  out.writeln('};');
  await File.fromUri(Platform.script.resolve('../hook/release.dart')).writeAsString(out.toString());
  stdout.writeln('pinned ${files.length} libraries');
}

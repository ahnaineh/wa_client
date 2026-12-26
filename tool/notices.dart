import 'dart:convert';
import 'dart:io';

/// Writes NOTICES: the licences of everything that is compiled into the engine.
/// Flutter puts them on an app's licences page.
///
///     dart tool/notices.dart
Future<void> main() async {
  final root = Platform.script.resolve('../');
  final result = await Process.run('cargo', ['metadata', '--format-version', '1', '--locked'], workingDirectory: root.resolve('rust').toFilePath(), stdoutEncoding: utf8);
  if (result.exitCode != 0) {
    stderr.write(result.stderr);
    exit(1);
  }
  final metadata = jsonDecode(result.stdout as String) as Map;
  final resolve = metadata['resolve'] as Map;
  final packages = {for (final package in metadata['packages'] as List) package['id']: package as Map};
  final dependencies = {
    for (final node in resolve['nodes'] as List)
      node['id']: [
        for (final dependency in node['deps'] as List)
          // Without those that only build or test something.
          if ((dependency['dep_kinds'] as List).any((kind) => kind['kind'] == null)) dependency['pkg'],
      ],
  };
  final used = <Object?>{};
  final waiting = <Object?>[...dependencies[resolve['root']]!];
  while (waiting.isNotEmpty) {
    final id = waiting.removeLast();
    if (used.add(id)) waiting.addAll(dependencies[id]!);
  }

  // For packages that only name their licence.
  final mit = File.fromUri(root.resolve('LICENSE')).readAsStringSync().split('\n\n').skip(2).join('\n\n').trim();
  final apache = File(
    '${File(packages.values.firstWhere((package) => package['name'] == 'anyhow')['manifest_path'] as String).parent.path}/LICENSE-APACHE',
  ).readAsStringSync().trim();

  final names = <String, Set<String>>{};
  for (final id in used) {
    final package = packages[id]!;
    final name = package['name'] as String;
    final texts = _licences(package);
    // What has no source lies in this repository, under its LICENSE.
    if (texts.isEmpty && package['source'] == null) continue;
    if (texts.isEmpty) {
      final authors = (package['authors'] as List).join(', ');
      final licence = package['license'] as String;
      final holder = 'Copyright (c) ${authors.isEmpty ? 'the authors of $name' : authors}';
      if (licence.contains('MIT')) {
        texts.add('$holder\n\n$mit');
      } else if (licence.contains('Apache-2.0')) {
        texts.add('$holder\n\n$apache');
      } else {
        throw StateError('$name has no licence text ($licence)');
      }
    }
    for (final text in texts) {
      (names[text] ??= {}).add(name);
    }
  }
  final entries = [for (final MapEntry(:key, :value) in names.entries) '${(value.toList()..sort()).join('\n')}\n\n$key'];
  entries.sort();
  await File.fromUri(root.resolve('NOTICES')).writeAsString('${entries.join('\n${'-' * 80}\n')}\n');
  stdout.writeln('${used.length} packages, ${entries.length} licences');
}

final _file = RegExp(r'^(un)?licen[cs]e|^copying|^copyright|^notice', caseSensitive: false);

/// The licence files of a package. Where MIT is one of several to choose from, only that one.
Set<String> _licences(Map package) {
  final licence = package['license'] as String? ?? '';
  final fromGit = (package['source'] as String? ?? '').startsWith('git');
  var folder = File(package['manifest_path'] as String).parent;
  while (true) {
    var files = [
      for (final entry in folder.listSync())
        if (entry is File && _file.hasMatch(entry.uri.pathSegments.last)) entry,
    ]..sort((a, b) => a.path.compareTo(b.path));
    if (files.isNotEmpty) {
      final choice = RegExp(' OR |/').hasMatch(licence) && licence.contains('MIT') && !licence.contains(' AND ');
      final mit = files.where((file) => file.uri.pathSegments.last.toLowerCase().contains('mit')).toList();
      if (choice && mit.isNotEmpty) files = mit;
      return {for (final file in files) const LineSplitter().convert(utf8.decode(file.readAsBytesSync(), allowMalformed: true)).map((line) => line.trimRight()).join('\n').trim()};
    }
    // A repository with several packages keeps the file at its top.
    if (!fromGit || Directory('${folder.path}/.git').existsSync() || File('${folder.path}/.cargo-ok').existsSync() || folder.path == folder.parent.path) return {};
    folder = folder.parent;
  }
}

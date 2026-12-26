/// Writes lib/src/names.dart: short names for the generated classes, for `switch`.
import 'dart:io';

const _patterns = {'WaEvent': r'$Event', 'MessageContent': r'$Content', 'GroupChangeKind': r'Group$', 'ChatChange': r'Chat$', 'CallEvent': r'Call$'};

void main() {
  final out = StringBuffer('// Written by tool/names.dart.\n');
  final sources = [for (final f in ['events', 'message', 'calls']) File('lib/src/rust/api/$f.dart').readAsStringSync()].join();
  out.write("import 'rust/api/events.dart';\nimport 'rust/api/message.dart';\nimport 'rust/api/calls.dart';\n");
  _patterns.forEach((type, pattern) {
    final names = {for (final m in RegExp('${type}_(\\w+)').allMatches(sources)) m[1]!};
    out.writeln();
    for (final name in names) {
      out.writeln('typedef ${pattern.replaceFirst(r'$', name)} = ${type}_$name;');
    }
  });
  File('lib/src/names.dart').writeAsStringSync('$out');
}

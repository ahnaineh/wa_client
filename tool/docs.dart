/// Carries over the documentation that the bridge's generator leaves behind in Rust: that of
/// classes with methods, and of the fields of plain data.
library;

import 'dart:io';

typedef _Struct = ({String name, List<String> docs, Map<String, List<String>> fields});

void main() {
  for (final rust in Directory('rust/src/api').listSync().whereType<File>()) {
    final dart = File('lib/src/rust/api/${rust.uri.pathSegments.last.replaceFirst('.rs', '.dart')}');
    if (!dart.existsSync()) continue;
    var code = dart.readAsStringSync();
    for (final struct in _structs(rust.readAsLinesSync())) {
      code = _document(code, struct);
    }
    dart.writeAsStringSync(code);
  }
}

String _document(String code, _Struct struct) {
  final header = 'abstract class ${struct.name} implements RustOpaqueInterface {';
  if (struct.docs.isNotEmpty) code = code.replaceFirst(header, '${struct.docs.join('\n')}\n$header');

  final factory = RegExp('const factory ${struct.name}\\(\\{(.*?)\\}\\)', dotAll: true).firstMatch(code);
  if (factory == null) return code;
  var fields = factory[1]!;
  struct.fields.forEach((name, docs) {
    final field = RegExp('(required )?[\\w<>?]+(, [\\w<>?]+)* $name(?=\\s*(,|\$))').firstMatch(fields);
    if (field == null) throw StateError('${struct.name}.$name is not in the Dart code');
    fields = fields.replaceRange(field.start, field.start, '\n${docs.join('\n')}\n');
  });
  return code.replaceRange(factory.start, factory.end, 'const factory ${struct.name}({$fields})');
}

Iterable<_Struct> _structs(List<String> lines) sync* {
  var docs = <String>[];
  _Struct? struct;
  for (final line in lines.map((line) => line.trim())) {
    if (line.startsWith('///')) {
      docs.add(line);
    } else if (RegExp(r'^pub struct (\w+) \{$').firstMatch(line) case final match?) {
      struct = (name: match[1]!, docs: docs, fields: {});
      docs = [];
    } else if (RegExp(r'^pub (\w+): ').firstMatch(line) case final match? when struct != null) {
      if (docs.isNotEmpty) struct.fields[_camel(match[1]!)] = docs;
      docs = [];
    } else if (line == '}' && struct != null) {
      yield struct;
      struct = null;
    } else if (!line.startsWith('#[') && !line.startsWith('"#')) {
      docs = [];
    }
  }
}

String _camel(String name) => name.replaceAllMapped(RegExp('_([a-z0-9])'), (match) => match[1]!.toUpperCase());

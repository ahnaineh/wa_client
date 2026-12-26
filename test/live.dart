/// Tries the package with a real account: `dart run test/live.dart [--answer | --call]`
///
/// Scan the code it shows. It only writes to your own "Message yourself" chat, deletes what it
/// wrote, prints no names or messages, and unlinks itself at the end. With `--answer` it also
/// waits for someone to call you, and plays back what they say. `--call` does only that.
library;

import 'dart:async';
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

import 'package:qr/qr.dart';
import 'package:wa_client/wa_client.dart';

import 'call_support.dart';

Future<void> main(List<String> args) async {
  final folder = await Directory.systemTemp.createTemp('wa_live');
  final passed = await Live('${folder.path}/login.db').run(answer: args.contains('--answer'), callOnly: args.contains('--call'));
  await folder.delete(recursive: true);
  exit(passed ? 0 : 1);
}

class Live {
  Live(this.storage, {this.server, this.onCode});

  final String storage;
  final TestServer? server;
  final void Function(String code)? onCode;

  late WaClient client;
  var seen = <WaEvent>[];
  final failures = <String>[];

  Future<bool> run({bool answer = false, bool callOnly = false}) async {
    try {
      await _connect();
      await _step('links', () async => 'as a new device', seconds: 1);
      if (!callOnly) await _checks();
      if (answer || callOnly) await _step('hears and is heard in a call', _answer, seconds: 200);
    } finally {
      await _step('unlinks', () async {
        await client.logout();
        return 'the phone no longer lists it';
      });
      await client.close();
    }
    print(failures.isEmpty ? '\nEverything works.' : '\nFailed: ${failures.join(', ')}');
    return failures.isEmpty;
  }

  Future<void> _connect() async {
    seen = [];
    client = await WhatsApp.open(storage: storage, deviceName: 'wa_client test', deviceKind: DeviceKind.desktop, testServer: server);
    client.events().listen((event) {
      seen.add(event);
      if (event is QrCodeEvent) onCode == null ? _show(event.code) : onCode!(event.code);
      if (event is PairingFailedEvent || event is LoggedOutEvent) print(event);
    });
    await client.connect();
    await _event<ConnectedEvent>(seconds: 180);
  }

  Future<void> _checks() async {
    await _step('gets the history', () async {
      await _event<HistoryEvent>(seconds: 60);
      await Future<void>.delayed(const Duration(seconds: 5));
      final history = seen.whereType<HistoryEvent>().map((e) => e.history);
      return '${history.expand((h) => h.chats).length} chats, ${history.expand((h) => h.messages).length} messages so far';
    }, seconds: 70);
    await _step('stays linked after a restart', () async {
      await client.close();
      final time = Stopwatch()..start();
      await _connect();
      if (seen.any((e) => e is QrCodeEvent)) throw StateError('asked for a new code');
      return 'back in ${time.elapsedMilliseconds} ms';
    });

    final me = client.me!.id;
    final messages = client.messages;
    final written = <Message>[];
    Future<Message> send(Outgoing content) async {
      final sent = await messages.send(to: me, content: content);
      written.add(sent);
      final accepted = await _event<MessageAcceptedEvent>(test: (e) => e.id == sent.key.id);
      if (accepted.error != null) throw StateError('refused: ${accepted.error}');
      return sent;
    }

    Message? text;
    await _step('sends a text', () async {
      text = await send(const Outgoing.text(text: 'wa_client test'));
      return 'accepted';
    });
    await _step('edits, reacts and replies', () async {
      await messages.edit(key: text!.key, text: 'wa_client test, edited');
      await messages.react(key: text!.key, emoji: '👍');
      written.add(await messages.send(to: me, content: const Outgoing.text(text: 'a reply'), options: SendOptions(replyTo: text)));
      return 'accepted';
    });
    await _step('sends a photo and downloads it again', () async {
      final photo = _photo();
      final sent = await send(Outgoing.image(source: MediaSource.bytes(bytes: photo), caption: 'wa_client test'));
      final media = (sent.content as ImageContent).media;
      final back = await messages.download(media: media);
      if (!_same(back, photo)) throw StateError('it came back different');
      return '${media.width}×${media.height}, ${back.length} bytes';
    });
    await _step('sends a voice message', () async {
      final sent = await send(Outgoing.voice(samples: tone(440, seconds: 2)));
      return '${(sent.content as AudioContent).media.seconds} s';
    });
    await _step('sends a poll and votes', () async {
      final poll = await messages.sendPoll(to: me, question: 'wa_client test?', options: ['yes', 'no'], selectable: 1);
      written.add(poll);
      await messages.vote(poll: poll, options: ['yes']);
      return 'accepted';
    });
    await _step('makes a link preview', () async => (await messages.preview(url: 'https://dart.dev')).title ?? 'without a title');

    await _step('lists groups and channels', () async => '${(await client.groups.list()).length} groups, ${(await client.channels.list()).length} channels');
    await _step('opens a group', () async {
      final groups = await client.groups.list();
      if (groups.isEmpty) return 'there is none';
      return '${(await client.groups.info(id: groups.first.id)).memberCount} members';
    });
    await _step('looks up people', () async {
      final number = (await client.contacts.check(numbers: [me.split('@').first])).single;
      final info = await client.contacts.info(ids: [me]);
      final picture = await client.contacts.picture(id: me, full: false);
      if (info.isEmpty) throw StateError('no information about yourself');
      return 'private id ${number.lid == null ? 'unknown' : 'known'}, ${picture == null ? 'no picture' : 'a picture'}';
    });
    await _step('reads privacy settings and blocked people', () async => '${(await client.profile.privacy()).length} settings, ${(await client.contacts.blocked()).length} blocked');
    await _step('makes a call link', () async {
      final link = await client.calls.createLink();
      return (await client.calls.previewLink(link: link)).video ? throw StateError('it is for video') : 'and reads it back';
    });

    await _step('deletes what it wrote', () async {
      for (final message in written) {
        await messages.delete(key: message.key);
        await messages.deleteForMe(key: message.key, sentAt: message.timestamp, deleteMedia: true);
      }
      return '${written.length} messages';
    }, seconds: 60);
  }

  Future<String> _answer() async {
    // What the decoder complains about, counted. These lines name nobody.
    final complaints = <String, int>{};
    final logging = logs(level: LogLevel.debug).where((line) => line.source.contains('mlow') || line.text.startsWith('mlow')).listen((line) {
      final kind = line.text.replaceAll(RegExp(r'#?\d+'), 'N');
      complaints[kind] = (complaints[kind] ?? 0) + 1;
    });
    try {
      print('    Call this account from another phone within two minutes.');
      final ring = await _event<CallChangedEvent>(test: (e) => e.call.state == CallState.ringing, seconds: 120);
      final side = Side(await client.calls.answer(callId: ring.call.callId));
      await side.next<CallConnected>();
      print('    Connected. First you hear a tone for three seconds.');
      await side.call.playAudio(samples: tone(440, seconds: 3));
      print('    Now SPEAK, for eight seconds.');
      side.sound.clear();
      await Future<void>.delayed(const Duration(seconds: 8));
      final heard = Int16List.fromList(side.sound);
      print('    Now you hear yourself.');
      await side.call.playAudio(samples: heard);
      final trouble = [for (final event in side.seen.whereType<CallTrouble>()) event.message];
      if (side.call.isConnected) await side.call.hangUp();

      final levels = [for (var i = 0; i < heard.length; i += 16000) heard.skip(i).take(16000).fold(0, (most, sample) => max(most, sample.abs()))];
      final details = 'loudest in each second $levels of 32767, trouble $trouble, decoder $complaints';
      if (heard.length < 16000 * 6) throw StateError('only ${heard.length / 16000} of 8 s arrived; $details');
      if (levels.reduce(max) < 1000) throw StateError('nothing but silence; $details');
      return details;
    } finally {
      await logging.cancel();
    }
  }

  Future<void> _step(String name, Future<String> Function() check, {int seconds = 40}) async {
    try {
      print('  ok    $name: ${await check().timeout(Duration(seconds: seconds))}');
    } catch (error) {
      failures.add(name);
      print('  FAIL  $name: $error');
    }
  }

  Future<T> _event<T extends WaEvent>({bool Function(T event)? test, int seconds = 30}) async {
    late T found;
    await until(() {
      for (final event in seen.whereType<T>()) {
        if (test == null || test(event)) {
          found = event;
          return true;
        }
      }
      return false;
    }, () => 'no $T; saw ${{for (final event in seen) event.runtimeType}}', seconds: seconds);
    return found;
  }
}

/// A small PNG with a gradient.
Uint8List _photo() {
  const side = 64;
  final rows = BytesBuilder();
  for (var y = 0; y < side; y++) {
    rows.addByte(0);
    for (var x = 0; x < side; x++) {
      rows.add([x * 4, y * 4, 128]);
    }
  }
  final out = BytesBuilder()..add([0x89, 0x50, 0x4e, 0x47, 0x0d, 0x0a, 0x1a, 0x0a]);
  void chunk(String type, List<int> data) {
    final body = [...type.codeUnits, ...data];
    out
      ..add((ByteData(4)..setUint32(0, data.length)).buffer.asUint8List())
      ..add(body)
      ..add((ByteData(4)..setUint32(0, _crc(body))).buffer.asUint8List());
  }

  chunk('IHDR', [0, 0, 0, side, 0, 0, 0, side, 8, 2, 0, 0, 0]);
  chunk('IDAT', zlib.encode(rows.takeBytes()));
  chunk('IEND', []);
  return out.takeBytes();
}

int _crc(List<int> data) {
  var crc = 0xffffffff;
  for (final byte in data) {
    crc ^= byte;
    for (var i = 0; i < 8; i++) {
      crc = crc.isOdd ? (crc >> 1) ^ 0xedb88320 : crc >> 1;
    }
  }
  return crc ^ 0xffffffff;
}

bool _same(List<int> a, List<int> b) => a.length == b.length && Iterable<int>.generate(a.length).every((i) => a[i] == b[i]);

/// Two rows of squares per line, dark on light whatever the terminal's colors.
void _show(String text) {
  final code = QrImage(QrCode.fromData(data: text, errorCorrectLevel: QrErrorCorrectLevel.L));
  final count = code.moduleCount;
  bool dark(int row, int column) => row >= 0 && column >= 0 && row < count && column < count && code.isDark(row, column);
  final out = StringBuffer('\nScan this with WhatsApp > Linked devices > Link a device:\n');
  for (var row = -2; row < count + 2; row += 2) {
    out.write('\x1b[30;107m');
    for (var column = -2; column < count + 2; column++) {
      out.write(switch ((dark(row, column), dark(row + 1, column))) { (true, true) => '█', (true, false) => '▀', (false, true) => '▄', _ => ' ' });
    }
    out.writeln('\x1b[0m');
  }
  print(out);
}

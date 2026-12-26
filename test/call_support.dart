import 'dart:async';
import 'dart:math';
import 'dart:typed_data';

import 'package:wa_client/wa_client.dart';

/// A second of a tone, in the format of calls.
Int16List tone(int hertz, {double seconds = 1}) =>
    Int16List.fromList([for (var i = 0; i < 16000 * seconds; i++) (8000 * sin(2 * pi * hertz * i / 16000)).round()]);

/// Which part of the sound's energy is at this pitch, from 0 to 1.
double share(List<int> samples, int hertz) {
  var (re, im, all) = (0.0, 0.0, 0.0);
  for (final (i, sample) in samples.indexed) {
    re += sample * cos(2 * pi * hertz * i / 16000);
    im += sample * sin(2 * pi * hertz * i / 16000);
    all += sample * sample;
  }
  return all == 0 ? 0 : 2 * (re * re + im * im) / (all * samples.length);
}

/// One side of a call, with everything that happened on it.
class Side {
  Side(this.call) {
    call.events().listen(seen.add, onDone: () => done = true);
    call.audio().listen(sound.addAll);
    call.video().listen(pictures.add);
  }

  final Call call;
  /// What nobody asked for yet.
  final seen = <CallEvent>[];
  final sound = <int>[];
  final pictures = <CallPicture>[];
  bool done = false;

  Future<T> next<T extends CallEvent>([bool Function(T event)? test]) async {
    await until(() => seen.any((e) => e is T && (test == null || test(e))), () => 'no $T; saw $seen');
    final index = seen.indexWhere((e) => e is T && (test == null || test(e)));
    return seen.removeAt(index) as T;
  }

  /// Waits until a quarter of a second of this tone was heard.
  Future<void> hears(int hertz) => until(() {
    for (var end = sound.length; end >= 4000; end -= 1600) {
      if (share(sound.sublist(end - 4000, end), hertz) > 0.8) return true;
    }
    return false;
  }, () => 'no $hertz Hz in ${sound.length} samples, best ${sound.length < 4000 ? 0 : share(sound.sublist(sound.length - 4000), hertz)}; saw $seen');
}

Future<void> until(bool Function() test, String Function() problem, {int seconds = 20}) async {
  final deadline = DateTime.now().add(Duration(seconds: seconds));
  while (!test()) {
    if (DateTime.now().isAfter(deadline)) throw TimeoutException(problem());
    await Future<void>.delayed(const Duration(milliseconds: 20));
  }
}

/// A picture that looks like H.264 to everyone who only carries it.
Uint8List picture(int number, {bool key = false, int size = 3000}) => Uint8List.fromList([
  if (key) ...[0, 0, 0, 1, 0x67, 0x42, 0xe0, 0x1f, 0x8c, 0x8d, 0x40, 0x50, 0x1e, 0xd0, 0x0f, 0x08, 0x84, 0x6a],
  if (key) ...[0, 0, 0, 1, 0x68, 0xce, 0x3c, 0x80],
  ...[0, 0, 0, 1, key ? 0x65 : 0x41, 0x9a, number],
  for (var i = 0; i < size; i++) 1 + (i * 7 + number) % 250,
]);

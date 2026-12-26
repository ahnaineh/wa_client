// Links many clients at once, again and again: dart run test/stress.dart [rounds] [at once]
import 'dart:io';
import 'support.dart';

Future<void> main(List<String> args) async {
  final rounds = int.parse(args.elementAtOrNull(0) ?? '50');
  final width = int.parse(args.elementAtOrNull(1) ?? '1');
  final world = await World.start();
  final slow = Stopwatch();
  var worst = Duration.zero;
  for (var i = 0; i < rounds; i++) {
    stderr.writeln('ROUND $i');
    slow..reset()..start();
    final clients = await Future.wait([for (var k = 0; k < width; k++) world.client(phone: '${15560000000 + i * 100 + k}')])
        .timeout(const Duration(seconds: 15), onTimeout: () { stderr.writeln('STUCK in round $i'); exit(1); });
    if (slow.elapsed > worst) worst = slow.elapsed;
    await Future.wait([for (final c in clients) c.client.close()]);
  }
  print('all ${rounds * width} connected, slowest round ${worst.inMilliseconds} ms');
  await world.stop();
  exit(0);
}

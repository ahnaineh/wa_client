import 'dart:io';

import 'package:wa_client/wa_client.dart';

/// Links on the first run, then answers "ping" with "pong".
///
///     dart run bin/echo.dart login.db [phone number]
Future<void> main(List<String> args) async {
  final client = await WhatsApp.open(storage: args.first, deviceName: 'Dart example');

  client.events().listen((event) async {
    switch (event) {
      case QrCodeEvent(:final code):
        stdout.writeln('Scan this as a QR code:\n$code');
      case PairingCodeEvent(:final code):
        stdout.writeln('Type this on the phone: $code');
      case ConnectedEvent():
        stdout.writeln('Connected as ${client.me?.name}');
      case MessageEvent(:final message):
        if (message case Message(key: MessageKey(fromMe: false), content: TextContent(text: 'ping'))) {
          await client.messages.send(
            to: message.key.chat,
            content: const Outgoing.text(text: 'pong'),
            options: SendOptions(replyTo: message),
          );
        }
        stdout.writeln('${message.pushName}: ${message.content}');
      default:
        stdout.writeln(event);
    }
  });

  await client.connect();
  if (args.length > 1 && client.me == null) {
    await client.requestPairingCode(phoneNumber: args[1]);
  }
}

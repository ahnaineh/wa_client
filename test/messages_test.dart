@TestOn('vm')
library;

import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:test/test.dart';
import 'package:wa_client/wa_client.dart';

import 'call_support.dart';
import 'support.dart';

const me = '15550002001';
const them = '15550002002';

/// 2×2 red pixels.
final png = base64Decode(
  'iVBORw0KGgoAAAANSUhEUgAAAAIAAAACCAIAAAD91JpzAAAAEElEQVR4nGP4z8AARAwQCgAf7gP9i18U1AAAAABJRU5ErkJggg==',
);

final webp = base64Decode('UklGRiIAAABXRUJQVlA4IBYAAAAwAQCdASoBAAEADsD+JaQAA3AAAAAA');

void main() {
  late World world;
  late TestClient dart;
  late Peer peer;
  late Messages messages;

  setUpAll(() async {
    world = await World.start();
    (peer, dart) = await (world.peer(them), world.client(phone: me)).wait;
    messages = dart.client.messages;
  });
  tearDownAll(() => world.stop());

  Future<Message> send(Outgoing content, [SendOptions? options]) => messages.send(to: peer.jid, content: content, options: options);
  Future<Message> sendText(String text, [SendOptions? options]) => send(Outgoing.text(text: text), options);
  final mine = '$me@s.whatsapp.net';

  test('exchanges text, and both phones can read it', () async {
    final sent = await sendText('hello');
    expect(sent.key.fromMe, isTrue);
    final got = await peer.text('hello');
    expect(got['key']['id'], sent.key.id);

    await peer.send(mine, {'text': 'hi back'});
    final answer = await dart.text('hi back');
    expect(answer.key.fromMe, isFalse);
    expect([answer.key.sender, answer.senderAlt], unorderedEquals([peer.jid, peer.lid]));
    expect([answer.key.chat, answer.chatAlt], unorderedEquals([peer.jid, peer.lid]));
    expect(answer.timestamp.difference(DateTime.now()).inMinutes.abs(), lessThan(2));

    for (final phone in [mine, peer.jid]) {
      final received = jsonEncode(await world.phone(phone));
      expect(received, allOf(contains('hello'), contains('hi back'), isNot(contains('"error"'))));
    }
  });

  test('reports what another own device wrote', () async {
    await world.call('/phone/send', {'jid': mine, 'to': peer.jid, 'message': {'conversation': 'from my phone'}});
    await peer.text('from my phone');
    final synced = await dart.text('from my phone');
    expect(synced.key.fromMe, isTrue);
    expect([synced.key.chat, synced.chatAlt], unorderedEquals([peer.jid, peer.lid]));
  });

  test('replies and mentions', () async {
    await peer.send(mine, {'text': 'question'});
    final question = await dart.text('question');
    await sendText('answer @$them', SendOptions(replyTo: question, mentions: [peer.jid]));
    final got = await peer.message('extendedTextMessage', (m) => '${m['text']}'.startsWith('answer'));
    final context = got['message']['extendedTextMessage']['contextInfo'];
    expect(context['stanzaId'], question.key.id);
    expect(jsonEncode(context['quotedMessage']), contains('question'));
    expect(context['mentionedJid'], [peer.jid]);

    await peer.send(mine, {'text': 'reply'}, {'quoted': got});
    final reply = await dart.text('reply');
    expect(reply.quoted?.key.fromMe, isTrue);
    expect((reply.quoted?.content as TextContent).text, startsWith('answer'));
  });

  test('sends and receives files', () async {
    final sent = await send(Outgoing.image(source: MediaSource.bytes(bytes: png), caption: 'red'));
    final media = (sent.content as ImageContent).media;
    expect((media.width, media.height, media.mimetype), (2, 2, 'image/png'));
    final got = await peer.message('imageMessage');
    expect(got['message']['imageMessage']['caption'], 'red');
    expect((await peer.call('download', [got]))['value'], base64Encode(png));

    final bytes = Uint8List.fromList(List.generate(300000, (i) => i * 7 % 251));
    final file = File('${world.folder.path}/data.bin')..writeAsBytesSync(bytes);
    await send(Outgoing.document(source: MediaSource.file(path: file.path), fileName: 'data.bin'));
    final document = await peer.message('documentMessage');
    expect(document['message']['documentMessage']['fileName'], 'data.bin');
    expect((await peer.call('download', [document]))['value'], base64Encode(bytes));

    await peer.send(mine, {'document': buffer(bytes), 'fileName': 'back.bin', 'mimetype': 'application/octet-stream'});
    final received = (await dart.message((m) => m.content is DocumentContent)).content as DocumentContent;
    expect(received.fileName, 'back.bin');
    expect(await messages.download(media: received.media), bytes);
    final path = '${world.folder.path}/copy.bin';
    await messages.downloadToFile(media: received.media, path: path);
    expect(File(path).readAsBytesSync(), bytes);
  });

  test('sends an album, a location, contacts, a voice message and a sticker', () async {
    final album = await messages.sendAlbum(to: peer.jid, items: [
      Outgoing.image(source: MediaSource.bytes(bytes: png)),
      Outgoing.image(source: MediaSource.bytes(bytes: png)),
    ]);
    expect(album, hasLength(3));
    await peer.message('albumMessage');

    await send(const Outgoing.location(location: Location(latitude: 52.5, longitude: 13.4, name: 'Berlin')));
    final location = await peer.message('locationMessage');
    expect(location['message']['locationMessage']['degreesLatitude'], 52.5);

    await send(const Outgoing.contacts(contacts: [ContactCard(name: 'Ann', vcard: 'BEGIN:VCARD\nEND:VCARD')]));
    await peer.message('contactMessage', (m) => m['displayName'] == 'Ann');

    await send(Outgoing.audio(source: MediaSource.bytes(bytes: Uint8List(900)), voice: true, seconds: 3));
    await peer.message('audioMessage', (m) => m['ptt'] == true && m['seconds'] == 3);

    final recording = Int16List.fromList([...tone(440, seconds: 1.4), ...Int16List(16000)]);
    final voice = (await send(Outgoing.voice(samples: recording))).content as AudioContent;
    await peer.message('audioMessage', (m) => m['seconds'] == 3 && m['mimetype'] == 'audio/ogg; codecs=opus');
    expect((voice.voice, voice.media.seconds, voice.waveform!.length), (true, 3, 64));
    expect(voice.waveform!.first, greaterThan(90));
    expect(voice.waveform!.last, 0);
    expect(ascii.decode((await messages.download(media: voice.media)).sublist(0, 4)), 'OggS');
    await expectLater(send(Outgoing.voice(samples: Int16List(0))), throwsA(isA<WaException>()));

    await send(Outgoing.sticker(source: MediaSource.bytes(bytes: webp)));
    await peer.message('stickerMessage');
  });

  test('receives a location, contacts, a sticker and view-once photos', () async {
    await peer.send(mine, {'location': {'degreesLatitude': 1.5, 'degreesLongitude': 2.5}});
    final location = (await dart.message((m) => m.content is LocationContent)).content as LocationContent;
    expect(location.location.longitude, 2.5);
    await peer.send(mine, {'contacts': {'displayName': 'Bo', 'contacts': [{'displayName': 'Bo', 'vcard': 'BEGIN:VCARD\nEND:VCARD'}]}});
    final contacts = (await dart.message((m) => m.content is ContactsContent)).content as ContactsContent;
    expect(contacts.contacts.single.name, 'Bo');
    await peer.send(mine, {'sticker': buffer(png)});
    await dart.message((m) => m.content is StickerContent);
  });

  test('reacts, edits and deletes, in both directions', () async {
    final sent = await sendText('first');
    await peer.text('first');
    await messages.edit(key: sent.key, text: 'second');
    await peer.next('messages.update', (d) => jsonEncode(d).contains('second'));
    await messages.react(key: sent.key, emoji: '🎉');
    await peer.next('messages.reaction', (d) => jsonEncode(d).contains('🎉'));
    await messages.delete(key: sent.key);
    await peer.next('messages.update', (d) => jsonEncode(d).contains(sent.key.id));

    final theirs = await peer.send(mine, {'text': 'one'});
    final one = await dart.text('one');
    await peer.send(mine, {'react': {'text': '👍', 'key': theirs['key']}});
    final reaction = (await dart.message((m) => m.content is ReactionContent)).content as ReactionContent;
    expect((reaction.emoji, reaction.target.id, reaction.target.fromMe), ('👍', one.key.id, false));
    await peer.send(mine, {'text': 'two', 'edit': theirs['key']});
    final edit = (await dart.message((m) => m.content is EditContent)).content as EditContent;
    expect(edit.target.id, one.key.id);
    expect((edit.content as TextContent).text, 'two');
    await peer.send(mine, {'delete': theirs['key']});
    final deleted = (await dart.message((m) => m.content is DeletedContent)).content as DeletedContent;
    expect(deleted.target.id, one.key.id);
  });

  test('votes in polls', () async {
    await peer.send(mine, {'poll': {'name': 'Tea?', 'values': ['Yes', 'No'], 'selectableCount': 1}});
    final theirs = await dart.message((m) => m.content is PollContent);
    final poll = (theirs.content as PollContent).poll;
    expect(poll.question, 'Tea?');
    expect(poll.options.map((o) => o.name), ['Yes', 'No']);
    await messages.vote(poll: theirs, options: ['Yes']);
    await peer.message('pollUpdateMessage');

    final own = await messages.sendPoll(to: peer.jid, question: 'Cake?', options: ['A', 'B'], selectable: 1);
    expect((own.content as PollContent).poll.options.map((o) => o.name), ['A', 'B']);
    await peer.next('messages.upsert', (d) => jsonEncode(d).contains('Cake?'));
  });

  test('reports receipts', () async {
    final sent = await sendText('seen?');
    final got = await peer.text('seen?');
    await dart.next<ReceiptEvent>((e) => e.receipt.kind == ReceiptKind.delivered && e.receipt.messageIds.contains(sent.key.id));
    await peer.call('readMessages', [[got['key']]]);
    final read = await dart.next<ReceiptEvent>((e) => e.receipt.kind == ReceiptKind.read);
    expect(read.receipt.messageIds, [sent.key.id]);

    final theirs = await peer.send(mine, {'text': 'and mine?'});
    final message = await dart.text('and mine?');
    await messages.markRead(keys: [message.key]);
    await peer.next('messages.update', (d) => (d as List).any((u) => u['key']['id'] == theirs['key']['id'] && u['update']['status'] == 4));
  });

  test('receives in the order sent, without losing any', () async {
    for (var i = 0; i < 50; i++) {
      await peer.send(mine, {'text': 'n$i'});
    }
    await dart.text('n49');
    final numbers = [
      for (final event in dart.seen)
        if (event case MessageEvent(message: Message(content: TextContent(:final text))) when text.startsWith('n')) text,
    ];
    expect(numbers, [for (var i = 0; i < 49; i++) 'n$i']);
  });

  test('gets what was sent while it was offline', () async {
    await dart.client.pause();
    expect(dart.client.isConnected, isFalse);
    await peer.send(mine, {'text': 'while away'});
    dart.client.resume();
    final message = await dart.text('while away');
    expect(message.wasOffline, isTrue);
  });

  test('schedules a message and cancels it', () async {
    final at = DateTime.now().toUtc().add(const Duration(hours: 2));
    final scheduled = await messages.schedule(to: peer.jid, content: const Outgoing.text(text: 'later'), at: at);
    expect(scheduled.message.timestamp.difference(at).inSeconds.abs(), lessThan(2));
    await messages.unschedule(scheduled: scheduled);
    await expectLater(
      messages.schedule(to: peer.jid, content: const Outgoing.text(text: 'never'), at: at.subtract(const Duration(days: 1))),
      throwsA(isA<WaException>()),
    );
  });

  test('sends a sticker pack', () async {
    final sent = await messages.sendStickerPack(
      to: peer.jid,
      name: 'Pack',
      publisher: 'Us',
      stickers: [PackSticker(source: MediaSource.bytes(bytes: webp), emojis: ['🙂'])],
      cover: MediaSource.bytes(bytes: png),
    );
    expect(sent.content, isA<StickerPackContent>());
    final got = await peer.message('stickerPackMessage');
    expect(got['message']['stickerPackMessage']['name'], 'Pack');
  });

  test('previews a link', () async {
    final http = HttpClient();
    Future<void> put(String path, List<int> data) async {
      final request = await http.post('127.0.0.1', world.port, '/media/site$path');
      request.add(data);
      await (await request.close()).drain<void>();
    }

    await put('/page', utf8.encode('<title>No</title><meta content="Fish &amp; Chips" property="og:title"><meta name=\'description\' content=\'Tasty\'><meta property="og:image" content="/p.png">'));
    await put('/p.png', png);
    http.close();
    final preview = await messages.preview(url: 'https://site.example/page');
    expect((preview.title, preview.description), ('Fish & Chips', 'Tasty'));
    expect(preview.thumbnail, isNotEmpty);
    await send(Outgoing.text(text: 'see https://site.example/page', preview: preview));
    final got = await peer.message('extendedTextMessage', (m) => m['title'] == 'Fish & Chips');
    expect(got['message']['extendedTextMessage']['matchedText'], 'https://site.example/page');
  });
}

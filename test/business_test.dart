@TestOn('vm')
library;

import 'dart:convert';

import 'package:test/test.dart';
import 'package:wa_client/wa_client.dart';

import 'support.dart';

final png = base64Decode(
  'iVBORw0KGgoAAAANSUhEUgAAAAIAAAACCAIAAAD91JpzAAAAEElEQVR4nGP4z8AARAwQCgAf7gP9i18U1AAAAABJRU5ErkJggg==',
);

void main() {
  late World world;
  late Business business;
  late Peer peer;

  setUpAll(() async {
    world = await World.start();
    final (other, dart) = await (world.peer('15550007002'), world.client(phone: '15550007001')).wait;
    (peer, business) = (other, dart.client.business);
  });
  tearDownAll(() => world.stop());

  test('keeps a business profile', () async {
    expect(await business.profile(id: peer.jid), isNull);
    const hours = [OpeningHours(weekday: 1, kind: OpeningKind.between, opens: 540, closes: 1020), OpeningHours(weekday: 7, kind: OpeningKind.always)];
    await business.updateProfile(
      change: const BusinessProfileChange(description: 'Mugs', websites: ['https://a.example', 'https://b.example'], hours: hours, timezone: 'Europe/Berlin'),
    );
    final own = (await business.profile(id: '15550007001'))!;
    expect((own.description, own.timezone), ('Mugs', 'Europe/Berlin'));
    expect(own.websites, ['https://a.example', 'https://b.example']);
    expect(own.hours, hours);
  });

  test('sells and buys', () async {
    final mug = await business.addProduct(
      product: ProductEdit(name: 'Mug', price: const Money(amount: 9.5, currency: 'EUR'), images: [MediaSource.bytes(bytes: png)]),
    );
    expect((mug.name, mug.price, mug.hidden), ('Mug', const Money(amount: 9.5, currency: 'EUR'), false));
    expect(mug.imageUrls.single, startsWith('https://mmg.whatsapp.net/'));
    final cup = await business.replaceProduct(
      id: mug.id,
      product: ProductEdit(name: 'Cup', price: mug.price, imageUrls: mug.imageUrls, hidden: true),
    );
    expect((cup.id, cup.name, cup.price, cup.hidden), (mug.id, 'Cup', mug.price, true));
    expect(cup.imageUrls, mug.imageUrls);
    // Others do not see a hidden product.
    const own = '15550007001@s.whatsapp.net';
    expect((await peer.call('getCatalog', [{'jid': own}]))['products'], isEmpty);
    expect((await business.catalog(id: own, count: 5)).products.single.name, 'Cup');
    expect(await business.deleteProducts(ids: [mug.id]), 1);

    for (final name in ['One', 'Two']) {
      await peer.call('productCreate', [{'name': name, 'description': name, 'price': 1000, 'currency': 'USD', 'images': [{'url': 'https://x.whatsapp.net/$name.jpg'}]}]);
    }
    final page = await business.catalog(id: peer.jid, count: 1);
    expect(page.products.single.name, 'One');
    final rest = await business.catalog(id: peer.jid, count: 1, after: page.next);
    expect((rest.products.single.name, rest.next), ('Two', null));
    expect(rest.products.single.price, const Money(amount: 1, currency: 'USD'));
    final all = (await business.collections(id: peer.jid, count: 10)).collections.single;
    expect((all.name, all.products.length), ('All', 2));

    final order = await business.order(seller: peer.jid, orderId: '1', token: 't');
    expect((order.items.single.quantity, order.total), (2, const Money(amount: 19, currency: 'EUR')));
  });
}

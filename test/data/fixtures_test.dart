import 'package:flutter_test/flutter_test.dart';
import 'package:postmark/l10n/app_localizations_en.dart';
import 'package:postmark/data/fixtures.dart';
import 'package:postmark/data/repositories.dart';

import 'repository_contract.dart';

void main() {
  runRepositoryContract(() {
    final data = MemoryData.empty();
    return (stamps: data.stamps, collections: data.collections);
  });

  test('sample data matches the My Collections mockup', () async {
    final data = MemoryData.sample();
    final albums = await data.collections.watchAll().first;
    expect({for (final a in albums) a.collection.name: a.stampCount}, {
      'My Travels': 14,
      'Family Moments': 9,
      'Nature Journal': 11,
      'Little Memories': 7,
      'Special Days': 6,
      'Everyday Stories': 5,
    });
    expect(albums.map((a) => a.tag(AppLocalizationsEn())),
        ['AMALFI · 26', 'HOME · 19', 'ALPINE · 08', 'MAY · 14', 'FEST · 26', 'DAILY · 03']);
    expect((await data.stamps.watchIn(null).first).length, 3);
    expect(await data.stamps.watchCount().first, 55);
    expect((await data.collections.watchAll(sort: CollectionSort.newest).first).first.collection.name, 'Everyday Stories');
  });

  test('My Travels starts with the six stamps of the Collection Details mockup', () async {
    final data = MemoryData.sample();
    final travels = (await data.collections.watchAll().first).first.collection;
    final stamps = (await data.stamps.watchIn(travels.id).first).take(6).toList();
    expect(stamps.map((s) => s.name),
        ['Amalfi Steps', 'Morning Espresso', 'Alpine Mirror', 'Terrace Sunset', 'Pastel Alley', 'Meadow Walk']);
    expect(stamps.map((s) => s.number), [24, 21, 18, 15, 12, 9]);
  });
}

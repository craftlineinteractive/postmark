import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:postmark/l10n/app_localizations_en.dart';
import 'package:postmark/data/models.dart';
import 'package:postmark/data/repositories.dart';
import 'package:postmark/stamp/stamp_design.dart';

typedef Repos = ({StampRepository stamps, CollectionRepository collections});

/// What every implementation must do. [open] returns empty repositories.
void runRepositoryContract(FutureOr<Repos> Function() open) {
  late StampRepository stamps;
  late CollectionRepository collections;

  setUp(() async => (stamps: stamps, collections: collections) = await open());

  Future<Stamp> stamp({String name = 'Steps', DateTime? date, String location = '', String? into}) => stamps.create(
        name: name,
        date: date ?? DateTime(2026, 10, 14),
        location: location,
        collectionId: into,
        design: const StampDesign(caption: 'AMALFI COAST'),
      );
  Future<List<String>> names(String? id, [StampSort sort = StampSort.newest]) async =>
      [for (final s in await stamps.watchIn(id, sort: sort).first) s.name];
  Future<List<String>> albums([CollectionSort sort = CollectionSort.recent, String query = '']) async =>
      [for (final c in await collections.watchAll(sort: sort, query: query).first) c.collection.name];

  test('numbers rise and are never reused', () async {
    final a = await stamp(), b = await stamp();
    await stamps.delete(b.id);
    expect(b.number, a.number + 1);
    expect(await stamps.watchNextNumber().first, b.number + 1);
    expect((await stamp()).number, a.number + 2);
  });

  test('a created stamp is stored as given', () async {
    final album = await collections.create(name: 'Travels', description: 'Italy', tint: 3);
    final s = await stamp(location: ' Amalfi ', into: album.id);
    final read = (await stamps.watch(s.id).first)!;
    expect((read.name, read.location, read.date, read.collectionId), ('Steps', 'Amalfi', DateTime(2026, 10, 14), album.id));
    expect(read.design, const StampDesign(caption: 'AMALFI COAST'));
    final c = (await collections.watch(album.id).first)!;
    expect((c.collection.description, c.collection.tint, c.stampCount), ('Italy', 3, 1));
    expect(await stamps.watch('nothing').first, isNull);
    expect(await collections.watch('nothing').first, isNull);
  });

  test('deleting an album moves its stamps to Unsorted', () async {
    final album = await collections.create(name: 'Travels');
    await stamp(into: album.id);
    expect(await names(null), isEmpty);
    await collections.delete(album.id);
    expect(await names(null), ['Steps']);
    expect(await albums(), isEmpty);
  });

  test('duplicate takes the new name and gets a new number', () async {
    final album = await collections.create(name: 'Travels');
    final a = await stamp(into: album.id);
    final copy = await stamps.duplicate(a.id, name: 'Steps (Copy)');
    expect((copy.name, copy.number, copy.collectionId), ('Steps (Copy)', a.number + 1, album.id));
    expect(copy.design, a.design);
    expect(copy.id, isNot(a.id));
  });

  test('names are trimmed; blank stamp → "Untitled Stamp"; blank album throws', () async {
    expect((await stamp(name: '  Sea  ')).name, 'Sea');
    final s = await stamp(name: '   ');
    expect(s.name, 'Untitled Stamp');
    await stamps.update(s.copyWith(name: ' '));
    expect((await stamps.watch(s.id).first)!.name, 'Untitled Stamp');
    expect((await collections.create(name: ' Italy ')).name, 'Italy');
    await expectLater(collections.create(name: '  '), throwsArgumentError);
  });

  test('album tag', () async {
    Future<String> tag(String id) async => (await collections.watch(id).first)!.tag(AppLocalizationsEn());
    final album = await collections.create(name: 'My Travels');
    expect(await tag(album.id), 'NEW · ${(DateTime.now().year % 100).toString().padLeft(2, '0')}');
    await stamp(into: album.id, date: DateTime(2008, 5));
    expect(await tag(album.id), 'MY · 08');
    await stamp(into: album.id, location: 'Amalfi Coast, Italy');
    expect(await tag(album.id), 'AMALFI · 26');
    await stamp(into: album.id, location: 'Constantinople,Turkey', date: DateTime(2026, 12));
    expect(await tag(album.id), 'CONSTANT · 26');
  });

  test('adding or moving a stamp makes both albums most recently updated', () async {
    final a = await collections.create(name: 'A');
    final b = await collections.create(name: 'B');
    final c = await collections.create(name: 'C');
    expect(await albums(), ['C', 'B', 'A']);
    final s = await stamp(into: a.id);
    expect(await albums(), ['A', 'C', 'B']);
    await stamps.move(s.id, b.id);
    expect((await albums()).last, 'C');
    expect(await names(b.id), ['Steps']);
    await stamps.move(s.id, null);
    expect(await names(null), ['Steps']);
    expect((await collections.watch(c.id).first)!.stampCount, 0);
  });

  test('sorting and searching', () async {
    for (final (name, day) in [('Sea', 2), ('alley', 9), ('Meadow', 5)]) {
      await stamp(name: name, date: DateTime(2026, 9, day));
      await collections.create(name: name);
    }
    expect(await names(null), ['alley', 'Meadow', 'Sea']);
    expect(await names(null, StampSort.oldest), ['Sea', 'Meadow', 'alley']);
    expect(await names(null, StampSort.name), ['alley', 'Meadow', 'Sea']);
    expect(await albums(CollectionSort.alphabetical), ['alley', 'Meadow', 'Sea']);
    expect(await albums(CollectionSort.newest), ['Meadow', 'alley', 'Sea']);
    expect(await albums(CollectionSort.recent, ' EA '), ['Meadow', 'Sea']);
  });

  test('a summary carries the two newest stamps', () async {
    final album = await collections.create(name: 'Travels');
    for (final day in [3, 9, 5]) {
      await stamp(name: '$day', date: DateTime(2026, 9, day), into: album.id);
    }
    final c = (await collections.watch(album.id).first)!;
    expect(c.latest.map((s) => s.name), ['9', '5']);
    expect(c.stampCount, 3);
  });

  test('streams follow changes', () async {
    final counts = <int>[];
    final sub = stamps.watchCount().listen(counts.add);
    await pumpEventQueue();
    final s = await stamp();
    await pumpEventQueue();
    await stamps.update(s.copyWith(favourite: true));
    await stamps.delete(s.id);
    await pumpEventQueue();
    await sub.cancel();
    expect((counts.first, counts.contains(1), counts.last), (0, true, 0));
  });

  test('editing keeps the number and creation time', () async {
    final s = await stamp();
    await stamps.update(s.copyWith(name: 'Stairs', location: 'Capri', favourite: true));
    final read = (await stamps.watch(s.id).first)!;
    expect((read.name, read.location, read.favourite, read.number), ('Stairs', 'Capri', true, s.number));
    expect(read.createdAt, s.createdAt);
    final album = await collections.create(name: 'A');
    await collections.update(album.copyWith(name: 'B', favourite: true));
    final c = (await collections.watch(album.id).first)!.collection;
    expect((c.name, c.favourite), ('B', true));
  });
}

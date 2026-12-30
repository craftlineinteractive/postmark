import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:postmark/core/widgets/pm_controls.dart';
import 'package:postmark/data/models.dart';
import 'package:postmark/features/collections/album_cover.dart';
import 'package:postmark/features/collections/time_ago.dart';
import 'package:postmark/l10n/app_localizations_en.dart';
import 'package:postmark/stamp/stamp_design.dart';

import '../support/fixtures.dart';
import '../support/harness.dart';

const _names = [
  'My Travels', 'Family Moments', 'Nature Journal', 'Little Memories', 'Special Days', 'Everyday Stories', //
];

void main() {
  Future<GoRouter> open(
    WidgetTester t,
    MemoryData data, {
    String at = '/collections',
    Size size = const Size(390, 1400),
    double scale = 1,
  }) =>
      pumpApp(
        t,
        initial: at,
        size: size,
        textScale: scale,
        overrides: [memoryDataProvider.overrideWithValue(data)],
      );

  Future<T> now<T>(WidgetTester t, Stream<T> stream) async => (await t.runAsync(() => stream.first)) as T;

  Future<void> tap(WidgetTester t, Finder f) async {
    await t.tap(f);
    await t.pumpAndSettle();
  }

  Future<void> menu(WidgetTester t, String album, String action) async {
    await tap(t, find.bySemanticsLabel('Collection options for $album'));
    await tap(t, find.text(action));
  }

  Future<void> toastGone(WidgetTester t) => t.pump(const Duration(seconds: 3));

  /// The shown albums, in reading order.
  List<String> shown(WidgetTester t) {
    final found = [
      for (final name in _names)
        if (find.text(name).evaluate().isNotEmpty) (name, t.getTopLeft(find.text(name))),
    ]..sort((a, b) => a.$2.dy != b.$2.dy ? a.$2.dy.compareTo(b.$2.dy) : a.$2.dx.compareTo(b.$2.dx));
    return [for (final (name, _) in found) name];
  }

  testWidgets('summary counts albums and stamps, with singular forms', (t) async {
    final data = MemoryData.sample();
    await open(t, data);
    expect(find.text('6 albums · 52 stamps'), findsOneWidget);
    expect(find.text('14 stamps · 2d ago'), findsOneWidget);

    final one = MemoryData.empty();
    final album = await one.collections.create(name: 'Lake');
    await one.stamps.create(name: 'A', date: DateTime(2026), collectionId: album.id, design: const StampDesign());
    await t.pumpWidget(const SizedBox());
    await open(t, one);
    expect(find.text('1 album · 1 stamp'), findsOneWidget);
    expect(find.text('1 stamp · Just now'), findsOneWidget);
    expect(find.text('Unsorted'), findsNothing);
  });

  testWidgets('search "zzz" shows No collections match "zzz".', (t) async {
    await open(t, MemoryData.sample());
    await t.enterText(find.byType(TextField), 'zzz');
    await t.pumpAndSettle();
    expect(find.text('No collections match "zzz".'), findsOneWidget);
    expect(shown(t), isEmpty);
    expect(find.text('6 albums · 52 stamps'), findsOneWidget, reason: 'the summary counts everything');
    await tap(t, find.bySemanticsLabel('Clear search'));
    expect(shown(t), _names);
  });

  testWidgets('sort Alphabetical shows A–Z and orders by name', (t) async {
    await open(t, MemoryData.sample());
    await tap(t, find.text('Recent'));
    await tap(t, find.text('Alphabetical'));
    expect(find.text('A–Z'), findsOneWidget);
    expect(find.text('Alphabetical'), findsNothing);
    expect(shown(t), [..._names]..sort());
  });

  testWidgets('grid/list switch keeps the same items', (t) async {
    await open(t, MemoryData.sample());
    expect(shown(t), _names);
    expect(find.text('AMALFI · 26'), findsOneWidget);
    await tap(t, find.bySemanticsLabel('List view'));
    expect(shown(t), _names);
    expect(find.text('AMALFI · 26'), findsNothing);
    expect(t.getTopLeft(find.text('My Travels')).dx, t.getTopLeft(find.text('Family Moments')).dx);
  });

  testWidgets('deleting an album shows how many stamps moved and raises Unsorted', (t) async {
    await open(t, MemoryData.sample());
    expect(find.text('3'), findsOneWidget);
    await menu(t, 'Special Days', 'Delete album');
    expect(find.text('Delete album?'), findsOneWidget);
    expect(find.text('Its 6 stamps are not deleted. They move to Unsorted.'), findsOneWidget);
    await tap(t, find.text('Cancel'));
    expect(shown(t), _names, reason: 'nothing is deleted before the answer');
    await menu(t, 'Special Days', 'Delete album');
    await tap(t, find.text('Delete'));
    expect(find.text('Album deleted · 6 stamps moved to Unsorted'), findsOneWidget);
    expect(find.text('9'), findsOneWidget);
    expect(find.text('5 albums · 46 stamps'), findsOneWidget);
    await toastGone(t);
  });

  testWidgets('an album can be renamed and made a favourite', (t) async {
    final data = MemoryData.sample();
    await open(t, data);
    await menu(t, 'Family Moments', 'Favourite');
    expect(find.text('Added "Family Moments" to favourites'), findsOneWidget);
    expect(shown(t), _names, reason: 'a favourite does not count as an update');
    await toastGone(t);
    await menu(t, 'Family Moments', 'Remove favourite');
    expect(find.text('Removed from favourites'), findsOneWidget);
    await toastGone(t);

    await menu(t, 'Family Moments', 'Rename');
    expect(find.text('Cover palette'), findsNothing);
    await t.enterText(find.byType(TextField).last, 'Our People');
    await tap(t, find.text('Save Name'));
    expect(find.text('Renamed to "Our People"'), findsOneWidget);
    expect((await now(t, data.collections.watchAll())).first.collection.name, 'Our People');
    await toastGone(t);
  });

  testWidgets('a new album from the sheet gets the chosen palette', (t) async {
    final data = MemoryData.empty();
    await open(t, data);
    expect(find.text('Give your memories a home.'), findsOneWidget);
    await tap(t, find.bySemanticsLabel('Create new collection'));
    await t.enterText(find.byType(TextField).last, 'Lake Weekend');
    await tap(t, find.bySemanticsLabel('Sage tint'));
    await tap(t, find.text('Create Collection').last);
    expect(find.text('Created "Lake Weekend"'), findsOneWidget);
    expect(find.text('0 stamps · Just now'), findsOneWidget);
    expect((await now(t, data.collections.watchAll())).single.collection.tint, 2);
    await toastGone(t);
  });

  testWidgets('Change cover takes a photo from the gallery', (t) async {
    final data = MemoryData.sample();
    await open(t, data);
    await menu(t, 'My Travels', 'Change cover');
    await tap(t, find.text('Choose a photograph from Gallery'));
    expect(find.text('Updated cover for "My Travels"'), findsOneWidget);
    expect((await now(t, data.collections.watchAll())).first.collection.coverPhoto, isNotNull);
    await toastGone(t);
  });

  test('cycling the cover goes through the built-in ones and back to the stamps', () async {
    final data = MemoryData.sample();
    var album = (await data.collections.watchAll().first).first;
    final seen = <CoverStyle>[];
    for (var i = 0; i < CoverStyle.values.length; i++) {
      album = CollectionSummary(
        collection: nextBuiltInCover(album),
        stampCount: album.stampCount,
        latest: album.latest,
      );
      expect(album.collection.coverPhoto, coverPhotos(album.collection.coverStyle).front);
      seen.add(album.collection.coverStyle);
    }
    expect(seen, CoverStyle.values);
    expect(nextBuiltInCover(album).coverPhoto, isNull);
  });

  test('an empty album shows its style, so cycling moves to the next one', () async {
    final data = MemoryData.empty();
    final album = await data.collections.create(name: 'Lake');
    final next = nextBuiltInCover(CollectionSummary(collection: album, stampCount: 0, latest: const []));
    expect((next.coverStyle, next.coverPhoto), (CoverStyle.travel, null));
  });

  testWidgets('a card opens its album and Organize opens Unsorted', (t) async {
    final data = MemoryData.sample();
    final router = await open(t, data);
    final id = (await now(t, data.collections.watchAll())).first.collection.id;
    await tap(t, find.text('My Travels'));
    expect(router.state.uri.path, '/collections/$id');
    router.pop();
    await t.pumpAndSettle();
    await tap(t, find.text('Organize'));
    expect(router.state.uri.path, '/collections/unsorted');
  });

  test('times are short', () {
    final l = AppLocalizationsEn();
    final at = DateTime(2026, 12, 30, 12);
    String ago(Duration d) => timeAgo(l, at.subtract(d), now: at);
    expect(ago(const Duration(seconds: 20)), 'Just now');
    expect(ago(const Duration(seconds: -20)), 'Just now');
    expect(ago(const Duration(minutes: 5)), '5m ago');
    expect(ago(const Duration(hours: 23)), '23h ago');
    expect(ago(const Duration(days: 6)), '6d ago');
    expect(ago(const Duration(days: 7)), '1w ago');
    expect(ago(const Duration(days: 29)), '4w ago');
    expect(ago(const Duration(days: 30)), '1mo ago');
    expect(ago(const Duration(days: 364)), '12mo ago');
    expect(ago(const Duration(days: 800)), '2y ago');
  });

  group('New Collection', () {
    double fade(WidgetTester t) => t
        .widgetList<Opacity>(find.ancestor(of: find.text('Create Collection'), matching: find.byType(Opacity)))
        .fold(1.0, (o, w) => o * w.opacity);

    testWidgets('button faded until a name is typed; name stops at 32', (t) async {
      final data = MemoryData.empty();
      final router = await open(t, data, at: '/collections/new', size: const Size(390, 884));
      expect(find.text('Untitled Album'), findsOneWidget);
      expect(fade(t), .5);
      await tap(t, find.text('Create Collection'));
      expect(await now(t, data.collections.watchAll()), isEmpty);

      await t.enterText(find.byType(TextField), 'x' * 40);
      await t.pumpAndSettle();
      expect(fade(t), 1);
      expect(t.widget<TextField>(find.byType(TextField)).controller!.text, 'x' * 32);

      await tap(t, find.text('Travel'));
      expect(find.text('TRAVEL'), findsOneWidget);
      await tap(t, find.text('Add description (optional)'));
      await t.enterText(find.byType(PmTextField).last, 'Two weeks by train');
      await tap(t, find.text('Create Collection'));
      final album = (await now(t, data.collections.watchAll())).single.collection;
      expect(
        (album.name, album.coverStyle, album.coverPhoto, album.description),
        ('x' * 32, CoverStyle.travel, null, 'Two weeks by train'),
      );
      expect(router.state.uri.path, '/collections/${album.id}');
      await toastGone(t);
    });

    testWidgets('an own photo becomes the cover until the design is cycled', (t) async {
      final data = MemoryData.empty();
      await open(t, data, at: '/collections/new', size: const Size(390, 884));
      await tap(t, find.text('Use your own photo'));
      expect(find.text('Cover photo updated'), findsOneWidget);
      await toastGone(t);
      await t.enterText(find.byType(TextField), 'Lake');
      await tap(t, find.text('Change Cover'));
      await tap(t, find.text('Cycle built-in album cover design'));
      expect(find.text('TRAVEL'), findsOneWidget);
      await tap(t, find.text('Create Collection'));
      expect((await now(t, data.collections.watchAll())).single.collection.coverPhoto, isNull);
      await toastGone(t);
    });
  });

  for (final (size, scale) in [(const Size(390, 884), 1.0), (const Size(360, 640), 1.3)]) {
    testWidgets('both screens fit at $size with text ×$scale', (t) async {
      await open(t, MemoryData.sample(), size: size, scale: scale);
      expect(t.takeException(), isNull);
      await tap(t, find.bySemanticsLabel('List view'));
      await t.drag(find.byType(Scrollable).last, const Offset(0, -900));
      await t.pumpAndSettle();
      expect(t.takeException(), isNull);
      await tap(t, find.bySemanticsLabel('Create new collection'));
      expect(t.takeException(), isNull);
      await t.pumpWidget(const SizedBox());
      await open(t, MemoryData.empty(), size: size, scale: scale);
      expect(t.takeException(), isNull);
      await t.pumpWidget(const SizedBox());
      await open(t, MemoryData.empty(), at: '/collections/new', size: size, scale: scale);
      expect(t.takeException(), isNull);
    });
  }
}

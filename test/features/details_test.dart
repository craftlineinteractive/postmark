import 'package:flutter/material.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:postmark/core/theme/pm_text.dart';
import 'package:postmark/data/fixtures.dart';
import 'package:postmark/data/models.dart';
import 'package:postmark/data/repositories.dart';
import 'package:postmark/premium/plans.dart';
import 'package:postmark/stamp/stamp_design.dart';

import '../support/harness.dart';

void main() {
  Future<GoRouter> open(
    WidgetTester t,
    MemoryData data, {
    required String at,
    Size size = const Size(390, 884),
    double scale = 1,
    List<Override> overrides = const [],
  }) async {
    final router = await pumpApp(
      t,
      initial: at,
      size: size,
      textScale: scale,
      overrides: [memoryDataProvider.overrideWithValue(data), ...overrides],
    );
    await t.pumpAndSettle();
    return router;
  }

  Future<T> now<T>(WidgetTester t, Stream<T> stream) async => (await t.runAsync(() => stream.first)) as T;
  Future<List<Stamp>> stampsIn(WidgetTester t, MemoryData data, String? album) =>
      now(t, data.stamps.watchIn(album));

  Future<void> tap(WidgetTester t, Finder f) async {
    await t.tap(f);
    await t.pumpAndSettle();
  }

  Finder label(String text) => find.bySemanticsLabel(text);
  Future<void> toastGone(WidgetTester t) => t.pump(const Duration(seconds: 3));

  /// An album "Lake" with stamps B (newest), C and A (oldest).
  Future<(MemoryData, String)> lake() async {
    final data = MemoryData.empty();
    final album = await data.collections.create(name: 'Lake');
    for (final (name, day) in [('A pier', 1), ('C reeds', 2), ('B boat', 3)]) {
      await data.stamps.create(
        name: name,
        date: DateTime(2026, 5, day),
        collectionId: album.id,
        design: const StampDesign(),
      );
    }
    return (data, album.id);
  }

  List<String> order(WidgetTester t) {
    final found = [
      for (final name in ['A pier', 'B boat', 'C reeds']) (name, t.getTopLeft(find.text(name))),
    ]..sort((a, b) => (a.$2.dy * 1000 + a.$2.dx).compareTo(b.$2.dy * 1000 + b.$2.dx));
    return [for (final (name, _) in found) name[0]];
  }

  group('Collection Details', () {
    testWidgets('the description is under the name, two lines at most; nothing when empty', (t) async {
      final (data, id) = await lake();
      await open(t, data, at: '/collections/$id', size: const Size(360, 640), scale: 1.3);
      expect(find.byKey(const Key('album-description')), findsNothing);
      final long = List.filled(24, 'dune').join(' ');
      final album = (await now(t, data.collections.watch(id)))!.collection;
      await data.collections.update(album.copyWith(description: long));
      await t.pumpAndSettle();
      final text = t.widget<Text>(find.byKey(const Key('album-description')));
      expect((text.data, text.maxLines, text.style!.fontSize), (long, 2, PmText.bodyMd.fontSize));
      expect(t.getTopLeft(find.text(long)).dy, greaterThan(t.getBottomLeft(find.text('Lake')).dy - 1));
      expect(t.takeException(), isNull);
    });

    testWidgets('sort Newest/Oldest/Name', (t) async {
      final (data, id) = await lake();
      await open(t, data, at: '/collections/$id');
      expect(find.text('3 stamps'), findsOneWidget);
      expect(find.text('03 May 2026'), findsOneWidget);
      expect(order(t), ['B', 'C', 'A']);
      await tap(t, find.text('Newest'));
      await tap(t, find.text('Oldest'));
      expect(order(t), ['A', 'C', 'B']);
      await tap(t, find.text('Oldest'));
      await tap(t, find.text('Name'));
      expect(order(t), ['A', 'B', 'C']);
      await tap(t, label('List view'));
      expect(order(t), ['A', 'B', 'C']);
    });

    testWidgets('Remove from collection keeps the stamp in Unsorted', (t) async {
      final (data, id) = await lake();
      await open(t, data, at: '/collections/$id');
      await tap(t, label('Options for B boat'));
      await tap(t, find.text('Remove from collection'));
      expect(find.text('Removed "B boat" from album · stamp kept'), findsOneWidget);
      expect(find.text('2 stamps'), findsOneWidget);
      expect((await stampsIn(t, data, null)).single.name, 'B boat');
      await toastGone(t);
    });

    testWidgets('Duplicate and Delete work from the stamp menu', (t) async {
      final (data, id) = await lake();
      await open(t, data, at: '/collections/$id');
      await tap(t, label('Options for B boat'));
      await tap(t, find.text('Duplicate'));
      expect(find.text('B boat (Copy)'), findsOneWidget);
      await toastGone(t);
      await tap(t, label('Options for B boat (Copy)'));
      await tap(t, find.text('Delete stamp'));
      expect(find.text('This permanently deletes the stamp from your library.'), findsOneWidget);
      await tap(t, find.text('Delete'));
      expect(find.text('Deleted "B boat (Copy)"'), findsOneWidget);
      expect(find.text('3 stamps'), findsOneWidget);
      await toastGone(t);
    });

    testWidgets('the album can be renamed and deleted', (t) async {
      final (data, id) = await lake();
      final router = await open(t, data, at: '/collections/$id');
      await tap(t, label('Rename collection'));
      await t.enterText(find.byType(TextField), 'Lake Days');
      await tap(t, find.text('Save'));
      expect(find.text('Lake Days'), findsOneWidget);
      await toastGone(t);
      await tap(t, label('Collection options'));
      await tap(t, find.text('Delete collection'));
      expect(router.state.uri.path, '/collections');
      expect(find.text('Album deleted · stamps kept in library'), findsOneWidget);
      expect(await stampsIn(t, data, null), hasLength(3));
      await toastGone(t);
    });

    testWidgets('unsorted list hides rename, cover and delete album', (t) async {
      await open(t, MemoryData.sample(), at: '/collections/unsorted');
      expect(find.text('Unsorted'), findsOneWidget);
      expect(find.text('3 stamps'), findsOneWidget);
      expect(label('Rename collection'), findsNothing);
      expect(label('Collection options'), findsNothing);
      await tap(t, label('Options for Garden Bouquet'));
      expect(find.text('Move to another collection'), findsOneWidget);
      expect(find.text('Remove from collection'), findsNothing);
    });

    testWidgets('an empty album invites a stamp, which is then saved into it', (t) async {
      final data = MemoryData.sample();
      final album = (await now(t, data.collections.watchAll())).last.collection;
      for (final stamp in await stampsIn(t, data, album.id)) {
        await data.stamps.delete(stamp.id);
      }
      final router = await open(t, data, at: '/collections/${album.id}');
      expect(find.text('Nothing collected yet.'), findsOneWidget);
      await tap(t, find.text('Add Stamp'));
      expect(router.state.uri.path, '/create/photo');
      for (final step in ['format', 'editor', 'save']) {
        router.push('/create/$step').ignore();
        await t.pumpAndSettle();
      }
      await tap(t, find.text('Save Stamp').last);
      expect(await stampsIn(t, data, album.id), hasLength(1));
      await toastGone(t);
    });

    testWidgets('backing out of Add Stamp forgets the album', (t) async {
      final data = MemoryData.sample();
      final albums = await now(t, data.collections.watchAll());
      final router = await open(t, data, at: '/collections/${albums.last.collection.id}');
      await tap(t, find.text('Add Stamp'));
      router.pop();
      await t.pumpAndSettle();
      for (final step in ['photo', 'format', 'editor', 'save']) {
        router.push('/create/$step').ignore();
        await t.pumpAndSettle();
      }
      await tap(t, find.text('Save Stamp').last);
      expect(await stampsIn(t, data, albums.first.collection.id), hasLength(albums.first.stampCount + 1));
      await toastGone(t);
    });
  });

  group('Stamp Details', () {
    Future<Stamp> newest(WidgetTester t, MemoryData data) async =>
        (await now(t, data.collections.watchAll())).first.latest.first;

    Future<void> menu(WidgetTester t, String action) async {
      await tap(t, label('More options'));
      await tap(t, find.text(action));
    }

    testWidgets('Delete asks first; Cancel keeps it; Delete leaves the screen', (t) async {
      final data = MemoryData.sample();
      final stamp = await newest(t, data);
      final router = await open(t, data, at: '/collections');
      router.push('/stamps/${stamp.id}').ignore();
      await t.pumpAndSettle();
      await menu(t, 'Delete');
      expect(find.text('This permanently removes the stamp from your library.'), findsOneWidget);
      await tap(t, find.text('Cancel'));
      expect(await now(t, data.stamps.watch(stamp.id)), isNotNull);
      await menu(t, 'Delete');
      await tap(t, find.text('Delete'));
      expect(await now(t, data.stamps.watch(stamp.id)), isNull);
      expect(router.state.uri.path, '/collections');
      expect(find.text('Stamp deleted'), findsOneWidget);
      await toastGone(t);
    });

    testWidgets('Move sheet lists real albums plus Unsorted and updates the pill', (t) async {
      final data = MemoryData.sample();
      final stamp = await newest(t, data);
      await open(t, data, at: '/stamps/${stamp.id}');
      expect(find.text('My Travels'), findsOneWidget);
      await menu(t, 'Move to Collection');
      for (final album in await now(t, data.collections.watchAll())) {
        expect(find.text(album.collection.name), findsWidgets);
      }
      expect(find.text('Unsorted'), findsOneWidget);
      await tap(t, find.text('Nature Journal'));
      expect(find.text('Moved to Nature Journal'), findsOneWidget);
      expect(find.text('Nature Journal'), findsOneWidget);
      await toastGone(t);
      await menu(t, 'Move to Collection');
      await tap(t, find.text('Unsorted'));
      expect((await now(t, data.stamps.watch(stamp.id)))!.collectionId, isNull);
      expect(find.text('Unsorted'), findsOneWidget);
      await toastGone(t);
    });

    testWidgets('no location hides the dot: "19 December 2026"', (t) async {
      final data = MemoryData.empty();
      Future<String> add(String place) async =>
          (await data.stamps.create(name: 'A', date: DateTime(2026, 12, 19), location: place, design: const StampDesign())).id;
      await open(t, data, at: '/stamps/${await add('')}');
      expect(find.text('19 December 2026'), findsOneWidget);
      await t.pumpWidget(const SizedBox());
      await open(t, data, at: '/stamps/${await add('Goa, India')}');
      expect(find.text('19 December 2026 · Goa, India'), findsOneWidget);
    });

    testWidgets('missing photo file shows "Image file unavailable" and still allows rename and delete', (t) async {
      final data = MemoryData.empty();
      final stamp = await data.stamps.create(
        name: 'Lost',
        date: DateTime(2026),
        design: const StampDesign(photoHash: 'assets/samples/no_such_file.jpg'),
      );
      final router = await open(t, data, at: '/stamps/${stamp.id}');
      await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 100)));
      await t.pumpAndSettle();
      expect(find.text('Image file unavailable'), findsOneWidget);
      await menu(t, 'Rename');
      await t.enterText(find.byType(TextField), 'Found');
      await tap(t, find.text('Save').last);
      expect(find.text('Found'), findsOneWidget);
      await toastGone(t);
      await menu(t, 'Delete');
      await tap(t, find.text('Delete'));
      expect(await now(t, data.stamps.watchCount()), 0);
      expect(router.state.uri.path, '/collections');
      await toastGone(t);
    });

    testWidgets('Share opens a sheet: Instagram Story, Instagram Post, More apps, and Remove POSTMARK label',
        (t) async {
      final data = MemoryData.sample();
      final stamp = await newest(t, data);
      final router = await open(t, data, at: '/stamps/${stamp.id}');
      for (final way in ['Instagram Story', 'Instagram Post', 'More apps']) {
        await tap(t, find.text('Share'));
        await tap(t, find.text(way));
        expect(find.text('Ready to share "${stamp.name}"'), findsOneWidget);
        await toastGone(t);
      }
      await tap(t, find.text('Share'));
      await tap(t, find.text('Remove POSTMARK label'));
      expect(router.state.uri.path, '/premium');
    });

    testWidgets('premium hides Remove POSTMARK label', (t) async {
      final data = MemoryData.sample();
      final stamp = await newest(t, data);
      await open(t, data, at: '/stamps/${stamp.id}', overrides: [isPremiumProvider.overrideWithValue(true)]);
      await tap(t, find.text('Share'));
      expect(find.text('More apps'), findsOneWidget);
      expect(find.text('Remove POSTMARK label'), findsNothing);
    });

    testWidgets('favourite, full screen and the album pill work', (t) async {
      final data = MemoryData.sample();
      final stamp = await newest(t, data);
      final router = await open(t, data, at: '/stamps/${stamp.id}');
      await tap(t, label('Toggle favourite'));
      expect(find.text('Added to favourites'), findsOneWidget);
      expect((await now(t, data.stamps.watch(stamp.id)))!.favourite, isTrue);
      await toastGone(t);
      await tap(t, label('Open full-screen stamp preview'));
      await tap(t, label('Zoom stamp'));
      await tap(t, label('Close full-screen preview'));
      expect(label('Close full-screen preview'), findsNothing);
      await tap(t, find.text('My Travels'));
      expect(router.state.uri.path, '/collections/${stamp.collectionId}');
    });

    testWidgets('Edit opens the editor with this stamp, and saving updates it', (t) async {
      final data = MemoryData.sample();
      final stamp = await newest(t, data);
      final total = await now(t, data.stamps.watchCount());
      final router = await open(t, data, at: '/stamps/${stamp.id}');
      await tap(t, find.text('Edit'));
      expect(router.state.uri.path, '/create/editor');
      router.push('/create/save').ignore();
      await t.pumpAndSettle();
      expect(find.text(stamp.name), findsOneWidget);
      await tap(t, find.text('Save Stamp').last);
      expect(router.state.uri.path, '/stamps/${stamp.id}');
      expect(await now(t, data.stamps.watchCount()), total);
      await toastGone(t);
    });

    testWidgets('a stamp that is gone leaves a way back', (t) async {
      final router = await open(t, MemoryData.empty(), at: '/stamps/none');
      await tap(t, label('Back'));
      expect(router.state.uri.path, '/collections');
    });
  });

  for (final (size, scale) in [(const Size(390, 884), 1.0), (const Size(360, 640), 1.3)]) {
    testWidgets('both screens fit at $size with text ×$scale', (t) async {
      final data = MemoryData.sample();
      final album = (await now(t, data.collections.watchAll())).first;
      for (final shape in StampShape.values) {
        await data.stamps.create(
          name: 'A rather long stamp name that needs more than one line',
          date: DateTime(2026, 12, 20),
          location: 'A long place name, Somewhere far away',
          collectionId: album.collection.id,
          design: StampDesign(shape: shape),
        );
      }
      final router = await open(t, data, at: '/collections/${album.collection.id}', size: size, scale: scale);
      expect(t.takeException(), isNull);
      await tap(t, label('List view'));
      expect(t.takeException(), isNull);
      for (final stamp in (await stampsIn(t, data, album.collection.id)).take(4)) {
        router.go('/stamps/${stamp.id}');
        await t.pumpAndSettle();
        expect(t.takeException(), isNull);
      }
      await tap(t, label('More options'));
      await tap(t, find.text('Move to Collection'));
      expect(t.takeException(), isNull);
    });
  }
}

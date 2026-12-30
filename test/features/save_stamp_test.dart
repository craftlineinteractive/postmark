import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mocktail/mocktail.dart';
import 'package:postmark/data/models.dart';
import 'package:postmark/data/repositories.dart';
import 'package:postmark/features/create/stamp_draft.dart';
import 'package:postmark/stamp/stamp_design.dart';

import '../support/fixtures.dart';
import '../support/harness.dart';

class _FailingStamps extends Mock implements StampRepository {}

void main() {
  setUpAll(() {
    registerFallbackValue(const StampDesign());
    registerFallbackValue(DateTime(2026));
    registerFallbackValue(StampSort.newest);
  });

  Future<GoRouter> open(
    WidgetTester t,
    MemoryData data, {
    StampRepository? stamps,
    Size size = const Size(390, 884),
    double scale = 1,
  }) async {
    final router = await pumpApp(
      t,
      initial: '/home',
      size: size,
      textScale: scale,
      overrides: [
        memoryDataProvider.overrideWithValue(data),
        if (stamps != null) testStampsProvider.overrideWithValue(stamps),
      ],
    );
    for (final step in ['photo', 'format', 'editor', 'save']) {
      unawaited(router.push('/create/$step'));
      await t.pumpAndSettle();
    }
    return router;
  }

  // A stream's `first` waits for its cancel, which needs real time in a test.
  Future<T> now<T>(WidgetTester t, Stream<T> stream) async => (await t.runAsync(() => stream.first)) as T;
  Future<List<Stamp>> stampsIn(WidgetTester t, MemoryData data, String? album) =>
      now(t, data.stamps.watchIn(album));
  Finder name() => find.byType(TextField).first;
  Finder place() => find.byType(TextField).last;
  Future<void> save(WidgetTester t) async {
    await t.tap(find.text('Save Stamp').last);
    await t.pumpAndSettle();
  }

  testWidgets('blank name saves as Untitled Stamp', (t) async {
    final data = MemoryData.empty();
    final router = await open(t, data);
    await t.enterText(name(), '   ');
    await t.enterText(place(), ' Amalfi, Italy ');
    await save(t);
    final stamp = (await stampsIn(t, data, null)).single;
    expect((stamp.name, stamp.location), ('Untitled Stamp', 'Amalfi, Italy'));
    expect(router.state.uri.path, '/stamps/${stamp.id}');
    expect(find.text('Stamp saved locally'), findsOneWidget);
    await t.pump(const Duration(seconds: 3));
  });

  testWidgets('double tap on Save creates one stamp', (t) async {
    final data = MemoryData.empty();
    await open(t, data);
    await t.tap(find.text('Save Stamp').last);
    await t.tap(find.text('Save Stamp').last);
    await t.pumpAndSettle();
    expect(await stampsIn(t, data, null), hasLength(1));
    await t.pump(const Duration(seconds: 3));
  });

  testWidgets('new album from the sheet is selected and used', (t) async {
    final data = MemoryData.sample();
    await open(t, data);
    await t.tap(find.text('New'));
    await t.pumpAndSettle();
    await t.tap(find.text('Create Collection'));
    await t.pumpAndSettle();
    expect(find.text('New collection'), findsOneWidget, reason: 'a blank name creates nothing');
    await t.enterText(find.byType(TextField).last, 'Lake Weekend');
    await t.pump();
    await t.tap(find.text('Create Collection'));
    await t.pumpAndSettle();
    expect(find.text('Created "Lake Weekend"'), findsOneWidget);
    // At the front of the row.
    expect(t.getTopLeft(find.text('Lake Weekend')).dx, lessThan(60));
    await save(t);
    final album = (await now(t, data.collections.watchAll(query: 'Lake Weekend'))).single;
    expect(album.stampCount, 1);
    expect(find.text('Saved to Lake Weekend'), findsOneWidget);
    await t.pump(const Duration(seconds: 3));
  });

  testWidgets('tapping the chosen album clears it', (t) async {
    final data = MemoryData.sample();
    final before = (await stampsIn(t, data, null)).length;
    await open(t, data);
    await t.tap(find.text('My Travels'));
    await t.pumpAndSettle();
    await save(t);
    expect(await stampsIn(t, data, null), hasLength(before + 1));
    await t.pump(const Duration(seconds: 3));
  });

  testWidgets('after saving, back does not return to the editor', (t) async {
    final data = MemoryData.sample();
    final router = await open(t, data);
    await save(t);
    final album = (await now(t, data.collections.watchAll())).first.collection;
    expect(router.state.uri.path, startsWith('/stamps/'));
    await t.binding.handlePopRoute();
    await t.pumpAndSettle();
    expect(router.state.uri.path, '/collections/${album.id}');
    await t.binding.handlePopRoute();
    await t.pumpAndSettle();
    expect(router.state.uri.path, '/collections');
    await t.pump(const Duration(seconds: 3));
  });

  testWidgets('if saving fails, the form keeps its values and a toast explains', (t) async {
    final stamps = _FailingStamps();
    when(stamps.watchNextNumber).thenAnswer((_) => Stream.value(1));
    when(() => stamps.create(
          name: any(named: 'name'),
          date: any(named: 'date'),
          location: any(named: 'location'),
          collectionId: any(named: 'collectionId'),
          design: any(named: 'design'),
        )).thenThrow(StateError('disk full'));
    when(() => stamps.watchIn(any(), sort: any(named: 'sort'))).thenAnswer((_) => Stream.value(const []));
    when(stamps.watchCount).thenAnswer((_) => Stream.value(0));
    final router = await open(t, MemoryData.sample(), stamps: stamps);
    await t.enterText(name(), 'Lake Days');
    await save(t);
    expect(router.state.uri.path, '/create/save');
    expect(find.text('The stamp could not be saved. Try again.'), findsOneWidget);
    expect(find.text('Lake Days'), findsOneWidget);
    expect(find.text('Save Stamp'), findsNWidgets(2), reason: 'the button is ready again');
    await t.pump(const Duration(seconds: 3));
  });

  testWidgets('the date starts at the photo\'s and the picker changes it', (t) async {
    final data = MemoryData.empty();
    await open(t, data);
    ProviderScope.containerOf(t.element(name()))
        .read(stampDraftProvider.notifier)
        .start(photo: 'assets/samples/cafe_table.jpg', takenAt: DateTime(2024, 5, 9));
    final router = GoRouter.of(t.element(name()));
    router.pop();
    await t.pumpAndSettle();
    unawaited(router.push('/create/save'));
    await t.pumpAndSettle();
    await t.tap(find.text('5/9/2024'));
    await t.pumpAndSettle();
    await t.tap(find.text('17'));
    await t.tap(find.text('OK'));
    await t.pumpAndSettle();
    expect(find.text('5/17/2024'), findsOneWidget);
    await save(t);
    expect((await stampsIn(t, data, null)).single.date, DateTime(2024, 5, 17));
    await t.pump(const Duration(seconds: 3));
  });

  testWidgets('editing a saved stamp updates it', (t) async {
    final data = MemoryData.sample();
    await open(t, data);
    final album = (await now(t, data.collections.watchAll())).first;
    final stamp = album.latest.first;
    final router = GoRouter.of(t.element(name()));
    ProviderScope.containerOf(t.element(name())).read(stampDraftProvider.notifier).open(stamp);
    router.pop();
    await t.pumpAndSettle();
    unawaited(router.push('/create/save'));
    await t.pumpAndSettle();
    expect(find.text(stamp.name), findsOneWidget);
    await t.enterText(name(), 'Renamed');
    await save(t);
    final saved = (await now(t, data.stamps.watch(stamp.id)))!;
    expect((saved.name, saved.number, saved.collectionId), ('Renamed', stamp.number, stamp.collectionId));
    expect((await now(t, data.collections.watch(album.collection.id)))!.stampCount, album.stampCount);
    await t.pump(const Duration(seconds: 3));
  });

  for (final (size, scale) in [(const Size(390, 884), 1.0), (const Size(360, 640), 1.3)]) {
    testWidgets('fits at $size with text ×$scale', (t) async {
      await open(t, MemoryData.sample(), size: size, scale: scale);
      expect(t.takeException(), isNull);
      await t.ensureVisible(find.text('New'));
      await t.tap(find.text('New'));
      await t.pumpAndSettle();
      expect(t.takeException(), isNull);
    });
  }
}

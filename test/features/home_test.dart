import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:postmark/data/fixtures.dart';
import 'package:postmark/data/repositories.dart';
import 'package:postmark/features/explore/template_query.dart';
import 'package:postmark/stamp/stamp_design.dart';

import '../support/harness.dart';

void main() {
  List<Override> data(MemoryData d) => [memoryDataProvider.overrideWithValue(d)];
  String path(GoRouter r) => r.state.uri.path;
  Future<GoRouter> open(WidgetTester t, {MemoryData? d}) async {
    final router = await pumpApp(t, initial: '/home', overrides: data(d ?? MemoryData.empty()));
    await t.pumpAndSettle();
    return router;
  }

  testWidgets('empty library shows "Your memories will live here."', (t) async {
    final router = await open(t);
    expect(find.text('Your memories will live here.'), findsOneWidget);
    await t.tap(find.text('Create collection'));
    await t.pumpAndSettle();
    expect(path(router), '/collections/new');
  });

  testWidgets('with data shows "6 albums · 52 stamps"', (t) async {
    final router = await open(t, d: MemoryData.sample());
    expect(find.text('6 albums · 52 stamps'), findsOneWidget);
    expect(find.text('Your memories will live here.'), findsNothing);
    await t.tap(find.text('View all'));
    await t.pumpAndSettle();
    expect(path(router), '/collections');
  });

  testWidgets('stamps without an album are counted as unsorted', (t) async {
    final d = MemoryData.empty();
    await d.stamps.create(name: 'Sea', date: DateTime(2026), design: const StampDesign());
    await open(t, d: d);
    expect(find.text('1 unsorted stamp'), findsOneWidget);
  });

  testWidgets('Create Stamp opens photo selection; Vintage tile opens Explore on Vintage', (t) async {
    final router = await open(t);
    await t.tap(find.text('Create Stamp'));
    await t.pumpAndSettle();
    expect(path(router), '/create/photo');
    router.pop();
    await t.pumpAndSettle();

    final container = ProviderScope.containerOf(t.element(find.text('Vintage')));
    await t.tap(find.text('Vintage'));
    await t.pumpAndSettle();
    expect(path(router), '/explore');
    expect(container.read(templateQueryProvider).category, 'Vintage');

    router.go('/home');
    await t.pumpAndSettle();
    await t.tap(find.text('See all'));
    await t.pumpAndSettle();
    expect(container.read(templateQueryProvider).category, 'All');
  });

  testWidgets('no style tile is marked Premium, as they all open free templates', (t) async {
    await pumpApp(t, initial: '/home');
    await t.pumpAndSettle();
    expect(find.byIcon(Symbols.workspace_premium), findsNothing);
  });

  testWidgets('Floral opens its preview and Premium opens the plans', (t) async {
    final router = await open(t);
    await t.tap(find.text('Floral'));
    await t.pumpAndSettle();
    expect(path(router), '/templates/little-blooms');
    router.pop();
    await t.pumpAndSettle();
    await t.tap(find.text('Premium'));
    await t.pumpAndSettle();
    expect(path(router), '/premium');
  });

  for (final (size, scale) in [(const Size(390, 884), 1.0), (const Size(360, 640), 1.3)]) {
    testWidgets('fits at $size with text ×$scale', (t) async {
      await pumpApp(t, initial: '/home', size: size, textScale: scale, overrides: data(MemoryData.sample()));
      await t.pumpAndSettle();
      expect(t.takeException(), isNull);
      await t.drag(find.byType(Scrollable).first, const Offset(0, -600));
      await t.pumpAndSettle();
      expect(t.takeException(), isNull);
    });
  }
}

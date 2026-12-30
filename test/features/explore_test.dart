import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:postmark/core/widgets/pm_controls.dart';
import 'package:postmark/features/explore/template_card.dart';
import 'package:postmark/features/explore/template_query.dart';
import 'package:postmark/stamp/template_catalog.dart';

import '../support/harness.dart';

void main() {
  Future<GoRouter> open(WidgetTester t, {Size size = const Size(390, 6000), double scale = 1}) async {
    final router = await pumpApp(t, initial: '/explore', size: size, textScale: scale);
    await t.pumpAndSettle();
    return router;
  }

  TemplateQuery query(WidgetTester t) =>
      ProviderScope.containerOf(t.element(find.byType(PmTextField))).read(templateQueryProvider);
  List<String> gallery(WidgetTester t) => [
        for (final card in t.widgetList<TemplateGalleryCard>(find.byType(TemplateGalleryCard))) card.template.id,
      ];
  Finder chip(String label) => find.widgetWithText(PmChip, label);

  testWidgets('shows the whole catalogue in order, and three fresh designs', (t) async {
    await open(t);
    expect(gallery(t), [for (final x in templateCatalog) x.id]);
    expect(find.text('16 designs'), findsOneWidget);
    expect(find.text('NEW'), findsNWidgets(3));
  });

  testWidgets('search "coffee" leaves only Sunday Memories and "1 design"', (t) async {
    await open(t);
    await t.enterText(find.byType(TextField), 'coffee');
    await t.pumpAndSettle();
    expect(gallery(t), ['sunday-memories']);
    expect(find.text('1 design'), findsOneWidget);
    await t.tap(find.bySemanticsLabel('Clear search'));
    await t.pumpAndSettle();
    expect(find.text('16 designs'), findsOneWidget);
    expect(find.text('coffee'), findsNothing);
  });

  testWidgets('no match shows "No stamps found."; Clear search resets every filter', (t) async {
    await open(t);
    await t.tap(chip('Travel'));
    await t.enterText(find.byType(TextField), 'zebra');
    await t.pumpAndSettle();
    expect(find.text('No stamps found.'), findsOneWidget);
    expect(find.text('0 designs'), findsOneWidget);
    await t.tap(find.text('Clear search'));
    await t.pumpAndSettle();
    expect(query(t).category, 'All');
    expect(gallery(t), hasLength(16));
    expect(find.text('zebra'), findsNothing);
  });

  testWidgets('chips and the access switch filter together', (t) async {
    await open(t);
    await t.tap(chip('Travel'));
    await t.tap(find.descendant(of: find.byType(PmSegmented<String>), matching: find.text('Premium')));
    await t.pumpAndSettle();
    expect(gallery(t), const TemplateQuery(category: 'Travel', access: 'Premium').apply(templateCatalog).map((x) => x.id));
    expect(gallery(t), contains('somewhere-beautiful'));
  });

  testWidgets('filter sheet changes nothing until Apply', (t) async {
    await open(t, size: const Size(390, 884));
    await t.tap(find.text('Filter'));
    await t.pumpAndSettle();
    await t.tap(chip('Landscape'));
    await t.tap(chip('Newest'));
    await t.pumpAndSettle();
    expect(query(t).format, 'All');
    await t.tap(find.bySemanticsLabel('Close'));
    await t.pumpAndSettle();
    expect(query(t).format, 'All');

    await t.tap(find.text('Filter'));
    await t.pumpAndSettle();
    await t.tap(chip('Landscape'));
    await t.tap(find.text('Apply'));
    await t.pumpAndSettle();
    expect(query(t).format, 'Landscape');
    expect(find.text('Filter & Sort'), findsNothing);

    await t.tap(find.text('Filter'));
    await t.pumpAndSettle();
    await t.tap(find.text('Clear All'));
    await t.pumpAndSettle();
    expect(query(t).format, 'All');
  });

  testWidgets('a card opens its preview; the editor\'s pick shows Travel', (t) async {
    final router = await open(t);
    await t.tap(find.text('Little Blooms'));
    await t.pumpAndSettle();
    expect(router.state.uri.path, '/templates/little-blooms');
    router.pop();
    await t.pumpAndSettle();
    await t.tap(find.text('Explore collection'));
    await t.pumpAndSettle();
    expect(query(t).category, 'Travel');
  });

  for (final (size, scale) in [(const Size(390, 884), 1.0), (const Size(360, 640), 1.3)]) {
    testWidgets('fits at $size with text ×$scale', (t) async {
      await open(t, size: size, scale: scale);
      for (var i = 0; i < 6; i++) {
        await t.drag(find.byType(Scrollable).first, const Offset(0, -500));
        await t.pumpAndSettle();
        expect(t.takeException(), isNull);
      }
    });
  }
}

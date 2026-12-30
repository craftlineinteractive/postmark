import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:postmark/core/widgets/pm_controls.dart';
import 'package:postmark/features/explore/template_query.dart';
import 'package:postmark/stamp/stamp_view.dart';

import '../support/harness.dart';

void main() {
  Future<GoRouter> open(
    WidgetTester t,
    String id, {
    bool premium = false,
    Size size = const Size(390, 1600),
    double scale = 1,
  }) async {
    final router = await pumpApp(
      t,
      initial: '/explore',
      size: size,
      textScale: scale,
      overrides: [isPremiumProvider.overrideWithValue(premium)],
    );
    await t.pumpAndSettle();
    router.push('/templates/$id');
    await t.pumpAndSettle();
    return router;
  }

  ProviderContainer container(WidgetTester t) => ProviderScope.containerOf(t.element(find.byType(Scaffold).last));
  String path(GoRouter r) => r.state.uri.path;

  testWidgets('free template says Use This Template and opens photo selection with it chosen', (t) async {
    final router = await open(t, 'sunday-memories');
    expect(find.text('FREE'), findsOneWidget);
    expect(find.text('Explore Free Templates'), findsNothing);
    final c = container(t);
    await t.tap(find.text('Use This Template'));
    await t.pumpAndSettle();
    expect(path(router), '/create/photo');
    expect(c.read(selectedTemplateProvider), 'sunday-memories');
  });

  testWidgets('premium template says Unlock Premium; with premium it says Use This Template', (t) async {
    await open(t, 'somewhere-beautiful');
    expect(find.text('Unlock Premium'), findsOneWidget);
    expect(find.text('Use This Template'), findsNothing);
    await open(t, 'somewhere-beautiful', premium: true);
    expect(find.text('Unlock Premium'), findsNothing);
    expect(find.text('Use This Template'), findsOneWidget);
  });

  testWidgets('Unlock Premium shows yearly and weekly, then opens the plans', (t) async {
    final router = await open(t, 'somewhere-beautiful');
    await t.tap(find.text('Unlock Premium'));
    await t.pumpAndSettle();
    expect(find.text('Unlock all stamp designs'), findsOneWidget);
    expect(find.text('— / yr'), findsOneWidget);
    expect(find.text('— / wk'), findsOneWidget);
    await t.tap(find.text('Unlock & Use This Template'));
    await t.pumpAndSettle();
    expect(path(router), '/premium');
    router.pop();
    await t.pumpAndSettle();
    expect(path(router), '/templates/somewhere-beautiful');
    expect(find.text('Unlock all stamp designs'), findsNothing);
  });

  testWidgets('Explore Free Templates returns to Explore showing free ones', (t) async {
    final router = await open(t, 'somewhere-beautiful');
    await t.tap(find.text('Explore Free Templates'));
    await t.pumpAndSettle();
    expect(path(router), '/explore');
    expect(container(t).read(templateQueryProvider).access, 'Free');
  });

  testWidgets('no Original/Alternate switch for Sunday Memories', (t) async {
    await open(t, 'sunday-memories');
    expect(find.byType(PmSegmented<bool>), findsNothing);
  });

  testWidgets('Alternate shows the other photo and wording', (t) async {
    await open(t, 'somewhere-beautiful');
    StampView hero() => t.widget(find.byType(StampView));
    expect(hero().design.topRight, 'ISSUE NO. 024');
    await t.tap(find.text('Alternate'));
    await t.pumpAndSettle();
    expect(hero().design.caption, 'SUNLIT STREETS');
    expect(hero().design.topRight, 'EDITION II');
    expect((hero().photo! as AssetImage).assetName, endsWith('pastel_street.jpg'));
  });

  testWidgets('the bookmark saves and removes a favourite', (t) async {
    await open(t, 'golden-hour');
    await t.tap(find.bySemanticsLabel('Add to favourites'));
    await t.pump();
    expect(find.text('Saved to favourites'), findsOneWidget);
    expect(container(t).read(favouriteTemplatesProvider), {'golden-hour'});
    await t.tap(find.bySemanticsLabel('Remove from favourites'));
    await t.pump();
    expect(container(t).read(favouriteTemplatesProvider), isEmpty);
    await t.pumpAndSettle(const Duration(seconds: 3));
  });

  testWidgets('a suggestion replaces the design in place, and is never the current one', (t) async {
    final router = await open(t, 'somewhere-beautiful');
    for (final name in ['Sunday Memories', 'Golden Hour', 'Somewhere New']) {
      expect(find.text(name), findsOneWidget);
    }
    await t.tap(find.text('Golden Hour'));
    await t.pumpAndSettle();
    expect(find.text('ARTISTIC COLLECTION'), findsOneWidget);
    expect(find.text('Golden Hour'), findsOneWidget);
    await t.tap(find.bySemanticsLabel('Back'));
    await t.pumpAndSettle();
    expect(path(router), '/explore');
  });

  for (final (size, scale) in [(const Size(390, 884), 1.0), (const Size(360, 640), 1.3)]) {
    testWidgets('fits at $size with text ×$scale', (t) async {
      await open(t, 'somewhere-beautiful', size: size, scale: scale);
      expect(t.takeException(), isNull);
      for (var i = 0; i < 3; i++) {
        await t.drag(find.byType(Scrollable).first, const Offset(0, -500));
        await t.pumpAndSettle();
        expect(t.takeException(), isNull);
      }
      await t.tap(find.text('Unlock Premium'));
      await t.pumpAndSettle();
      expect(t.takeException(), isNull);
    });
  }
}

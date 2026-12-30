import 'package:flutter/material.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:postmark/premium/plans.dart';

import '../support/harness.dart';

void main() {
  Future<GoRouter> open(
    WidgetTester t, {
    Size size = const Size(390, 884),
    double scale = 1,
    List<Override> overrides = const [],
  }) async {
    final router = await pumpApp(t, initial: '/settings', size: size, textScale: scale, overrides: overrides);
    router.push('/premium');
    await t.pumpAndSettle();
    return router;
  }

  Future<void> choose(WidgetTester t, String plan) async {
    await t.ensureVisible(find.text(plan));
    await t.tap(find.text(plan));
    await t.pumpAndSettle();
  }

  testWidgets('plans show Yearly, Monthly, Weekly with "— / wk" before prices load', (t) async {
    await open(t);
    final tops = [for (final plan in ['Yearly', 'Monthly', 'Weekly']) t.getTopLeft(find.text(plan)).dy];
    expect(tops, [...tops]..sort());
    for (final price in ['— / yr', '— / mo', '— / wk']) {
      expect(find.text(price), findsOneWidget);
    }
    expect(find.text('Best Value'), findsOneWidget);
    expect(find.text('Lifetime'), findsNothing);
  });

  testWidgets('the headline breaks where the mockup breaks it', (t) async {
    await open(t);
    expect(find.text('Make every\nmemory extraordinary.'), findsOneWidget);
    expect(t.getSize(find.textContaining('extraordinary')).height, 72);
  });

  testWidgets('prices are the store\'s own words', (t) async {
    await open(t, overrides: [
      planPricesProvider.overrideWithValue(const {PremiumPlan.weekly: '₹99.00'}),
    ]);
    expect(find.text('₹99.00 / wk'), findsOneWidget);
    expect(find.text('— / yr'), findsOneWidget);
  });

  testWidgets('each plan shows its own billing note', (t) async {
    await open(t);
    String note(String word) => 'Recurring $word billing via Google Play. Cancel anytime.';
    expect(find.text(note('annual')), findsOneWidget);
    await choose(t, 'Monthly');
    expect(find.text(note('monthly')), findsOneWidget);
    await choose(t, 'Weekly');
    expect(find.text(note('weekly')), findsOneWidget);
    expect(find.text(note('annual')), findsNothing);
    await t.tap(find.text('Continue'));
    await t.pump();
    expect(find.text('Opening Google Play Billing (Weekly)'), findsOneWidget);
  });

  testWidgets('both restore buttons check for purchases', (t) async {
    await open(t);
    for (final label in ['Restore', 'Restore Purchases']) {
      await t.tap(find.text(label));
      await t.pump();
      expect(find.text('Checking Google Play purchases...'), findsOneWidget);
      await t.pump(const Duration(seconds: 3));
    }
  });

  testWidgets('Close returns to where the user was', (t) async {
    final router = await open(t);
    await t.tap(find.bySemanticsLabel('Close Premium'));
    await t.pumpAndSettle();
    expect(router.state.uri.path, '/settings');
  });

  testWidgets('premium fits a small phone with large text', (t) async {
    await open(t, size: const Size(360, 640), scale: 1.3);
    await t.ensureVisible(find.text('Weekly'));
    await t.pumpAndSettle();
    expect(t.takeException(), isNull);
    expect(t.getRect(find.text('Weekly')).bottom, lessThan(t.getRect(find.text('Continue')).top));
  });
}

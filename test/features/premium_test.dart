import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:postmark/premium/plans.dart';
import 'package:postmark/premium/store_gateway.dart';

import '../support/fake_store.dart';
import '../support/harness.dart';

void main() {
  late FakeStore store;
  setUp(() => store = FakeStore());

  Future<GoRouter> open(
    WidgetTester t, {
    Size size = const Size(390, 884),
    double scale = 1,
    List<Override> overrides = const [],
  }) async {
    final router = await pumpApp(t, initial: '/settings', size: size, textScale: scale, overrides: [
      testStoreProvider.overrideWithValue(store),
      ...overrides,
    ]);
    router.push('/premium');
    await t.pumpAndSettle();
    return router;
  }

  Future<void> toastGone(WidgetTester t) async {
    // A new message appears first, then goes.
    await t.pump();
    await t.pump(const Duration(seconds: 3));
    await t.pump();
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

  testWidgets('the benefits name only what Premium adds: the fonts are free', (t) async {
    await open(t);
    expect(find.text('Custom sizes & layouts.'), findsOneWidget);
    expect(find.textContaining('typography'), findsNothing);
  });

  for (final (language, note) in [('de', 'Eigene Größen & Layouts.'), ('ru', 'Свои размеры и макеты.')]) {
    testWidgets('the benefits fit in $language, also in large text on a small phone', (t) async {
      for (final (size, scale) in [(const Size(390, 884), 1.0), (const Size(320, 568), 2.0)]) {
        final router = await pumpApp(t, initial: '/settings', size: size, textScale: scale, language: language, overrides: [
          testStoreProvider.overrideWithValue(store),
        ]);
        router.push('/premium');
        await t.pumpAndSettle();
        await t.ensureVisible(find.text(note));
        final paragraph = t.renderObject<RenderParagraph>(
          find.descendant(of: find.text(note), matching: find.byType(RichText)),
        );
        expect(paragraph.didExceedMaxLines, isFalse);
        expect(t.takeException(), isNull);
      }
    });
  }

  testWidgets('prices are the store\'s own words', (t) async {
    store.prices = {PremiumPlan.weekly: '₹99.00'};
    await open(t);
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
    expect(store.bought, [(PremiumPlan.weekly, null)]);
    await toastGone(t);
  });

  testWidgets('both restore buttons check for purchases; with nothing they say so', (t) async {
    await open(t);
    for (final label in ['Restore', 'Restore Purchases']) {
      store.gate = Completer();
      await t.tap(find.text(label));
      await t.pump();
      expect(find.text('Checking Google Play purchases...'), findsOneWidget);
      store.gate!.complete();
      await t.pump();
      await t.pump();
      expect(find.text('No purchases found'), findsOneWidget);
      await toastGone(t);
    }
  });

  testWidgets('a purchase thanks the user and returns to where they were', (t) async {
    final router = await open(t);
    await t.tap(find.text('Continue'));
    await t.pump();
    store.report(PremiumPlan.yearly, StorePurchaseStatus.purchased);
    await t.pumpAndSettle();
    expect(router.state.uri.path, '/settings');
    expect(find.text('Welcome to POSTMARK Premium'), findsOneWidget);
    await toastGone(t);
  });

  testWidgets('restoring a plan returns too', (t) async {
    final router = await open(t);
    store.owned = [const StorePurchase(plan: PremiumPlan.monthly, status: StorePurchaseStatus.purchased, raw: 0)];
    await t.tap(find.text('Restore'));
    await t.pumpAndSettle();
    expect(router.state.uri.path, '/settings');
    expect(find.text('Your Premium is active'), findsOneWidget);
    await toastGone(t);
  });

  testWidgets('with a plan it is marked and chosen; it can be switched and the screen stays', (t) async {
    store.owned = [const StorePurchase(plan: PremiumPlan.weekly, status: StorePurchaseStatus.purchased, raw: 0)];
    final router = await open(t);
    expect(find.text('Current plan'), findsOneWidget);
    expect(find.text('Recurring weekly billing via Google Play. Cancel anytime.'), findsOneWidget);
    await t.tap(find.text('Continue'));
    await t.pump();
    await t.pump();
    expect(find.text('This is already your plan'), findsOneWidget);
    expect(store.bought, isEmpty);
    await toastGone(t);
    await choose(t, 'Monthly');
    await t.tap(find.text('Continue'));
    await t.pump();
    expect(store.bought, [(PremiumPlan.monthly, PremiumPlan.weekly)]);
    store.report(PremiumPlan.monthly, StorePurchaseStatus.purchased);
    await t.pumpAndSettle();
    expect(find.text('Your plan is now Monthly'), findsOneWidget);
    expect(router.state.uri.path, '/premium');
    await toastGone(t);
  });

  testWidgets('pending, failed and unreachable are explained; cancelled is not', (t) async {
    await open(t);
    Future<void> after(PremiumPlan? plan, StorePurchaseStatus status, String? message) async {
      await t.tap(find.text('Continue'));
      await toastGone(t);
      store.report(plan, status);
      await t.pump();
      await t.pump();
      expect(find.byKey(const Key('toast')), message == null ? findsNothing : findsOneWidget);
      if (message != null) expect(find.text(message), findsOneWidget);
      await toastGone(t);
    }

    await after(null, StorePurchaseStatus.cancelled, null);
    await after(null, StorePurchaseStatus.failed, 'The purchase did not go through. You can try again.');
    store.offline = true;
    await t.tap(find.text('Continue'));
    await t.pump();
    await t.pump();
    expect(find.text('Google Play is not available right now. Please try again later.'), findsOneWidget);
    await toastGone(t);
    store.offline = false;
    await after(PremiumPlan.yearly, StorePurchaseStatus.pending,
        'Your payment is pending. Premium unlocks when it arrives.');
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

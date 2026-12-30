import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:postmark/core/config.dart';
import 'package:postmark/premium/plans.dart';
import 'package:postmark/premium/premium_controller.dart';
import 'package:postmark/premium/review_access.dart';
import 'package:postmark/premium/store_gateway.dart';

import '../support/fake_store.dart';
import '../support/harness.dart';
import '../support/memory_settings.dart';

void main() {
  // Made up for the tests; the app's own code is another one.
  final hash = '${sha256.convert(utf8.encode('TESTCODE23456789'))}';
  late FakeStore store;
  late MemorySettings settings;

  setUp(() {
    store = FakeStore();
    settings = MemorySettings();
  });

  /// Opens the app, again with the same settings after a restart.
  Future<GoRouter> open(WidgetTester t, {Size size = const Size(390, 884), double scale = 1}) async {
    settings = MemorySettings()
      ..reviewAccess = settings.reviewAccess
      ..premium = settings.premium;
    final router = await pumpApp(t, initial: '/settings', size: size, textScale: scale, settings: settings, overrides: [
      testStoreProvider.overrideWithValue(store),
      reviewCodeHashProvider.overrideWithValue(hash),
    ]);
    router.push('/premium');
    await t.pumpAndSettle();
    return router;
  }

  ProviderContainer app(WidgetTester t) => ProviderScope.containerOf(t.element(find.byType(Scaffold).last));
  bool premium(WidgetTester t) => app(t).read(isPremiumProvider);
  Future<void> tap(WidgetTester t, Finder f) async {
    await t.ensureVisible(f);
    await t.pumpAndSettle();
    await t.tap(f);
    await t.pumpAndSettle();
  }

  Future<void> enter(WidgetTester t, String code) async {
    await tap(t, find.text('Have a code?'));
    await t.enterText(find.byType(TextField), code);
    await tap(t, find.text('Apply'));
  }

  Future<void> toastGone(WidgetTester t) => t.pump(const Duration(seconds: 3));
  const on = 'Premium is on (review access)';
  const wrong = 'This code is not right. Check it and try again.';

  for (final code in ['TESTCODE23456789', 'test-code-2345-6789', '  Test Code 2345–6789 ']) {
    testWidgets('"$code" opens Premium, also offline and after a restart', (t) async {
      store.offline = true;
      await open(t);
      expect(premium(t), isFalse);
      await enter(t, code);
      expect(premium(t), isTrue);
      expect(find.byType(TextField), findsNothing);
      expect(find.text(on), findsWidgets);
      expect(find.text('Have a code?'), findsNothing);
      await toastGone(t);
      await open(t);
      expect(premium(t), isTrue);
      expect(find.text(on), findsOneWidget);
    });
  }

  testWidgets('a wrong code says so and opens nothing', (t) async {
    await open(t);
    for (final code in ['', 'TESTCODE2345678', 'TESTCODE23456788', hash]) {
      await enter(t, code);
      expect(find.text(wrong), findsOneWidget, reason: code);
      expect(premium(t), isFalse);
      await t.enterText(find.byType(TextField), 'T');
      await t.pumpAndSettle();
      expect(find.text(wrong), findsNothing, reason: 'gone once the code is changed');
      await tap(t, find.bySemanticsLabel('Close').last);
    }
    expect(settings.reviewAccess, isFalse);
  });

  testWidgets('it can be turned off', (t) async {
    settings.reviewAccess = true;
    await open(t);
    expect(premium(t), isTrue);
    await tap(t, find.text('Turn off'));
    expect(premium(t), isFalse);
    expect(find.text(on), findsNothing);
    expect(find.text('Have a code?'), findsOneWidget);
    await toastGone(t);
  });

  testWidgets('it is no purchase: no plan is marked, and Restore finds nothing', (t) async {
    settings.reviewAccess = true;
    await open(t);
    expect(find.text('Current plan'), findsNothing);
    expect(app(t).read(premiumProvider).isPremium, isFalse);
    expect(settings.premium, isNull);
    await t.tap(find.text('Restore'));
    await t.pump();
    await t.pump();
    expect(find.text('No purchases found'), findsOneWidget);
    await toastGone(t);
    await t.tap(find.text('Continue'));
    await t.pump();
    expect(store.bought, [(PremiumPlan.yearly, null)]);
    await toastGone(t);
  });

  testWidgets('a subscription stays when review access is turned off', (t) async {
    store.owned = [const StorePurchase(plan: PremiumPlan.weekly, status: StorePurchaseStatus.purchased, raw: 0)];
    settings.reviewAccess = true;
    await open(t);
    expect(find.text('Current plan'), findsOneWidget);
    await tap(t, find.text('Turn off'));
    expect(premium(t), isTrue);
    expect(app(t).read(premiumProvider).activePlan, PremiumPlan.weekly);
    await toastGone(t);
  });

  testWidgets('the plans and the button stay where they were', (t) async {
    await open(t);
    final link = t.getRect(find.text('Have a code?'));
    expect(link.top, greaterThan(t.getRect(find.text('Weekly')).bottom));
    expect(t.getTopLeft(find.text('Restore Purchases')).dy, t.getTopLeft(find.text('Privacy Policy')).dy);
  });

  testWidgets('fits a small phone with large text', (t) async {
    settings.reviewAccess = true;
    await open(t, size: const Size(360, 640), scale: 1.3);
    await tap(t, find.text('Turn off'));
    await toastGone(t);
    await enter(t, 'x');
    expect(t.takeException(), isNull);
  });

  test('the app holds only the fingerprint of its code', () {
    expect(reviewCodeHash, matches(RegExp(r'^[0-9a-f]{64}$')));
  });
}

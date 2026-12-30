import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:postmark/features/onboarding/onboarding_screen.dart';

import '../support/harness.dart';

void main() {
  String path(GoRouter r) => r.state.uri.path;
  Future<void> splash(WidgetTester t) async {
    await t.pump(const Duration(milliseconds: 2850));
    await t.pumpAndSettle();
  }

  testWidgets('first launch goes to onboarding, later launches to home', (t) async {
    var router = await pumpApp(t, initial: '/splash');
    await t.pump(const Duration(milliseconds: 2700));
    expect(path(router), '/splash');
    await splash(t);
    expect(path(router), '/onboarding');

    router = await pumpApp(t, initial: '/splash', overrides: [
      onboardingDoneProvider.overrideWithBuild((_, _) => true),
    ]);
    await splash(t);
    expect(path(router), '/home');
  });

  testWidgets('reduced motion shortens the splash', (t) async {
    t.platformDispatcher.accessibilityFeaturesTestValue = const FakeAccessibilityFeatures(disableAnimations: true);
    addTearDown(t.platformDispatcher.clearAccessibilityFeaturesTestValue);
    final router = await pumpApp(t, initial: '/splash');
    await t.pump(const Duration(milliseconds: 1250));
    await t.pumpAndSettle();
    expect(path(router), '/onboarding');
  });

  testWidgets('Skip on page 1 opens Home and is remembered', (t) async {
    final router = await pumpApp(t, initial: '/onboarding');
    await t.pumpAndSettle();
    await t.tap(find.text('Skip'));
    await t.pumpAndSettle();
    expect(path(router), '/home');
    router.go('/splash');
    await t.pump();
    await splash(t);
    expect(path(router), '/home');
  });

  testWidgets('Continue twice then Get Started opens Home', (t) async {
    final router = await pumpApp(t, initial: '/onboarding');
    await t.pumpAndSettle();
    expect(find.bySemanticsLabel('Back'), findsNothing);
    for (final title in ['Little moments.\nBeautifully collected.', 'Your memories,\nalways yours.']) {
      await t.tap(find.text('Continue'));
      await t.pumpAndSettle();
      expect(find.text(title), findsOneWidget);
    }
    await t.tap(find.text('Get Started'));
    await t.pumpAndSettle();
    expect(path(router), '/home');
  });

  testWidgets('swipe, back arrow and Android back move between pages', (t) async {
    await pumpApp(t, initial: '/onboarding');
    await t.pumpAndSettle();
    final first = find.text('Your photos,\nreimagined as stamps.'), second = find.text('Little moments.\nBeautifully collected.');
    await t.fling(find.byType(PageView), const Offset(-300, 0), 1000);
    await t.pumpAndSettle();
    expect(second, findsOneWidget);
    await t.tap(find.bySemanticsLabel('Back'));
    await t.pumpAndSettle();
    expect(first, findsOneWidget);
    await t.tap(find.text('Continue'));
    await t.pumpAndSettle();
    await t.binding.handlePopRoute();
    await t.pumpAndSettle();
    expect(first, findsOneWidget);
  });

  for (final (size, scale) in [(const Size(390, 884), 1.0), (const Size(360, 640), 1.3)]) {
    testWidgets('fits at $size with text ×$scale', (t) async {
      await pumpApp(t, initial: '/splash', size: size, textScale: scale);
      await t.pump(const Duration(milliseconds: 2500));
      expect(t.takeException(), isNull);
      await splash(t);
      for (var page = 0; page < 3; page++) {
        expect(t.takeException(), isNull, reason: 'page $page');
        if (page < 2) await t.tap(find.text('Continue'));
        await t.pumpAndSettle();
      }
    });
  }
}

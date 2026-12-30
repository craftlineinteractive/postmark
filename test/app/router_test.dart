import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:postmark/core/widgets/pm_nav_bar.dart';

import '../support/harness.dart';

void main() {
  Finder tab(String label) => find.descendant(of: find.byType(PmNavBar), matching: find.text(label));
  PmTab? current(WidgetTester t) => t.widget<PmNavBar>(find.byType(PmNavBar)).current;

  testWidgets('each tab lands on its own screen', (t) async {
    final router = await pumpApp(t, initial: '/home');
    for (final (label, path, pmTab) in [
      ('Explore', '/explore', PmTab.explore),
      ('Collection', '/collections', PmTab.collection),
      ('Settings', '/settings', PmTab.settings),
      ('Home', '/home', PmTab.home),
    ]) {
      await t.tap(tab(label));
      await t.pumpAndSettle();
      expect(router.state.uri.path, path);
      expect(current(t), pmTab);
    }
  });

  testWidgets('every route opens', (t) async {
    for (final path in [
      '/splash', '/onboarding', '/home', '/explore', '/templates/golden-hour', //
      '/create/photo', '/create/camera', '/create/review', '/create/format', '/create/editor', '/create/save',
      '/collections', '/collections/new', '/collections/unsorted', '/stamps/x', '/settings', '/backup', '/premium',
    ]) {
      final router = await pumpApp(t, initial: path);
      expect(router.state.uri.path, path);
      expect(t.takeException(), isNull, reason: path);
      await t.pumpWidget(const SizedBox());
    }
  });

  testWidgets('the nav bar shows on tab, album and stamp screens only', (t) async {
    for (final (path, shown) in [
      ('/home', true),
      ('/collections/unsorted', true),
      ('/stamps/x', true),
      ('/collections/new', false),
      ('/templates/golden-hour', false),
      ('/create/photo', false),
      ('/premium', false),
      ('/backup', false),
    ]) {
      await pumpApp(t, initial: path);
      expect(find.byType(PmNavBar), shown ? findsOneWidget : findsNothing, reason: path);
      await t.pumpWidget(const SizedBox());
    }
  });

  testWidgets('Create opens over the tab and back returns to it', (t) async {
    final router = await pumpApp(t, initial: '/explore');
    await t.tap(tab('Create'));
    await t.pumpAndSettle();
    expect(router.state.uri.path, '/create/photo');
    await t.binding.handlePopRoute();
    await t.pumpAndSettle();
    expect(router.state.uri.path, '/explore');
  });

  testWidgets('back walks up the album, then to Home', (t) async {
    final router = await pumpApp(t, initial: '/collections');
    router.push('/collections/unsorted');
    await t.pumpAndSettle();
    router.push('/stamps/x');
    await t.pumpAndSettle();
    expect(current(t), PmTab.collection);
    for (final path in ['/collections/unsorted', '/collections', '/home']) {
      expect(await t.binding.handlePopRoute(), isTrue);
      await t.pumpAndSettle();
      expect(router.state.uri.path, path);
    }
  });

  testWidgets('Android is told to hand back presses to the app, except on Home', (t) async {
    bool? handled;
    t.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
      if (call.method == 'SystemNavigator.setFrameworkHandlesBack') handled = call.arguments as bool;
      return null;
    });
    addTearDown(() => t.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.platform, null));
    t.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    final router = await pumpApp(t, initial: '/home');
    Future<void> visit(String label, bool expected) async {
      await t.tap(tab(label));
      await t.pumpAndSettle();
      expect(handled, expected, reason: label);
    }

    await visit('Collection', true);
    router.push('/collections/unsorted');
    await t.pumpAndSettle();
    expect(handled, isTrue);
    await t.binding.handlePopRoute();
    await t.pumpAndSettle();
    expect(handled, isTrue, reason: 'back on the first page of a tab');
    await visit('Explore', true);
    await visit('Home', false);
  });
}

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:postmark/data/settings_store.dart';
import 'package:postmark/features/create/stamp_draft.dart';
import 'package:postmark/features/explore/template_query.dart';
import 'package:postmark/premium/plans.dart';
import 'package:postmark/premium/store_gateway.dart';
import 'package:postmark/stamp/stamp_design.dart';
import 'package:postmark/stamp/template_catalog.dart';

import '../support/fake_store.dart';
import '../support/fixtures.dart';
import '../support/harness.dart';
import '../support/sample_share.dart';

void main() {
  late FakeStore store;
  setUp(() => store = FakeStore());

  Future<GoRouter> open(WidgetTester t, String at, {SampleShare? phone, MemoryData? data}) async {
    final router = await pumpApp(t, initial: at, overrides: [
      testStoreProvider.overrideWithValue(store),
      if (phone != null) testShareProvider.overrideWithValue(phone),
      if (data != null) memoryDataProvider.overrideWithValue(data),
    ]);
    await t.pumpAndSettle();
    return router;
  }

  ProviderContainer app(WidgetTester t) => ProviderScope.containerOf(t.element(find.byType(Scaffold).last));
  StampDesign design(WidgetTester t) => app(t).read(stampDraftProvider).design;

  Future<void> tap(WidgetTester t, Finder f) async {
    await t.ensureVisible(f);
    await t.pumpAndSettle();
    await t.tap(f);
    await t.pumpAndSettle();
  }

  /// From the Premium screen, through the store and back.
  Future<void> pay(WidgetTester t, GoRouter router) async {
    expect(router.state.uri.path, '/premium');
    await t.tap(find.text('Continue'));
    await t.pump();
    store.report(PremiumPlan.yearly, StorePurchaseStatus.purchased);
    await t.pumpAndSettle();
    await t.pump(const Duration(seconds: 3));
    await t.pumpAndSettle();
  }

  testWidgets('buying from a locked item returns there and applies it', (t) async {
    final router = await open(t, '/create/editor');
    await tap(t, find.text('Frame'));
    await tap(t, find.text('Ornate'));
    await pay(t, router);
    expect(router.state.uri.path, '/create/editor');
    expect(design(t).frame, FrameStyle.ornate);
  });

  testWidgets('leaving Premium without buying changes nothing', (t) async {
    final router = await open(t, '/create/editor');
    final before = design(t);
    await tap(t, find.text('Frame'));
    await tap(t, find.text('Ornate'));
    router.pop();
    await t.pumpAndSettle();
    expect(design(t), before);
  });

  testWidgets('a locked style in New Stamp is applied after buying', (t) async {
    final router = await open(t, '/create/review');
    final locked = templateCatalog.where((x) => x.premium).firstWhere((x) => find.text(x.name).evaluate().isNotEmpty);
    await tap(t, find.text(locked.name));
    await pay(t, router);
    expect(router.state.uri.path, '/create/review');
    expect(design(t).templateId, locked.id);
  });

  testWidgets('Custom size opens after buying', (t) async {
    final router = await open(t, '/create/format');
    await tap(t, find.text('Custom size'));
    await pay(t, router);
    expect(find.byType(TextField), findsNWidgets(2));
  });

  testWidgets('"Unlock & Use This Template" goes on with it after buying', (t) async {
    final locked = templateCatalog.firstWhere((x) => x.premium);
    final router = await open(t, '/templates/${locked.id}');
    await tap(t, find.text('Unlock Premium'));
    await tap(t, find.text('Unlock & Use This Template'));
    await pay(t, router);
    expect(router.state.uri.path, '/create/photo');
    expect(app(t).read(nextTemplateProvider), locked.id);
  });

  testWidgets('expired: a stamp with an Ornate frame opens, edits and exports at 1080 with the frame kept', (t) async {
    final data = MemoryData.empty();
    final stamp = await data.stamps.create(
      name: 'Kept',
      date: DateTime(2026, 5),
      design: const StampDesign(frame: FrameStyle.ornate, showBotanical: true),
    );
    final phone = SampleShare();
    final router = await open(t, '/stamps/${stamp.id}', phone: phone, data: data);
    await tap(t, find.text('Save'));
    expect(phone.rendered.single.design.frame, FrameStyle.ornate);
    expect((phone.rendered.single.hiRes, phone.rendered.single.label == null), (false, false));
    await t.pump(const Duration(seconds: 3));
    await tap(t, find.text('Edit'));
    expect(router.state.uri.path, '/create/editor');
    await tap(t, find.text('Border'));
    await tap(t, find.text('Straight'));
    expect((design(t).frame, design(t).showBotanical), (FrameStyle.ornate, true));
  });

  testWidgets('expired: the premium template chosen before is not used for the next stamp', (t) async {
    final locked = templateCatalog.firstWhere((x) => x.premium);
    store.owned = [const StorePurchase(plan: PremiumPlan.weekly, status: StorePurchaseStatus.purchased, raw: 0)];
    await open(t, '/home');
    app(t).read(selectedTemplateProvider.notifier).select(locked.id);
    expect(app(t).read(nextTemplateProvider), locked.id);
    store.owned = [];
    returnToApp(t);
    await t.pumpAndSettle();
    expect(app(t).read(nextTemplateProvider), isNull);
    expect(app(t).read(settingsProvider).premium, isNull);
  });
}

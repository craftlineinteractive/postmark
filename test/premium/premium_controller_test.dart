import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:postmark/core/clock.dart';
import 'package:postmark/data/settings_store.dart';
import 'package:postmark/premium/plans.dart';
import 'package:postmark/premium/premium_controller.dart';
import 'package:postmark/premium/store_gateway.dart';

import '../support/fake_store.dart';
import '../support/memory_settings.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late FakeStore store;
  late MemorySettings settings;
  late DateTime now;
  late ProviderContainer app;

  setUp(() {
    store = FakeStore();
    settings = MemorySettings();
    now = DateTime.utc(2026, 12, 1);
  });

  Future<void> settle() => Future<void>.delayed(Duration.zero).then((_) => Future<void>.delayed(Duration.zero));

  /// Opens the app; the last answer stays from the time before.
  Future<void> launch() async {
    settings = MemorySettings()..premium = settings.premium;
    final opened = app = ProviderContainer(overrides: [
      settingsProvider.overrideWith((_) => settings),
      storeGatewayProvider.overrideWithValue(store),
      clockProvider.overrideWithValue(() => now),
    ]);
    addTearDown(opened.dispose);
    opened.listen(premiumProvider, (_, _) {});
    await settle();
  }

  PremiumState state() => app.read(premiumProvider);
  PremiumController controller() => app.read(premiumProvider.notifier);
  PremiumNotice? notice() => state().event?.notice;
  StorePurchase owns(PremiumPlan plan, [StorePurchaseStatus status = StorePurchaseStatus.purchased]) =>
      StorePurchase(plan: plan, status: status, raw: plan);

  test('nothing bought: locked, and prices are the store\'s words', () async {
    store.prices = {PremiumPlan.weekly: '₹99.00'};
    await launch();
    expect((state().isPremium, state().activePlan, state().pending), (false, null, false));
    expect(state().prices, {PremiumPlan.weekly: '₹99.00'});
    expect(notice(), isNull);
  });

  test('purchased unlocks and completes the purchase', () async {
    await launch();
    await controller().buy(PremiumPlan.monthly);
    expect(store.bought, [(PremiumPlan.monthly, null)]);
    expect((state().busy, state().isPremium), (true, false));
    store.report(PremiumPlan.monthly, StorePurchaseStatus.purchased);
    await settle();
    expect((state().busy, state().isPremium, state().activePlan), (false, true, PremiumPlan.monthly));
    expect(notice(), PremiumNotice.welcome);
    expect(store.completed.map((p) => p.plan), contains(PremiumPlan.monthly));
  });

  test('a purchase made while the app was closed is unlocked and completed at launch', () async {
    store.owned = [owns(PremiumPlan.yearly)];
    await launch();
    expect(state().isPremium, isTrue);
    expect(store.completed.single.plan, PremiumPlan.yearly);
  });

  test('pending does not unlock; it unlocks when it later turns purchased', () async {
    await launch();
    await controller().buy(PremiumPlan.weekly);
    store.report(PremiumPlan.weekly, StorePurchaseStatus.pending);
    await settle();
    expect((state().isPremium, state().pending, state().busy), (false, true, false));
    expect(notice(), PremiumNotice.pending);
    expect(store.completed, isEmpty);

    // Asking again does not start a second payment.
    await controller().buy(PremiumPlan.weekly);
    expect(store.bought, hasLength(1));

    store.report(PremiumPlan.weekly, StorePurchaseStatus.purchased);
    await settle();
    expect((state().isPremium, state().pending), (true, false));
    expect(store.completed, isNotEmpty);
  });

  test('cancelled shows nothing; failed shows a message', () async {
    await launch();
    await controller().buy(PremiumPlan.weekly);
    store.report(null, StorePurchaseStatus.cancelled);
    await settle();
    expect((state().busy, notice()), (false, null));
    await controller().buy(PremiumPlan.weekly);
    store.report(null, StorePurchaseStatus.failed);
    await settle();
    expect((state().busy, notice(), state().isPremium), (false, PremiumNotice.failed, false));
  });

  test('store says no active plan → locked', () async {
    store.owned = [owns(PremiumPlan.yearly)];
    await launch();
    expect(state().isPremium, isTrue);
    store.owned = [];
    await controller().refresh();
    expect((state().isPremium, state().activePlan), (false, null));
    store.offline = true;
    await launch();
    expect(state().isPremium, isFalse);
  });

  test('store unreachable: still premium at 6 days 23 h, locked after 7 days', () async {
    store.owned = [owns(PremiumPlan.yearly)];
    await launch();
    store.offline = true;
    now = now.add(const Duration(days: 6, hours: 23));
    await launch();
    expect((state().isPremium, state().activePlan), (true, PremiumPlan.yearly));
    now = now.add(const Duration(hours: 1));
    await launch();
    expect(state().isPremium, isFalse);
    // And back as soon as the store answers.
    store.offline = false;
    await controller().refresh();
    expect(state().isPremium, isTrue);
  });

  test('premium from the last answer is there at once, before the store answers', () async {
    store.owned = [owns(PremiumPlan.yearly)];
    await launch();
    store.gate = Completer();
    await launch();
    expect(state().isPremium, isTrue);
    store.gate!.complete();
    await settle();
  });

  test('clock moved backwards does not extend the 7 days', () async {
    store.owned = [owns(PremiumPlan.yearly)];
    await launch();
    store.offline = true;
    now = now.add(const Duration(days: 5));
    await launch();
    now = now.subtract(const Duration(days: 5));
    await launch();
    expect(state().isPremium, isTrue);
    now = now.add(const Duration(days: 1, hours: 23));
    await launch();
    expect(state().isPremium, isTrue);
    now = now.add(const Duration(hours: 1));
    await launch();
    expect(state().isPremium, isFalse);
  });

  test('choosing the active plan again does not buy; a different plan replaces it', () async {
    store.owned = [owns(PremiumPlan.weekly)];
    await launch();
    await controller().buy(PremiumPlan.weekly);
    expect(store.bought, isEmpty);
    expect((notice(), state().busy), (PremiumNotice.alreadyYours, false));
    await controller().buy(PremiumPlan.yearly);
    expect(store.bought, [(PremiumPlan.yearly, PremiumPlan.weekly)]);
    store.report(PremiumPlan.yearly, StorePurchaseStatus.purchased);
    await settle();
    expect((state().activePlan, notice()), (PremiumPlan.yearly, PremiumNotice.changed));
  });

  test('a plan bought on another phone since the last check is not paid for twice', () async {
    await launch();
    store.owned = [owns(PremiumPlan.yearly)];
    await controller().buy(PremiumPlan.yearly);
    expect(store.bought, isEmpty);
    expect(state().isPremium, isTrue);
  });

  test('buying while the store cannot be reached says so and can be tried again', () async {
    store.offline = true;
    await launch();
    await controller().buy(PremiumPlan.yearly);
    expect((notice(), state().busy), (PremiumNotice.unavailable, false));
    store.offline = false;
    await controller().buy(PremiumPlan.yearly);
    expect(store.bought, hasLength(1));
  });

  test('two quick taps on Continue buy once', () async {
    await launch();
    await Future.wait([controller().buy(PremiumPlan.yearly), controller().buy(PremiumPlan.yearly)]);
    expect(store.bought, hasLength(1));
  });

  test('Restore: found, nothing found, and store unreachable', () async {
    await launch();
    await controller().restore();
    expect(notice(), PremiumNotice.nothingToRestore);
    store.offline = true;
    await controller().restore();
    expect(notice(), PremiumNotice.unavailable);
    store
      ..offline = false
      ..owned = [owns(PremiumPlan.monthly)];
    await controller().restore();
    expect((notice(), state().isPremium), (PremiumNotice.restored, true));
  });

  test('an answer asked for before a purchase does not lock it again', () async {
    await launch();
    store.gate = Completer();
    final asked = controller().refresh();
    await settle();
    store.report(PremiumPlan.yearly, StorePurchaseStatus.purchased);
    await settle();
    store.gate!.complete();
    await asked;
    expect(state().isPremium, isTrue);
  });

  test('coming back to the app asks again and frees a stuck Continue', () async {
    await launch();
    await controller().buy(PremiumPlan.yearly);
    final before = store.asked;
    final binding = TestWidgetsFlutterBinding.instance;
    for (final s in [
      AppLifecycleState.inactive,
      AppLifecycleState.hidden,
      AppLifecycleState.paused,
      AppLifecycleState.hidden,
      AppLifecycleState.inactive,
      AppLifecycleState.resumed,
    ]) {
      binding.handleAppLifecycleStateChanged(s);
    }
    await settle();
    expect(store.asked, greaterThan(before));
    expect(state().busy, isFalse);
  });

  test('a purchase that cannot be completed yet stays unlocked and is tried again', () async {
    final failing = _FailsOnce();
    store = failing..owned = [owns(PremiumPlan.yearly)];
    await launch();
    expect(state().isPremium, isTrue);
    expect(failing.completed, isEmpty);
    await controller().refresh();
    expect(failing.completed, hasLength(1));
  });
}

class _FailsOnce extends FakeStore {
  var _failed = false;

  @override
  Future<void> complete(StorePurchase purchase) async {
    if (!_failed) {
      _failed = true;
      throw const StoreUnavailable();
    }
    await super.complete(purchase);
  }
}

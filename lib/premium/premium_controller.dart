import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/clock.dart';
import '../data/settings_store.dart';
import 'plans.dart';
import 'review_access.dart';
import 'store_gateway.dart';

/// Something to tell the user on the Premium screen.
enum PremiumNotice { welcome, changed, restored, nothingToRestore, pending, failed, unavailable, alreadyYours }

/// One telling of a [notice]. The same notice twice is two events.
class PremiumEvent {
  const PremiumEvent(this.notice);

  final PremiumNotice notice;
}

@immutable
class PremiumState {
  const PremiumState({
    this.activePlan,
    this.prices = const {},
    this.busy = false,
    this.pending = false,
    this.event,
  });

  /// The plan the user has; null without Premium.
  final PremiumPlan? activePlan;

  /// Empty until the store has answered.
  final Map<PremiumPlan, String> prices;

  /// The store's window is opening or open.
  final bool busy;

  /// Bought, but the payment has not arrived.
  final bool pending;
  final PremiumEvent? event;

  bool get isPremium => activePlan != null;

  PremiumState copyWith({
    PremiumPlan? Function()? activePlan,
    Map<PremiumPlan, String>? prices,
    bool? busy,
    bool? pending,
    PremiumEvent? event,
  }) =>
      PremiumState(
        activePlan: activePlan == null ? this.activePlan : activePlan(),
        prices: prices ?? this.prices,
        busy: busy ?? this.busy,
        pending: pending ?? this.pending,
        event: event ?? this.event,
      );
}

/// Knows whether the user has Premium. The store is asked at launch, on
/// return to the app and around each purchase. There is no server, so its
/// last good answer is trusted for [trust] while it cannot be reached.
class PremiumController extends Notifier<PremiumState> {
  static const trust = Duration(days: 7);

  StoreGateway get _store => ref.read(storeGatewayProvider);

  /// Counts what the store reported on its own, to notice answers that were
  /// asked for earlier and are out of date.
  int _news = 0;
  Future<bool>? _checking;

  @override
  PremiumState build() {
    final updates = ref.watch(storeGatewayProvider).updates.listen(
          _report,
          onError: (Object e) => debugPrint('store: $e'),
        );
    final lifecycle = AppLifecycleListener(onResume: () async {
      await refresh();
      // The store's window is closed, whatever came of it.
      if (ref.mounted) state = state.copyWith(busy: false);
    });
    ref.onDispose(() {
      updates.cancel();
      lifecycle.dispose();
    });
    unawaited(Future.microtask(() => ref.mounted ? refresh() : false));
    return PremiumState(activePlan: _remembered()?.plan);
  }

  /// The last good answer with its age now, or null when it is too old.
  PremiumRecord? _remembered() {
    final record = _aged();
    return record == null || record.age >= trust ? null : record;
  }

  /// Time counts from one look at the clock to the next, so that setting the
  /// clock back cannot win back days already used.
  PremiumRecord? _aged() {
    final record = ref.read(settingsProvider).premium;
    if (record == null) return null;
    final now = ref.read(clockProvider)();
    final passed = now.difference(record.seen);
    return (plan: record.plan, seen: now, age: record.age + (passed.isNegative ? Duration.zero : passed));
  }

  void _remember(PremiumPlan? plan) => ref.read(settingsProvider).premium =
      plan == null ? null : (plan: plan, seen: ref.read(clockProvider)(), age: Duration.zero);

  /// Asks the store what the user has. False if it did not answer.
  Future<bool> refresh() => _checking ??= _check().whenComplete(() => _checking = null);

  Future<bool> _check() async {
    while (true) {
      final news = _news;
      try {
        final found = await _store.activePurchases();
        if (!ref.mounted) return false;
        if (news != _news) continue;
        await _take(found);
      } on StoreUnavailable catch (e) {
        debugPrint('$e');
        if (!ref.mounted) return false;
        if (news != _news) continue;
        ref.read(settingsProvider).premium = _aged();
        state = state.copyWith(activePlan: () => _remembered()?.plan);
        return false;
      }
      if (ref.mounted && state.prices.length < PremiumPlan.values.length) unawaited(_loadPrices());
      return true;
    }
  }

  Future<void> _loadPrices() async {
    try {
      final products = await _store.products();
      if (ref.mounted) state = state.copyWith(prices: {for (final p in products) p.plan: p.price});
    } on StoreUnavailable catch (e) {
      debugPrint('$e');
    }
  }

  /// Everything the user has, as the store says it.
  Future<void> _take(List<StorePurchase> found) async {
    final bought = _bought(found);
    final plan = bought.firstOrNull?.plan;
    _remember(plan);
    state = state.copyWith(
      activePlan: () => plan,
      pending: found.any((p) => p.status == StorePurchaseStatus.pending),
    );
    await _complete(bought);
  }

  static List<StorePurchase> _bought(List<StorePurchase> all) =>
      [for (final p in all) if (p.plan != null && p.status == StorePurchaseStatus.purchased) p];

  Future<void> _complete(List<StorePurchase> bought) async {
    for (final purchase in bought) {
      try {
        await _store.complete(purchase);
      } on StoreUnavailable catch (e) {
        // Tried again at the next check.
        debugPrint('$e');
      }
    }
  }

  void _tell(PremiumNotice notice, {bool? busy}) =>
      state = state.copyWith(event: PremiumEvent(notice), busy: busy);

  /// What the store reports on its own.
  void _report(List<StorePurchase> purchases) {
    _news++;
    state = state.copyWith(busy: false);
    for (final purchase in purchases) {
      switch (purchase) {
        case StorePurchase(status: StorePurchaseStatus.purchased, :final plan?):
          final before = state.activePlan;
          _remember(plan);
          state = state.copyWith(activePlan: () => plan, pending: false);
          if (before != plan) _tell(before == null ? PremiumNotice.welcome : PremiumNotice.changed);
          unawaited(_complete([purchase]));
        case StorePurchase(status: StorePurchaseStatus.purchased):
          unawaited(refresh());
        case StorePurchase(status: StorePurchaseStatus.pending):
          state = state.copyWith(pending: true);
          _tell(PremiumNotice.pending);
        case StorePurchase(status: StorePurchaseStatus.failed):
          _tell(PremiumNotice.failed);
          unawaited(refresh());
        case StorePurchase(status: StorePurchaseStatus.cancelled):
      }
    }
  }

  /// Opens the store's window for [plan], in place of a plan already paid for.
  Future<void> buy(PremiumPlan plan) async {
    if (state.busy) return;
    state = state.copyWith(busy: true);
    try {
      // Fresh, so that nobody pays twice for what another phone has bought.
      final owned = await _store.activePurchases();
      if (!ref.mounted) return;
      await _take(owned);
      if (!ref.mounted) return;
      if (state.activePlan == plan) return _tell(PremiumNotice.alreadyYours, busy: false);
      if (state.pending) return _tell(PremiumNotice.pending, busy: false);
      await _store.buy(plan, replacing: _bought(owned).firstOrNull);
    } on StoreUnavailable catch (e) {
      debugPrint('$e');
      if (ref.mounted) _tell(PremiumNotice.unavailable, busy: false);
    }
  }

  Future<void> restore() async {
    final answered = await refresh();
    if (!ref.mounted) return;
    _tell(switch (state) {
      _ when !answered => PremiumNotice.unavailable,
      PremiumState(isPremium: true) => PremiumNotice.restored,
      PremiumState(pending: true) => PremiumNotice.pending,
      _ => PremiumNotice.nothingToRestore,
    });
  }
}

final premiumProvider = NotifierProvider<PremiumController, PremiumState>(PremiumController.new);

/// Bought, or opened with a review code.
final isPremiumProvider = Provider<bool>(
  (ref) => ref.watch(premiumProvider.select((p) => p.isPremium)) || ref.watch(reviewAccessProvider),
);

/// Prices as the store words them.
final planPricesProvider =
    Provider<Map<PremiumPlan, String>>((ref) => ref.watch(premiumProvider.select((p) => p.prices)));

import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:postmark/premium/plans.dart';
import 'package:postmark/premium/store_gateway.dart';

/// The shop used by a test. Nothing is on sale and nothing is bought at first.
final testStoreProvider = Provider<FakeStore>((_) => FakeStore());

class FakeStore implements StoreGateway {
  final _updates = StreamController<List<StorePurchase>>.broadcast();

  /// What Google Play says the user has. The newest is first.
  List<StorePurchase> owned = [];
  Map<PremiumPlan, String> prices = {};
  bool offline = false;

  /// Held back until completed, when set.
  Completer<void>? gate;
  final bought = <(PremiumPlan, PremiumPlan?)>[];
  final completed = <StorePurchase>[];
  int asked = 0;

  Future<void> _answer() async {
    // What was true when asked, as with the real store.
    final offline = this.offline;
    await gate?.future;
    if (offline) throw const StoreUnavailable();
  }

  /// The user pays, or not, in Google Play's own window.
  void report(PremiumPlan? plan, StorePurchaseStatus status) {
    final purchase = StorePurchase(plan: plan, status: status, raw: plan ?? status);
    if (status == StorePurchaseStatus.purchased || status == StorePurchaseStatus.pending) owned = [purchase];
    _updates.add([purchase]);
  }

  @override
  Stream<List<StorePurchase>> get updates => _updates.stream;

  @override
  Future<List<StoreProduct>> products() async {
    await _answer();
    return [for (final MapEntry(:key, :value) in prices.entries) StoreProduct(plan: key, price: value)];
  }

  @override
  Future<List<StorePurchase>> activePurchases() async {
    asked++;
    final now = [...owned];
    await _answer();
    return now;
  }

  @override
  Future<void> buy(PremiumPlan plan, {StorePurchase? replacing}) async {
    await _answer();
    bought.add((plan, replacing?.plan));
  }

  @override
  Future<void> complete(StorePurchase purchase) async => completed.add(purchase);
}

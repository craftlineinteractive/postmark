import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:in_app_purchase_android/billing_client_wrappers.dart' show BillingChoiceMode;
import 'package:in_app_purchase_android/in_app_purchase_android.dart';

import 'plans.dart';

@immutable
class StoreProduct {
  const StoreProduct({required this.plan, required this.price});

  final PremiumPlan plan;

  /// As the store words it, with its currency.
  final String price;
}

enum StorePurchaseStatus { pending, purchased, cancelled, failed }

@immutable
class StorePurchase {
  const StorePurchase({required this.plan, required this.status, required this.raw});

  /// Null when the store does not say: it names none for a closed window.
  final PremiumPlan? plan;
  final StorePurchaseStatus status;

  /// The store's own record, handed back to it when completing or replacing.
  final Object raw;
}

/// The store cannot be reached, or does not sell the plan yet.
class StoreUnavailable implements Exception {
  const StoreUnavailable([this.reason]);

  final Object? reason;

  @override
  String toString() => 'StoreUnavailable: $reason';
}

/// Where Premium is bought.
abstract interface class StoreGateway {
  /// How purchases go on, also those finished outside the app.
  Stream<List<StorePurchase>> get updates;

  /// The plans on sale. All methods throw [StoreUnavailable].
  Future<List<StoreProduct>> products();

  /// What the user has now, the newest first. Throws when the store does not
  /// answer; an empty list always means "nothing bought".
  Future<List<StorePurchase>> activePurchases();

  /// Opens the store's window. The result arrives in [updates].
  Future<void> buy(PremiumPlan plan, {StorePurchase? replacing});

  /// Tells the store the purchase was delivered. It refunds the ones that are
  /// not completed within three days.
  Future<void> complete(StorePurchase purchase);
}

typedef BasePlan = ({GooglePlayProductDetails details, String price});

/// Each plan without its special offers, at the price charged every period.
@visibleForTesting
Map<PremiumPlan, BasePlan> basePlans(Iterable<ProductDetails> products) {
  final found = <PremiumPlan, BasePlan>{};
  for (final details in products.whereType<GooglePlayProductDetails>()) {
    final plan = _plan(details.id);
    final index = details.subscriptionIndex;
    if (plan == null || index == null) continue;
    final offer = details.productDetails.subscriptionOfferDetails![index];
    final price = offer.pricingPhases.where((phase) => phase.priceAmountMicros > 0).lastOrNull;
    if (offer.offerId == null && price != null) found[plan] = (details: details, price: price.formattedPrice);
  }
  return found;
}

PremiumPlan? _plan(String productId) => PremiumPlan.values.where((plan) => plan.productId == productId).firstOrNull;

@visibleForTesting
StorePurchase storePurchase(PurchaseDetails details) => StorePurchase(
      plan: _plan(details.productID),
      status: switch (details.status) {
        PurchaseStatus.pending => StorePurchaseStatus.pending,
        PurchaseStatus.purchased || PurchaseStatus.restored => StorePurchaseStatus.purchased,
        PurchaseStatus.error => StorePurchaseStatus.failed,
        PurchaseStatus.canceled => StorePurchaseStatus.cancelled,
      },
      raw: details,
    );

/// Makes sure there is a connection, trying a lost one once more. The billing
/// package itself would go on trying without a pause, for as long as the app
/// runs, if it were asked anything without one.
@visibleForTesting
Future<void> connectStore({required Future<bool> Function() ready, required Future<void> Function() reconnect}) async {
  if (await ready()) return;
  await reconnect();
  if (await ready()) return;
  throw const StoreUnavailable('no connection');
}

/// Google Play. The three products are set up in the Play Console; until then
/// nothing is on sale.
class PlayStoreGateway implements StoreGateway {
  /// Without Google Play on the phone its connection may never answer.
  static const _patience = Duration(seconds: 15);

  InAppPurchase get _store => Platform.isAndroid ? InAppPurchase.instance : throw const StoreUnavailable('not Android');
  InAppPurchaseAndroidPlatformAddition get _play => _store.getPlatformAddition<InAppPurchaseAndroidPlatformAddition>();
  Map<PremiumPlan, BasePlan> _plans = const {};
  Future<void>? _connecting;

  Future<void> _connect() => _connecting ??= connectStore(
        ready: _store.isAvailable,
        // The package's one way to connect anew.
        reconnect: () => _play.setBillingChoice(BillingChoiceMode.playBillingOnly),
      ).whenComplete(() => _connecting = null);

  Future<T> _ask<T>(Future<T> Function() question) async {
    try {
      return await _connect().then((_) => question()).timeout(_patience);
    } on StoreUnavailable {
      rethrow;
    } on Exception catch (e) {
      throw StoreUnavailable(e);
    }
  }

  @override
  Stream<List<StorePurchase>> get updates => Platform.isAndroid
      ? _store.purchaseStream.map((all) => [for (final details in all) storePurchase(details)])
      : const Stream.empty();

  @override
  Future<List<StoreProduct>> products() => _ask(() async {
        final answer = await _store.queryProductDetails({for (final plan in PremiumPlan.values) plan.productId});
        if (answer.error case final error?) throw StoreUnavailable(error);
        _plans = basePlans(answer.productDetails);
        return [
          for (final MapEntry(:key, :value) in _plans.entries) StoreProduct(plan: key, price: value.price),
        ];
      });

  @override
  Future<List<StorePurchase>> activePurchases() => _ask(() async {
        final answer = await _play.queryPastPurchases();
        if (answer.error case final error?) throw StoreUnavailable(error);
        final all = [...answer.pastPurchases]
          ..sort((a, b) => b.billingClientPurchase.purchaseTime.compareTo(a.billingClientPurchase.purchaseTime));
        return [for (final details in all) storePurchase(details)];
      });

  @override
  Future<void> buy(PremiumPlan plan, {StorePurchase? replacing}) async {
    if (!_plans.containsKey(plan)) await products();
    final details = _plans[plan]?.details;
    if (details == null) throw const StoreUnavailable('not on sale');
    final old = replacing?.raw;
    final opened = await _ask(() => _store.buyNonConsumable(
          purchaseParam: GooglePlayPurchaseParam(
            productDetails: details,
            offerToken: details.offerToken,
            changeSubscriptionParam:
                old is GooglePlayPurchaseDetails ? ChangeSubscriptionParam(oldPurchaseDetails: old) : null,
          ),
        ));
    if (!opened) throw const StoreUnavailable('the window did not open');
  }

  @override
  Future<void> complete(StorePurchase purchase) =>
      _ask(() => _store.completePurchase(purchase.raw as PurchaseDetails));
}

final storeGatewayProvider = Provider<StoreGateway>((_) => PlayStoreGateway());

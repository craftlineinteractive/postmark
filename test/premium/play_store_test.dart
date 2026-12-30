import 'package:flutter_test/flutter_test.dart';
import 'package:in_app_purchase_android/billing_client_wrappers.dart';
import 'package:in_app_purchase_android/in_app_purchase_android.dart';
import 'package:in_app_purchase_platform_interface/in_app_purchase_platform_interface.dart';
import 'package:postmark/premium/plans.dart';
import 'package:postmark/premium/store_gateway.dart';

PricingPhaseWrapper phase(String price, int micros) => PricingPhaseWrapper(
      billingCycleCount: 0,
      billingPeriod: 'P1W',
      formattedPrice: price,
      priceAmountMicros: micros,
      priceCurrencyCode: 'INR',
      recurrenceMode: RecurrenceMode.infiniteRecurring,
    );

SubscriptionOfferDetailsWrapper offer(String? id, List<PricingPhaseWrapper> phases) => SubscriptionOfferDetailsWrapper(
      basePlanId: 'base',
      offerId: id,
      offerTags: const [],
      offerIdToken: 'token-$id',
      pricingPhases: phases,
    );

List<GooglePlayProductDetails> product(String id, List<SubscriptionOfferDetailsWrapper> offers) =>
    GooglePlayProductDetails.fromProductDetails(ProductDetailsWrapper(
      description: '',
      name: id,
      productId: id,
      productType: ProductType.subs,
      title: id,
      subscriptionOfferDetails: offers,
    ));

void main() {
  test('the base plan is offered, at the price that is really charged', () {
    final found = basePlans([
      ...product('postmark_premium_weekly', [
        offer('intro', [phase('₹9.00', 9000000), phase('₹99.00', 99000000)]),
        offer(null, [phase('Free', 0), phase('₹99.00', 99000000)]),
      ]),
      ...product('something_else', [offer(null, [phase('₹1.00', 1000000)])]),
    ]);
    expect(found.keys, [PremiumPlan.weekly]);
    expect(found[PremiumPlan.weekly]!.price, '₹99.00');
    expect(found[PremiumPlan.weekly]!.details.offerToken, 'token-null');
  });

  test('without a connection it is tried once more, then given up, never asked over and over', () async {
    for (final (answers, tries, works) in [
      ([true], 0, true),
      ([false, true], 1, true),
      ([false, false], 1, false),
    ]) {
      final left = [...answers];
      var reconnected = 0;
      final connecting = connectStore(ready: () async => left.removeAt(0), reconnect: () async => reconnected++);
      await (works ? connecting : expectLater(connecting, throwsA(isA<StoreUnavailable>())));
      expect((reconnected, left.length), (tries, 0));
    }
  });

  test('every state Google Play reports has a meaning', () {
    PurchaseDetails details(String id, PurchaseStatus status) => PurchaseDetails(
          productID: id,
          verificationData: PurchaseVerificationData(localVerificationData: '', serverVerificationData: '', source: ''),
          transactionDate: null,
          status: status,
        );
    StorePurchase read(String id, PurchaseStatus status) => storePurchase(details(id, status));
    expect(read('postmark_premium_yearly', PurchaseStatus.purchased).plan, PremiumPlan.yearly);
    // Closing the window reports no product.
    expect(read('', PurchaseStatus.canceled).plan, isNull);
    expect([for (final s in PurchaseStatus.values) read('', s).status], [
      for (final s in PurchaseStatus.values)
        switch (s) {
          PurchaseStatus.pending => StorePurchaseStatus.pending,
          PurchaseStatus.purchased || PurchaseStatus.restored => StorePurchaseStatus.purchased,
          PurchaseStatus.error => StorePurchaseStatus.failed,
          PurchaseStatus.canceled => StorePurchaseStatus.cancelled,
        },
    ]);
  });
}

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../l10n/app_localizations.dart';

enum PremiumPlan {
  yearly('postmark_premium_yearly'),
  monthly('postmark_premium_monthly'),
  weekly('postmark_premium_weekly');

  const PremiumPlan(this.productId);

  final String productId;

  String label(AppLocalizations l) => switch (this) {
        yearly => l.planYearly,
        monthly => l.planMonthly,
        weekly => l.planWeekly,
      };

  /// "₹99 / wk", or a dash until the store has answered.
  String price(AppLocalizations l, Map<PremiumPlan, String> prices) {
    final price = prices[this] ?? '—';
    return switch (this) {
      yearly => l.pricePerYear(price),
      monthly => l.pricePerMonth(price),
      weekly => l.pricePerWeek(price),
    };
  }
}

/// Prices as the store words them. Empty until the store is connected.
final planPricesProvider = Provider<Map<PremiumPlan, String>>((_) => const {});

final isPremiumProvider = Provider<bool>((_) => false);

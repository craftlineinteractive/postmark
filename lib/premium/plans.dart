import '../l10n/app_localizations.dart';

/// The last good answer of the store: the plan, when the clock was last looked
/// at, and how old the answer was then.
typedef PremiumRecord = ({PremiumPlan plan, DateTime seen, Duration age});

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

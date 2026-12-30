import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../core/widgets/left_to_right.dart';
import '../../core/theme/pm_colors.dart';
import '../../core/theme/pm_shadows.dart';
import '../../core/theme/pm_text.dart';
import '../../core/theme/pm_theme.dart';
import '../../core/widgets/dot_grid.dart';
import '../../core/widgets/paper_stamp.dart';
import '../../core/widgets/pm_buttons.dart';
import '../../core/widgets/pm_headers.dart';
import '../../core/widgets/pm_overlays.dart';
import '../../core/widgets/pm_pressable.dart';
import '../../l10n/l10n.dart';
import '../../premium/plans.dart';
import '../../premium/premium_controller.dart';
import '../links/links.dart';
import 'review_code.dart';

String _access(AppLocalizations l, PremiumPlan plan) => switch (plan) {
      PremiumPlan.yearly => l.yearlyAccess,
      PremiumPlan.monthly => l.monthlyAccess,
      PremiumPlan.weekly => l.weeklyAccess,
    };

String _billing(AppLocalizations l, PremiumPlan plan) => switch (plan) {
      PremiumPlan.yearly => l.yearlyBilling,
      PremiumPlan.monthly => l.monthlyBilling,
      PremiumPlan.weekly => l.weeklyBilling,
    };

String _message(AppLocalizations l, PremiumState premium, PremiumNotice notice) => switch (notice) {
      PremiumNotice.welcome => l.premiumWelcome,
      PremiumNotice.changed => l.planChanged(premium.activePlan!.label(l)),
      PremiumNotice.restored => l.premiumRestored,
      PremiumNotice.nothingToRestore => l.noPurchasesFound,
      PremiumNotice.pending => l.purchasePending,
      PremiumNotice.failed => l.purchaseFailed,
      PremiumNotice.unavailable => l.storeUnavailable,
      PremiumNotice.alreadyYours => l.alreadyYourPlan,
    };

/// What Premium adds, its plans and the way to buy one. Once the user has it,
/// the screen closes, back to what they wanted it for.
class PremiumScreen extends ConsumerStatefulWidget {
  const PremiumScreen({super.key});

  @override
  ConsumerState<PremiumScreen> createState() => _PremiumScreenState();
}

class _PremiumScreenState extends ConsumerState<PremiumScreen> {
  /// Null until the user picks one.
  PremiumPlan? _picked;
  late final bool _hadPremium;

  @override
  void initState() {
    super.initState();
    _hadPremium = ref.read(isPremiumProvider);
    // Opened without prices, perhaps because the phone was offline.
    if (ref.read(planPricesProvider).isEmpty) {
      Future.microtask(() {
        if (mounted) ref.read(premiumProvider.notifier).refresh();
      });
    }
  }

  void _tell(PremiumEvent? event) {
    if (event == null) return;
    final premium = ref.read(premiumProvider);
    final message = _message(context.l10n, premium, event.notice);
    if (_hadPremium || !premium.isPremium) return _toast(message);
    showPmToast(context, message);
    context.canPop() ? context.pop() : context.go('/home');
  }

  void _toast(String message) =>
      showPmToast(context, message, bottom: 144 + MediaQuery.viewPaddingOf(context).bottom);

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    final l = context.l10n;
    final prices = ref.watch(planPricesProvider);
    final tiny = PmText.bodyTiny.copyWith(height: 1.5, color: c.onSurfaceVariant);
    final controller = ref.read(premiumProvider.notifier);
    final active = ref.watch(premiumProvider.select((p) => p.activePlan));
    final selected = _picked ?? active ?? PremiumPlan.yearly;
    ref.listen(premiumProvider.select((p) => p.event), (_, event) => _tell(event));
    void restore() {
      _toast(l.checkingPurchases);
      controller.restore();
    }

    Widget benefit(IconData icon, String title, String note) => Expanded(
          child: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: c.surfaceLow,
              border: Border.all(color: c.outlineVariant.withValues(alpha: .8)),
              borderRadius: BorderRadius.circular(PmRadius.md),
            ),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, spacing: 8, children: [
              Padding(
                padding: const EdgeInsets.only(top: 2),
                child: Icon(icon, size: 18, color: c.primary),
              ),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, spacing: 2, children: [
                  Text(title, style: PmText.labelSm.copyWith(color: c.onSurface)),
                  Text(
                    note,
                    style: PmText.bodyTiny.copyWith(fontSize: 12, height: 1.375, color: c.onSurfaceVariant),
                  ),
                ]),
              ),
            ]),
          ),
        );

    return Scaffold(
      backgroundColor: c.surface,
      body: Column(children: [
        PmCloseHeader(
          closeLabel: l.closePremium,
          action: PmPressable(
            onTap: restore,
            child: Text(l.restore, style: PmText.labelSm.copyWith(color: c.onSurfaceVariant)),
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsetsDirectional.fromSTEB(20, 12, 20, 12),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, spacing: 14, children: [
              const _Hero(),
              Column(crossAxisAlignment: CrossAxisAlignment.stretch, spacing: 4, children: [
                Semantics(
                  header: true,
                  child: Text(
                    l.premiumHeadline,
                    textAlign: TextAlign.center,
                    style: PmText.displayLgMobile.copyWith(color: c.onSurface),
                  ),
                ),
                Text(
                  l.premiumSubtitle,
                  textAlign: TextAlign.center,
                  style: PmText.bodyMd.copyWith(
                    fontSize: 14,
                    height: 20 / 14,
                    letterSpacing: 0,
                    color: c.onSurfaceVariant,
                  ),
                ),
              ]),
              Column(spacing: 10, children: [
                for (final pair in [
                  [
                    benefit(Symbols.auto_awesome, l.benefitTemplates, l.benefitTemplatesNote),
                    benefit(Symbols.palette, l.benefitDesigns, l.benefitDesignsNote),
                  ],
                  [
                    benefit(Symbols.aspect_ratio, l.benefitFreedom, l.benefitFreedomNote),
                    benefit(Symbols.high_quality, l.benefitExport, l.benefitExportNote),
                  ],
                ])
                  IntrinsicHeight(
                    child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, spacing: 10, children: pair),
                  ),
              ]),
              Column(spacing: 8, children: [
                for (final plan in PremiumPlan.values)
                  _PlanCard(
                    plan,
                    price: plan.price(l, prices),
                    selected: plan == selected,
                    current: plan == active,
                    onTap: () => setState(() => _picked = plan),
                  ),
              ]),
              ReviewCodeLine(tell: _toast),
            ]),
          ),
        ),
        DecoratedBox(
          decoration: BoxDecoration(border: Border(top: BorderSide(color: c.outlineVariant))),
          child: Padding(
            padding: EdgeInsetsDirectional.fromSTEB(20, 11, 20, 14 + MediaQuery.viewPaddingOf(context).bottom),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, spacing: 8, children: [
              PmPrimaryButton(
                label: l.continueLabel,
                radius: PmRadius.xl,
                busy: ref.watch(premiumProvider.select((p) => p.busy)),
                onPressed: () {
                  if (selected != active) _toast(l.openingBilling(selected.label(l)));
                  controller.buy(selected);
                },
              ),
              Text(_billing(l, selected), textAlign: TextAlign.center, style: tiny.copyWith(height: 1.25)),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 12,
                children: [
                  for (final (i, (label, onTap)) in [
                    (l.restorePurchases, restore),
                    (l.terms, () => openPage(context, ref, ref.read(appLinksProvider).terms)),
                    (l.privacyPolicy, () => openPage(context, ref, ref.read(appLinksProvider).privacy)),
                  ].indexed) ...[
                    if (i > 0) Text('·', style: tiny),
                    PmPressable(onTap: onTap, child: Text(label, style: tiny)),
                  ],
                ],
              ),
            ]),
          ),
        ),
      ]),
    );
  }
}

class _PlanCard extends StatelessWidget {
  const _PlanCard(this.plan, {required this.price, required this.selected, required this.current, required this.onTap});

  final PremiumPlan plan;
  final String price;
  final bool selected;

  /// The user has this plan.
  final bool current;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    final l = context.l10n;
    return PmPressable(
      onTap: onTap,
      scale: 1,
      selected: selected,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: selected ? c.accentBlush.withValues(alpha: .35) : c.surface,
          border: Border.all(color: selected ? c.primary : c.outlineVariant, width: selected ? 2 : 1),
          borderRadius: BorderRadius.circular(PmRadius.lg),
        ),
        child: Row(spacing: 8, children: [
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, spacing: 2, children: [
              Wrap(spacing: 8, crossAxisAlignment: WrapCrossAlignment.center, children: [
                Text(plan.label(l), style: PmText.titleMd.copyWith(color: c.onSurface)),
                if (current || plan == PremiumPlan.yearly)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: c.accentBlush,
                      border: Border.all(color: c.accentPeach),
                      borderRadius: BorderRadius.circular(PmRadius.full),
                    ),
                    child: Text(
                      current ? l.currentPlan : l.bestValue,
                      style: PmText.labelTiny.copyWith(letterSpacing: 0, color: c.onSurface),
                    ),
                  ),
              ]),
              Text(
                _access(l, plan),
                style: PmText.bodyTiny.copyWith(fontSize: 12, height: 16 / 12, color: c.onSurfaceVariant),
              ),
            ]),
          ),
          Text(
            price,
            style: PmText.labelMd.copyWith(
              color: c.onSurface,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ]),
      ),
    );
  }
}

/// Three stamps fanned out on dotted paper.
class _Hero extends StatelessWidget {
  const _Hero();

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    Widget side(int side, String photo, String name, Color frame) => Transform.translate(
          offset: Offset(64.0 * side, 8),
          child: Transform.rotate(
            angle: 12 * side * pi / 180,
            child: Container(
              width: 96,
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: c.surface,
                border: Border.all(color: c.outlineVariant),
                boxShadow: [cssShadow(8, 18, .12, spread: -6), cssShadow(2, 6, .05, spread: -1)],
              ),
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(border: Border.all(color: frame)),
                child: Column(mainAxisSize: MainAxisSize.min, spacing: 2, children: [
                  AspectRatio(aspectRatio: 3 / 4, child: SamplePhoto(photo)),
                  _print(c, name, 8),
                ]),
              ),
            ),
          ),
        );

    final small = PmText.labelTiny.copyWith(fontSize: 6, letterSpacing: .3);
    final front = Container(
      width: 112,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: c.surface,
        border: Border.all(color: c.accentPeach),
        boxShadow: [cssShadow(14, 28, .16, spread: -8), cssShadow(4, 10, .06, spread: -2)],
      ),
      child: Container(
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(border: Border.all(color: c.primary.withValues(alpha: .7))),
        child: Column(mainAxisSize: MainAxisSize.min, spacing: 4, children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 2),
            child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Text('EDITION', style: small.copyWith(color: c.onSurfaceVariant)),
              Text('LUXE', style: small.copyWith(color: c.primary)),
            ]),
          ),
          AspectRatio(
            aspectRatio: 3 / 4,
            child: ClipRect(
              child: Stack(children: [
                const Positioned.fill(child: SamplePhoto('amalfi_steps')),
                PositionedDirectional(
                  end: -8,
                  bottom: -8,
                  child: CustomPaint(
                    size: const Size.square(40),
                    painter: InkPainter(
                      progress: kAlwaysCompleteAnimation,
                      viewBox: 80,
                      paintLines: (_, pen) => pen.circle(
                        const Offset(44, 44),
                        24,
                        c.surface.withValues(alpha: .85),
                        1.2,
                        dash: 3,
                        gap: 2,
                      ),
                    ),
                  ),
                ),
              ]),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 2),
            child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              _print(c, 'AMALFI', 9),
              Container(
                width: 6,
                height: 6,
                decoration: BoxDecoration(color: c.accent, shape: BoxShape.circle),
              ),
            ]),
          ),
        ]),
      ),
    );

    return LeftToRight(child: ExcludeSemantics(
      child: SizedBox(
        height: 176,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(PmRadius.lg),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: c.surfaceLow.withValues(alpha: .7),
              border: Border.all(color: c.outlineVariant.withValues(alpha: .7)),
              borderRadius: BorderRadius.circular(PmRadius.lg),
            ),
            // Print on the stamps does not grow with the system text size.
            child: MediaQuery.withNoTextScaling(
              child: DotGrid(
                step: 14,
                child: Stack(alignment: Alignment.center, children: [
                  side(-1, 'floral_bouquet', 'BOTANICAL', c.accentSage.withValues(alpha: .8)),
                  side(1, 'friends_pier', 'KEEPSAKE', c.accentButter),
                  front,
                ]),
              ),
            ),
          ),
        ),
      ),
    ));
  }

  static Widget _print(PmColors c, String text, double size) => Text(
        text,
        style: PmText.headlineMd.copyWith(fontSize: size, height: 1, color: c.onSurface),
      );
}

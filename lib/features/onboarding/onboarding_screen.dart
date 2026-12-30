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
import '../../core/widgets/pm_buttons.dart';
import '../../core/widgets/pm_logo.dart';
import '../../core/widgets/pm_pressable.dart';
import '../../core/widgets/pm_timeline.dart';
import '../../data/settings_store.dart';
import '../../l10n/l10n.dart';
import 'onboarding_art.dart';

/// Whether onboarding has been seen.
class OnboardingDone extends Notifier<bool> {
  @override
  bool build() => ref.watch(settingsProvider.select((s) => s.onboardingDone));

  void finish() => ref.read(settingsProvider).onboardingDone = true;
}

final onboardingDoneProvider = NotifierProvider<OnboardingDone, bool>(OnboardingDone.new);

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final _pages = PageController();
  var _page = 0;

  @override
  void dispose() {
    _pages.dispose();
    super.dispose();
  }

  void _show(int page) =>
      _pages.animateToPage(page, duration: const Duration(milliseconds: 350), curve: PmTimeline.ease);

  void _finish() {
    ref.read(onboardingDoneProvider.notifier).finish();
    context.go('/home');
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final inset = MediaQuery.viewPaddingOf(context);
    final last = _page == 2;
    return PopScope(
      canPop: _page == 0,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _show(_page - 1);
      },
      child: Scaffold(
        body: PmTimeline(
          length: 1110,
          child: Padding(
            padding: EdgeInsets.only(top: max(40, inset.top), bottom: max(32, inset.bottom + 8)),
            child: Column(children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: _Header(onBack: _page == 0 ? null : () => _show(_page - 1), onSkip: _finish),
              ),
              Expanded(
                child: PageView(
                  controller: _pages,
                  onPageChanged: (page) => setState(() => _page = page),
                  children: [
                    _Page(art: const LeftToRight(child: CreateArt()), copyStart: 620, title: l.onboarding1Title, body: l.onboarding1Body),
                    _Page(art: const LeftToRight(child: CollectArt()), copyStart: 450, title: l.onboarding2Title, body: l.onboarding2Body),
                    _Page(art: const LeftToRight(child: BackupArt()), copyStart: 550, title: l.onboarding3Title, body: l.onboarding3Body),
                  ],
                ),
              ),
              PmReveal(
                start: 760,
                length: 350,
                curve: Curves.easeOut,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(children: [
                    _Dots(page: _page, onTap: _show),
                    const SizedBox(height: 16),
                    PmPrimaryButton(
                      label: last ? l.getStarted : l.continueLabel,
                      icon: Symbols.arrow_forward,
                      iconAfter: true,
                      shadow: last ? PmShadows.md : PmShadows.sm,
                      onPressed: last ? _finish : () => _show(_page + 1),
                    ),
                  ]),
                ),
              ),
            ]),
          ),
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.onBack, required this.onSkip});

  final VoidCallback? onBack;
  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    final l = context.l10n;
    // Towards the start of the line.
    final start = Directionality.of(context) == TextDirection.ltr ? 1.0 : -1.0;
    return SizedBox(
      height: 44,
      child: Row(children: [
        if (onBack != null)
          Transform.translate(
            offset: Offset(-6 * start, 0),
            child: PmIconButton(
              icon: Symbols.arrow_back,
              label: l.back,
              size: 32,
              color: c.onSurfaceVariant,
              onTap: onBack,
            ),
          ),
        // The back button's −6 margin pulls the logo along with it.
        Transform.translate(
          offset: Offset(onBack == null ? 0 : 2 * start, 0),
          child: Row(children: [
            const PmLogo(width: 24),
            const SizedBox(width: 8),
            Text(l.brandName, style: PmText.labelMd.copyWith(color: c.onSurface)),
          ]),
        ),
        const Spacer(),
        PmPressable(
          onTap: onSkip,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: Text(l.skip, style: PmText.labelSm.copyWith(color: c.onSurfaceVariant)),
          ),
        ),
      ]),
    );
  }
}

/// One page. Its animation plays each time it comes into view.
class _Page extends StatelessWidget {
  const _Page({required this.art, required this.copyStart, required this.title, required this.body});

  final Widget art;
  final int copyStart;
  final String title, body;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    return PmTimeline(
      length: copyStart + 450,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Center(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: SizedBox(width: MediaQuery.sizeOf(context).width - 48, child: Center(child: art)),
                ),
              ),
            ),
          ),
          PmReveal(
            start: copyStart,
            length: 400,
            dy: 14,
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title, style: PmText.displayLgMobile.copyWith(color: c.onSurface)),
              const SizedBox(height: 8),
              Text(body, style: PmText.bodyMd.copyWith(color: c.onSurfaceVariant)),
              const SizedBox(height: 24),
            ]),
          ),
        ]),
      ),
    );
  }
}

class _Dots extends StatelessWidget {
  const _Dots({required this.page, required this.onTap});

  final int page;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    return Row(mainAxisAlignment: MainAxisAlignment.center, children: [
      for (var i = 0; i < 3; i++)
        Padding(
          padding: EdgeInsetsDirectional.only(start: i == 0 ? 0 : 8),
          child: PmPressable(
            onTap: () => onTap(i),
            label: context.l10n.onboardingStep(i + 1, 3),
            selected: i == page,
            expandTarget: false,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              curve: PmTimeline.ease,
              width: i == page ? 24 : 6,
              height: 6,
              decoration: BoxDecoration(
                color: i == page ? c.accent : c.surfaceHighest,
                borderRadius: BorderRadius.circular(PmRadius.full),
              ),
            ),
          ),
        ),
    ]);
  }
}

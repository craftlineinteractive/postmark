import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../core/theme/pm_colors.dart';
import '../../core/theme/pm_shadows.dart';
import '../../core/theme/pm_text.dart';
import '../../core/theme/pm_theme.dart';
import '../../core/widgets/balanced_text.dart';
import '../../core/widgets/paper_stamp.dart';
import '../../core/widgets/pm_buttons.dart';
import '../../core/widgets/pm_controls.dart';
import '../../core/widgets/pm_headers.dart';
import '../../core/widgets/pm_overlays.dart';
import '../../core/widgets/pm_pressable.dart';
import '../../core/widgets/pm_timeline.dart';
import '../../l10n/l10n.dart';
import '../../premium/plans.dart';
import '../../premium/premium_controller.dart';
import '../../premium/premium_gate.dart';
import '../../stamp/stamp_view.dart';
import '../../stamp/stamp_design.dart';
import '../../stamp/template_catalog.dart';
import '../create/start_stamp.dart';
import '../explore/template_card.dart';
import '../explore/template_query.dart';
import '../explore/template_words.dart';
import '../share/share_stamp.dart';

const _side = EdgeInsets.symmetric(horizontal: 20);
const _toastBottom = 112.0;
const _suggested = ['sunday-memories', 'golden-hour', 'somewhere-new', 'little-blooms'];

IconData _featureIcon(String feature) => switch (feature) {
      'Postmark decoration' => Symbols.verified,
      'Custom date' => Symbols.calendar_today,
      'Editable text' => Symbols.edit,
      'Photo replacement' => Symbols.add_photo_alternate,
      _ when feature.endsWith('border') => Symbols.check_circle,
      _ => Symbols.title,
    };

class TemplatePreviewScreen extends ConsumerStatefulWidget {
  const TemplatePreviewScreen(this.id, {super.key});

  final String id;

  @override
  ConsumerState<TemplatePreviewScreen> createState() => _TemplatePreviewScreenState();
}

class _TemplatePreviewScreenState extends ConsumerState<TemplatePreviewScreen> {
  final _scroll = ScrollController();
  late var _template = templateById(widget.id);
  bool _alternate = false;

  /// What the hero shows. It follows the choice above after a short dim.
  late var _shown = (_template, false);
  Timer? _swap;

  @override
  void dispose() {
    _swap?.cancel();
    _scroll.dispose();
    super.dispose();
  }

  void _show(StampTemplate template, {bool alternate = false}) {
    _swap?.cancel();
    setState(() {
      _template = template;
      _alternate = alternate;
      _swap = Timer(const Duration(milliseconds: 120), () {
        setState(() {
          _swap = null;
          _shown = (_template, _alternate);
        });
      });
    });
  }

  Future<void> _use() async {
    if (!await mayStartStamp(context, ref) || !mounted) return;
    ref.read(selectedTemplateProvider.notifier).select(_template.id);
    unawaited(context.push('/create/photo'));
  }

  Future<void> _unlock() async {
    final open = await showPmSheet<bool>(
      context,
      eyebrow: context.l10n.postmarkStudio,
      title: context.l10n.unlockAllDesigns,
      handle: false,
      gap: 16,
      builder: (_) => const _UnlockSheet(),
    );
    if (open != true || !mounted) return;
    if (await ensurePremium(context, ref) && mounted) await _use();
  }

  void _explore([TemplateQuery query = const TemplateQuery()]) {
    ref.read(templateQueryProvider.notifier).set(query);
    context.go('/explore');
  }

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    final l = context.l10n;
    final t = _template;
    final favourite = ref.watch(favouriteTemplatesProvider).contains(t.id);
    final locked = t.premium && !ref.watch(isPremiumProvider);
    final divider = Padding(padding: _side, child: Container(height: 1, color: c.outlineVariant));
    final others = {
      for (final id in _suggested) templateById(id),
      ...templateCatalog,
    }.where((other) => other.id != t.id).take(3);

    return Scaffold(
      backgroundColor: c.surface,
      body: PmTimeline(
        length: 570,
        child: Column(children: [
          PmBackHeader(
            title: l.template,
            small: true,
            actions: [
              PmIconButton(
                icon: Symbols.bookmark,
                filled: favourite,
                color: favourite ? c.primary : c.onSurface,
                label: favourite ? l.removeFromFavourites : l.addToFavourites,
                onTap: () {
                  final added = ref.read(favouriteTemplatesProvider.notifier).toggle(t.id);
                  showPmToast(context, added ? l.savedToFavourites : l.removedFromFavourites, bottom: _toastBottom);
                },
              ),
              const SizedBox(width: 4),
              PmIconButton(
                icon: Symbols.share,
                label: l.shareTemplatePreview,
                onTap: () => shareStamp(context, ref, (design: _sample(t, _alternate), number: 1, name: t.name)),
              ),
            ],
          ),
          Expanded(
            child: SingleChildScrollView(
              controller: _scroll,
              padding: const EdgeInsets.only(bottom: 24),
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, spacing: 20, children: [
                _Hero(template: _shown.$1, alternate: _shown.$2, dimmed: _swap != null),
                Padding(
                  padding: _side,
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, spacing: 6, children: [
                    ConstrainedBox(
                      constraints: const BoxConstraints(minHeight: 28),
                      child: Row(children: [
                        Expanded(
                          child: Text(
                            l.upper(l.designPreview),
                            style: PmText.labelMd.copyWith(color: c.onSurfaceVariant),
                          ),
                        ),
                        if (t.alternateAsset != null)
                          PmSegmented<bool>(
                            options: [(false, l.original), (true, l.alternate)],
                            value: _alternate,
                            onChanged: (v) {
                              if (v != _alternate) _show(t, alternate: v);
                            },
                          ),
                      ]),
                    ),
                    Text(
                      l.photoWillReplace,
                      style: PmText.bodyMd.copyWith(fontSize: 12, height: 16 / 12, letterSpacing: 0, color: c.onSurfaceVariant),
                    ),
                  ]),
                ),
                PmReveal(
                  start: 80,
                  length: 420,
                  dy: 10,
                  child: Padding(
                    padding: _side,
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, spacing: 8, children: [
                      Row(children: [
                        Expanded(
                          child: Text(
                            l.upper(l.templateCollection(templateWord(l, t.category))),
                            style: PmText.labelMd.copyWith(color: c.primary),
                          ),
                        ),
                        const SizedBox(width: 8),
                        _AccessBadge(premium: t.premium),
                      ]),
                      BalancedText(t.name, style: PmText.headlineLg.copyWith(color: c.onSurface)),
                      Text(templateDescription(l, t), style: PmText.bodyMd.copyWith(color: c.onSurfaceVariant)),
                    ]),
                  ),
                ),
                divider,
                PmReveal(
                  start: 150,
                  length: 420,
                  dy: 10,
                  child: Padding(padding: _side, child: _Specifications(t.specs)),
                ),
                PmReveal(
                  start: 150,
                  length: 420,
                  dy: 10,
                  child: Padding(
                    padding: _side,
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, spacing: 10, children: [
                      Text(l.whatsIncluded, style: PmText.headlineMd.copyWith(color: c.onSurface)),
                      Wrap(spacing: 8, runSpacing: 8, children: [for (final f in t.features) _Feature(f)]),
                    ]),
                  ),
                ),
                divider,
                Column(crossAxisAlignment: CrossAxisAlignment.stretch, spacing: 12, children: [
                  Padding(
                    padding: _side,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Expanded(
                          child: Text(l.youMightAlsoLike, style: PmText.headlineMd.copyWith(color: c.onSurface)),
                        ),
                        PmPressable(
                          onTap: _explore,
                          child: Text(l.seeAll, style: PmText.labelSm.copyWith(color: c.primary)),
                        ),
                      ],
                    ),
                  ),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    clipBehavior: Clip.none,
                    padding: const EdgeInsetsDirectional.fromSTEB(20, 0, 20, 4),
                    child: Row(crossAxisAlignment: CrossAxisAlignment.start, spacing: 12, children: [
                      for (final other in others)
                        _Suggestion(other, onTap: () {
                          _show(other);
                          _scroll.animateTo(0, duration: const Duration(milliseconds: 350), curve: Curves.easeOut);
                        }),
                    ]),
                  ),
                ]),
              ]),
            ),
          ),
          Container(
            decoration: BoxDecoration(
              color: c.surface,
              border: Border(top: BorderSide(color: c.outlineVariant)),
            ),
            padding: EdgeInsetsDirectional.fromSTEB(20, 12, 20, 20 + MediaQuery.viewPaddingOf(context).bottom * .5),
            child: Column(children: [
              PmPrimaryButton(
                label: locked ? l.unlockPremium : l.useThisTemplate,
                icon: locked ? Symbols.workspace_premium : Symbols.arrow_forward,
                iconAfter: true,
                radius: PmRadius.full,
                onPressed: locked ? _unlock : _use,
              ),
              if (locked)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: PmPressable(
                    onTap: () => _explore(const TemplateQuery(access: 'Free')),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 2),
                      child: Text(
                        l.exploreFreeTemplates,
                        style: PmText.labelSm.copyWith(color: c.onSurfaceVariant),
                      ),
                    ),
                  ),
                ),
            ]),
          ),
        ]),
      ),
    );
  }
}

/// The template with one of its sample photos.
StampDesign _sample(StampTemplate t, bool alternate) => t.design.copyWith(
      photoHash: () => alternate ? t.alternateAsset! : t.sampleAsset,
      caption: alternate ? t.alternateCaption : null,
      topRight: () => alternate ? t.alternateTopRight : t.sampleTopRight,
    );

class _Hero extends StatelessWidget {
  const _Hero({required this.template, required this.alternate, required this.dimmed});

  final StampTemplate template;
  final bool alternate, dimmed;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    final ink = c.onSurfaceVariant.withValues(alpha: .1);
    final t = template;
    return Container(
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(
        color: c.surfaceLow,
        border: Border(bottom: BorderSide(color: c.outlineVariant.withValues(alpha: .7))),
      ),
      child: Stack(alignment: Alignment.center, children: [
        PositionedDirectional(
          top: -24,
          end: -24,
          child: CustomPaint(
            size: const Size.square(128),
            painter: InkPainter(
              progress: kAlwaysCompleteAnimation,
              viewBox: 120,
              paintLines: (_, pen) => pen
                ..circle(const Offset(60, 60), 46, ink, 1, dash: 4, gap: 3)
                ..circle(const Offset(60, 60), 32, ink, .75)
                ..wave(const Offset(10, 54), 40, ink, .75, height: 6)
                ..wave(const Offset(10, 62), 40, ink, .75, height: 6),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(24, 20, 24, 24),
          child: PmReveal(
            start: 0,
            length: 420,
            dy: 10,
            child: AnimatedOpacity(
              opacity: dimmed ? .35 : 1,
              duration: const Duration(milliseconds: 220),
              child: Semantics(
                image: true,
                label: t.name,
                child: StampView(
                  design: _sample(t, alternate),
                  number: 1,
                  width: 240,
                  shadows: [cssShadow(18, 36, .14, spread: -12), cssShadow(4, 12, .06, spread: -2)],
                ),
              ),
            ),
          ),
        ),
      ]),
    );
  }
}

class _AccessBadge extends StatelessWidget {
  const _AccessBadge({required this.premium});

  final bool premium;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    final l = context.l10n;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
      decoration: BoxDecoration(
        color: premium ? c.accentBlush : c.surfaceContainer,
        border: Border.all(color: premium ? c.accentPeach.withValues(alpha: .7) : c.outlineVariant),
        borderRadius: BorderRadius.circular(PmRadius.full),
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        if (premium) ...[
          Icon(Symbols.workspace_premium, size: 13, color: c.primary),
          const SizedBox(width: 4),
        ],
        Text(
          l.upper(premium ? l.premium : l.free),
          style: PmText.labelSm.copyWith(color: premium ? c.onSurface : c.onSurfaceVariant),
        ),
      ]),
    );
  }
}

class _Specifications extends StatelessWidget {
  const _Specifications(this.specs);

  final TemplateSpecs specs;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    final l = context.l10n;
    Widget cell(IconData icon, String name, String value) => Expanded(
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Icon(icon, size: 17, color: c.onSurfaceVariant),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(
                  context.l10n.upper(name),
                  style: PmText.labelSm.copyWith(fontSize: 10, height: 1.5, letterSpacing: .5, color: c.onSurfaceVariant),
                ),
                Text(templateWord(l, value), style: PmText.labelSm.copyWith(color: c.onSurface)),
              ]),
            ),
          ]),
        );
    Widget pair(Widget a, Widget b) =>
        Row(crossAxisAlignment: CrossAxisAlignment.start, spacing: 16, children: [a, b]);

    return Column(crossAxisAlignment: CrossAxisAlignment.start, spacing: 12, children: [
      Text(l.upper(l.specifications), style: PmText.labelMd.copyWith(color: c.onSurfaceVariant)),
      pair(
        cell(Symbols.aspect_ratio, l.format, specs.format),
        cell(Symbols.stay_current_portrait, l.specOrientation, specs.orientation),
      ),
      pair(
        cell(Symbols.crop_portrait, l.specShape, specs.shape),
        cell(Symbols.photo_size_select_actual, l.specPhotoLayout, specs.layout),
      ),
      pair(
        cell(Symbols.palette, l.specDesignStyle, specs.style),
        cell(Symbols.border_outer, l.specBorder, specs.border),
      ),
    ]);
  }
}

class _Feature extends StatelessWidget {
  const _Feature(this.name);

  final String name;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: c.surfaceLow,
        border: Border.all(color: c.outlineVariant),
        borderRadius: BorderRadius.circular(PmRadius.full),
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(_featureIcon(name), size: 14, color: c.primary),
        const SizedBox(width: 6),
        Flexible(child: Text(templateWord(context.l10n, name), style: PmText.labelSm.copyWith(color: c.onSurface))),
      ]),
    );
  }
}

class _Suggestion extends StatelessWidget {
  const _Suggestion(this.template, {required this.onTap});

  final StampTemplate template;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    final l = context.l10n;
    final t = template;
    return PmPressable(
      onTap: onTap,
      scale: .95,
      child: SizedBox(
        width: 144,
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          TemplateArt(t, style: TemplateArtStyle.suggestion),
          const SizedBox(height: 6),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 2),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(t.name, style: PmText.labelSm.copyWith(color: c.onSurface)),
              Row(children: [
                if (t.premium) ...[
                  Icon(Symbols.workspace_premium, size: 12, color: c.primary),
                  const SizedBox(width: 2),
                ],
                Flexible(
                  child: Text(
                    l.twoParts(templateWord(l, t.category), t.premium ? l.premium : l.free),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: PmText.labelSm.copyWith(color: c.onSurfaceVariant),
                  ),
                ),
              ]),
            ]),
          ),
        ]),
      ),
    );
  }
}

class _UnlockSheet extends ConsumerWidget {
  const _UnlockSheet();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.pm;
    final l = context.l10n;
    final prices = ref.watch(planPricesProvider);
    Widget plan(PremiumPlan plan, {bool highlight = false}) => Expanded(
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: highlight ? c.accentBlush : c.surfaceLow,
              border: Border.all(color: highlight ? c.accentPeach : c.outlineVariant),
              borderRadius: BorderRadius.circular(PmRadius.md),
            ),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, spacing: 4, children: [
              Text(plan.label(l), style: PmText.labelSm.copyWith(color: highlight ? c.primary : c.onSurfaceVariant)),
              Text(plan.price(l, prices), style: PmText.titleMd.copyWith(color: c.onSurface)),
            ]),
          ),
        );

    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, spacing: 16, children: [
      Text(l.unlockAllDesignsBody, style: PmText.bodyMd.copyWith(color: c.onSurfaceVariant)),
      Row(spacing: 12, children: [plan(PremiumPlan.yearly), plan(PremiumPlan.weekly, highlight: true)]),
      PmPrimaryButton(
        label: l.unlockAndUse,
        icon: Symbols.arrow_forward,
        iconAfter: true,
        height: 48,
        radius: PmRadius.full,
        onPressed: () => Navigator.pop(context, true),
      ),
    ]);
  }
}

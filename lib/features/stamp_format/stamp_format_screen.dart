import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../core/theme/pm_colors.dart';
import '../../core/theme/pm_shadows.dart';
import '../../core/theme/pm_text.dart';
import '../../core/theme/pm_theme.dart';
import '../../core/widgets/pm_buttons.dart';
import '../../core/widgets/pm_headers.dart';
import '../../core/widgets/pm_overlays.dart';
import '../../core/widgets/pm_pressable.dart';
import '../../l10n/l10n.dart';
import '../../premium/plans.dart';
import '../../stamp/stamp_design.dart';
import '../../stamp/stamp_geometry.dart';
import '../../stamp/stamp_view.dart';
import '../../stamp/template_catalog.dart';
import '../create/shape_icon.dart';
import '../create/stamp_draft.dart';
import '../create/stamp_labels.dart';
import 'custom_size_sheet.dart';

const _side = EdgeInsets.symmetric(horizontal: 20);

/// Shape, size and framing for a photo chosen from the gallery.
class StampFormatScreen extends ConsumerStatefulWidget {
  const StampFormatScreen({super.key});

  @override
  ConsumerState<StampFormatScreen> createState() => _StampFormatScreenState();
}

class _StampFormatScreenState extends ConsumerState<StampFormatScreen> {
  final _preview = GlobalKey();
  bool _adjusting = false;

  void _edit(StampDesign Function(StampDesign) change) => ref.read(stampDraftProvider.notifier).edit(change);

  void _reset() {
    _edit((d) {
      final template = templateById(d.templateId).design;
      return d.copyWith(
        shape: template.shape,
        size: template.size,
        customSize: () => null,
        framing: template.framing,
        photoScale: 1,
        photoOffset: Offset.zero,
      );
    });
    setState(() => _adjusting = false);
    showPmToast(context, context.l10n.templateDefaultsRestored, bottom: 112);
  }

  Future<void> _customSize() async {
    if (!ref.read(isPremiumProvider)) {
      await context.push('/premium');
      return;
    }
    final design = ref.read(stampDraftProvider).design;
    final size = await showCustomSizeSheet(context, current: design.customSize, aspect: design.photoAspect);
    if (size == null || !mounted) return;
    _edit((d) => d.copyWith(customSize: () => size));
    showPmToast(context, context.l10n.customSizeApplied, bottom: 112);
  }

  void _toggleAdjust() {
    setState(() => _adjusting = !_adjusting);
    if (!_adjusting) return;
    Scrollable.ensureVisible(_preview.currentContext!, duration: const Duration(milliseconds: 250));
    showPmToast(context, context.l10n.adjustPhotoHint, bottom: 112);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    final l = context.l10n;
    final design = ref.watch(stampDraftProvider).design;
    final shape = shapeName(l, design.shape), size = sizeLabel(l, design);
    Widget title(String text) => Semantics(
          header: true,
          child: Text(text, style: PmText.headlineMd.copyWith(color: c.onSurface)),
        );

    return Scaffold(
      backgroundColor: c.surface,
      body: Column(children: [
        PmBackHeader(
          title: l.stampSetup,
          small: true,
          inset: 20,
          onBack: () => context.canPop() ? context.pop() : context.go('/create/photo'),
          actions: [
            PmPressable(
              onTap: _reset,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(8, 6, 0, 6),
                child: Text(l.reset, style: PmText.labelSm.copyWith(color: c.onSurfaceVariant)),
              ),
            ),
          ],
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.only(top: 12, bottom: 20),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, spacing: 14, children: [
              Padding(
                padding: _side,
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, spacing: 2, children: [
                  Text(l.makeItYours.toUpperCase(), style: PmText.labelTiny.copyWith(color: c.primary)),
                  Semantics(
                    header: true,
                    child: Text(l.shapeYourStamp, style: PmText.headlineLg.copyWith(color: c.onSurface)),
                  ),
                  Text(l.shapeYourStampBody, style: PmText.bodyMd.copyWith(color: c.onSurfaceVariant)),
                ]),
              ),
              Container(
                key: _preview,
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
                decoration: BoxDecoration(
                  color: c.surfaceLow,
                  border: Border.symmetric(
                    horizontal: BorderSide(color: c.outlineVariant.withValues(alpha: .7)),
                  ),
                ),
                child: Column(spacing: 10, children: [
                  Row(spacing: 8, children: [
                    Expanded(
                      child: Text(
                        l.livePreview.toUpperCase(),
                        style: PmText.labelTiny.copyWith(color: c.onSurfaceVariant),
                      ),
                    ),
                    Text('$size · $shape', style: PmText.labelSm.copyWith(color: c.onSurface)),
                  ]),
                  Container(
                    constraints: const BoxConstraints(minHeight: 224),
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    alignment: Alignment.center,
                    child: _Preview(design, onAdjust: _adjusting ? _edit : null),
                  ),
                ]),
              ),
              Padding(
                padding: _side,
                child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, spacing: 8, children: [
                  title(l.chooseYourShape),
                  Row(spacing: 8, children: [
                    for (final s in StampShape.values)
                      Expanded(
                        child: _ShapeButton(
                          shape: s,
                          selected: s == design.shape,
                          onTap: () => _edit((d) => d.copyWith(shape: s, customSize: () => null)),
                        ),
                      ),
                  ]),
                ]),
              ),
              Padding(
                padding: _side,
                child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, spacing: 8, children: [
                  Row(spacing: 8, children: [
                    Expanded(child: title(l.selectYourSize)),
                    PmPressable(
                      onTap: _customSize,
                      scale: .95,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: c.accentBlush,
                          border: Border.all(color: c.accentPeach.withValues(alpha: .7)),
                          borderRadius: BorderRadius.circular(PmRadius.full),
                        ),
                        child: Row(mainAxisSize: MainAxisSize.min, spacing: 4, children: [
                          Icon(Symbols.workspace_premium, size: 13, color: c.primary),
                          Text(l.customSize, style: PmText.labelSm.copyWith(color: c.onSurface)),
                        ]),
                      ),
                    ),
                  ]),
                  Row(spacing: 8, children: [
                    for (final (s, hint, box) in [
                      (StampSize.small, l.sizeSmallHint, const Size(10, 12)),
                      (StampSize.medium, l.sizeMediumHint, const Size(12, 14)),
                      (StampSize.large, l.sizeLargeHint, const Size(14, 16)),
                    ])
                      Expanded(
                        child: _SizeButton(
                          label: sizeName(l, s),
                          hint: hint,
                          box: box,
                          selected: design.customSize == null && s == design.size,
                          onTap: () => _edit((d) => d.copyWith(size: s, customSize: () => null)),
                        ),
                      ),
                  ]),
                ]),
              ),
              Padding(
                padding: _side,
                child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, spacing: 8, children: [
                  Row(spacing: 8, children: [
                    Expanded(child: title(l.photoFraming)),
                    PmPressable(
                      onTap: _toggleAdjust,
                      selected: _adjusting,
                      child: Row(mainAxisSize: MainAxisSize.min, spacing: 4, children: [
                        Icon(_adjusting ? Symbols.check : Symbols.crop, size: 15, color: c.primary),
                        Text(
                          _adjusting ? l.done : l.adjustPhoto,
                          style: PmText.labelSm.copyWith(color: c.primary),
                        ),
                      ]),
                    ),
                  ]),
                  Row(spacing: 8, children: [
                    for (final (f, label, hint) in [
                      (PhotoFraming.fill, l.fillFrame, l.fillFrameHint),
                      (PhotoFraming.fit, l.fitPhoto, l.fitPhotoHint),
                    ])
                      Expanded(
                        child: _FramingButton(
                          framing: f,
                          label: label,
                          hint: hint,
                          selected: f == design.framing,
                          onTap: () => _edit((d) => d.copyWith(framing: f)),
                        ),
                      ),
                  ]),
                ]),
              ),
              Padding(
                padding: _side,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  decoration: BoxDecoration(
                    color: c.surfaceLow,
                    border: Border.all(color: c.outlineVariant),
                    borderRadius: BorderRadius.circular(PmRadius.md),
                  ),
                  child: Column(spacing: 8, children: [
                    Row(spacing: 16, children: [
                      _Detail(Symbols.crop_portrait, l.detailShape, shape),
                      _Detail(Symbols.straighten, l.detailSize, size),
                    ]),
                    Row(spacing: 16, children: [
                      _Detail(Symbols.aspect_ratio, l.detailRatio, ratioLabel(design)),
                      _Detail(Symbols.print, l.detailExport, l.printAndWeb),
                    ]),
                  ]),
                ),
              ),
            ]),
          ),
        ),
        Container(
          padding: EdgeInsets.fromLTRB(20, 12, 20, max(16, MediaQuery.viewPaddingOf(context).bottom)),
          decoration: BoxDecoration(
            color: c.surface,
            border: Border(top: BorderSide(color: c.outlineVariant)),
          ),
          child: Column(spacing: 6, children: [
            PmPrimaryButton(
              label: l.continueToEditor,
              icon: Symbols.arrow_forward,
              iconAfter: true,
              radius: PmRadius.full,
              onPressed: () => context.push('/create/editor'),
            ),
            Text('$shape · $size', style: PmText.bodyTiny.copyWith(color: c.onSurfaceVariant)),
          ]),
        ),
      ]),
    );
  }
}

class _Preview extends StatelessWidget {
  const _Preview(this.design, {required this.onAdjust});

  final StampDesign design;
  final void Function(StampDesign Function(StampDesign) change)? onAdjust;

  @override
  Widget build(BuildContext context) {
    final stamp = StampGeometry.of(design).size;
    // The mockup's widths; a custom size gets the largest that fits the stage.
    final width = design.customSize != null
        ? min(208.0, 224 * stamp.width / stamp.height)
        : switch (design.shape) {
            StampShape.portrait => 144.0,
            StampShape.landscape => 208.0,
            StampShape.square => 160.0,
            StampShape.circle => 176.0,
          };
    final units = stamp.width / width;
    return AnimatedScale(
      scale: design.customSize != null
          ? 1
          : switch (design.size) { StampSize.small => .9, StampSize.medium => 1, StampSize.large => 1.05 },
      duration: const Duration(milliseconds: 200),
      child: StampView(
        design: design,
        number: draftNumber,
        width: width,
        onAdjust: onAdjust,
        shadows: [
          cssShadow(16 * units, 32 * units, .16, spread: -12 * units),
          cssShadow(4 * units, 10 * units, .06, spread: -2 * units),
        ],
      ),
    );
  }
}

/// The three kinds of choice on this screen share their colours.
class _Choice extends StatelessWidget {
  const _Choice({required this.selected, required this.onTap, required this.padding, required this.child});

  final bool selected;
  final VoidCallback onTap;
  final double padding;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    return PmPressable(
      onTap: onTap,
      scale: .95,
      selected: selected,
      child: Container(
        padding: EdgeInsets.all(padding),
        decoration: BoxDecoration(
          color: selected ? c.accentBlush : c.surface,
          border: Border.all(color: selected ? c.primary : c.outlineVariant),
          borderRadius: BorderRadius.circular(PmRadius.md),
        ),
        child: child,
      ),
    );
  }
}

class _ShapeButton extends StatelessWidget {
  const _ShapeButton({required this.shape, required this.selected, required this.onTap});

  final StampShape shape;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    final (outer, inner) = switch (shape) {
      StampShape.portrait => (const Rect.fromLTWH(4, 2, 20, 28), const Rect.fromLTWH(7, 5, 14, 17)),
      StampShape.landscape => (const Rect.fromLTWH(1.5, 6, 25, 20), const Rect.fromLTWH(4.5, 9, 19, 11)),
      StampShape.square => (const Rect.fromLTWH(3, 5, 22, 22), const Rect.fromLTWH(6, 8, 16, 13)),
      StampShape.circle => (const Rect.fromLTWH(3, 5, 22, 22), const Rect.fromLTWH(7, 9, 14, 14)),
    };
    return _Choice(
      selected: selected,
      onTap: onTap,
      padding: 8,
      child: Column(spacing: 6, children: [
        CustomPaint(
          size: const Size(28, 32),
          painter: ShapeIconPainter(
            outer: outer,
            inner: inner,
            round: shape == StampShape.circle,
            color: selected ? c.primary : c.onSurfaceVariant,
            fillOpacity: selected && shape == StampShape.portrait ? .18 : .14,
            strokeWidth: 1.25,
            dash: 2.5,
            gap: 1.5,
          ),
        ),
        // The longest name is a hair wider than its button.
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(shapeName(context.l10n, shape), style: PmText.labelSm.copyWith(color: c.onSurface)),
        ),
      ]),
    );
  }
}

class _SizeButton extends StatelessWidget {
  const _SizeButton({
    required this.label,
    required this.hint,
    required this.box,
    required this.selected,
    required this.onTap,
  });

  final String label, hint;
  final Size box;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    return _Choice(
      selected: selected,
      onTap: onTap,
      padding: 10,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, spacing: 2, children: [
        SizedBox(
          height: MediaQuery.textScalerOf(context).scale(16),
          child: Row(spacing: 4, children: [
            Expanded(
              child: Text(label, maxLines: 1, style: PmText.labelSm.copyWith(color: c.onSurface)),
            ),
            Container(
              width: box.width,
              height: box.height,
              decoration: BoxDecoration(
                border: Border.all(color: selected ? c.primary : c.onSurfaceVariant.withValues(alpha: .7)),
              ),
            ),
          ]),
        ),
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            hint,
            style: PmText.bodyTiny.copyWith(color: selected ? c.onSurface : c.onSurfaceVariant),
          ),
        ),
      ]),
    );
  }
}

class _FramingButton extends StatelessWidget {
  const _FramingButton({
    required this.framing,
    required this.label,
    required this.hint,
    required this.selected,
    required this.onTap,
  });

  final PhotoFraming framing;
  final String label, hint;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    final fill = framing == PhotoFraming.fill;
    return _Choice(
      selected: selected,
      onTap: onTap,
      padding: 10,
      child: Row(spacing: 10, children: [
        Container(
          width: 32,
          height: 32,
          padding: EdgeInsets.all(fill ? 2 : 6),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: fill ? c.surface : c.surfaceContainer,
            border: Border.all(color: fill ? c.primary.withValues(alpha: .5) : c.outlineVariant),
            borderRadius: BorderRadius.circular(PmRadius.sm),
          ),
          child: Container(
            height: fill ? null : 14,
            color: fill ? c.accent.withValues(alpha: .4) : c.onSurfaceVariant.withValues(alpha: .3),
          ),
        ),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(label, style: PmText.labelSm.copyWith(color: c.onSurface)),
            Text(
              hint,
              style: PmText.bodyTiny.copyWith(color: selected ? c.onSurface : c.onSurfaceVariant),
            ),
          ]),
        ),
      ]),
    );
  }
}

class _Detail extends StatelessWidget {
  const _Detail(this.icon, this.label, this.value);

  final IconData icon;
  final String label, value;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    return Expanded(
      child: MergeSemantics(
        child: Row(spacing: 8, children: [
          Icon(icon, size: 15, color: c.onSurfaceVariant),
          Flexible(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                spacing: 6,
                children: [
                  Text(label.toUpperCase(), style: PmText.labelTiny.copyWith(color: c.onSurfaceVariant, letterSpacing: 0)),
                  Text(value, style: PmText.labelSm.copyWith(color: c.onSurface)),
                ],
              ),
            ),
          ),
        ]),
      ),
    );
  }
}

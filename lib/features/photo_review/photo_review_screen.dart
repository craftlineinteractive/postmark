import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../core/theme/pm_colors.dart';
import '../../core/theme/pm_shadows.dart';
import '../../core/theme/pm_text.dart';
import '../../core/theme/pm_theme.dart';
import '../../core/widgets/pm_buttons.dart';
import '../../core/widgets/pm_controls.dart';
import '../../core/widgets/pm_headers.dart';
import '../../core/widgets/pm_overlays.dart';
import '../../core/widgets/pm_pressable.dart';
import '../../l10n/l10n.dart';
import '../../premium/premium_gate.dart';
import '../../stamp/stamp_design.dart';
import '../../stamp/stamp_view.dart';
import '../../stamp/template_catalog.dart';
import '../create/pick_photo.dart';
import '../create/shape_icon.dart';
import '../create/stamp_draft.dart';
import '../create/stamp_labels.dart';

const _styles = ['vintage-air', 'coastal-post', 'botanical', 'clean-frame', 'atelier', 'keepsake'];

/// "New Stamp": shape, size and style for a photo just taken.
class PhotoReviewScreen extends ConsumerStatefulWidget {
  const PhotoReviewScreen({super.key});

  @override
  ConsumerState<PhotoReviewScreen> createState() => _PhotoReviewScreenState();
}

class _PhotoReviewScreenState extends ConsumerState<PhotoReviewScreen> {
  /// Crop is on: the photo can be dragged and pinched in the preview.
  bool _cropping = false;

  Future<void> _editPhoto() async {
    final l = context.l10n;
    final drafts = ref.read(stampDraftProvider.notifier);
    final before = _cropping;
    await showPmSheet<void>(
      context,
      title: l.editPhoto,
      action: _Pill(
        label: l.reset,
        onTap: () {
          _cropping = false;
          drafts.edit((d) => d.withoutPhotoEdits());
        },
      ),
      builder: (_) => _EditSheet(onCrop: () {
        _cropping = ref.read(stampDraftProvider).design.photoScale == 1;
        drafts.edit((d) => d.copyWith(photoScale: _cropping ? 1.18 : 1, photoOffset: Offset.zero));
      }),
    );
    if (!mounted) return;
    setState(() {});
    if (_cropping && !before) showPmToast(context, l.adjustPhotoHint, bottom: 112);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    final l = context.l10n;
    final design = ref.watch(stampDraftProvider).design;
    void update(StampDesign d) => ref.read(stampDraftProvider.notifier).update(d);
    void back() => context.canPop() ? context.pop() : context.go('/create/camera');
    // A draft that was continued has no camera behind this screen.
    void retake() {
      final router = GoRouter.of(context);
      final camera = router.routerDelegate.currentConfiguration.matches.any((m) => m.matchedLocation == '/create/camera');
      camera ? router.pop() : unawaited(router.pushReplacement('/create/camera?retake'));
    }

    Future<void> replace() async {
      final gallery = await showPmSheet<bool>(context, title: l.replacePhoto, builder: (_) => const _ReplaceSheet());
      if (gallery == null || !context.mounted) return;
      if (!gallery) return retake();
      final photo = await pickAndImport(context, ref);
      if (photo == null || !context.mounted) return;
      ref.read(stampDraftProvider.notifier).replacePhoto(photo: photo.photo, takenAt: photo.takenAt);
    }

    final styles = [
      if (!_styles.contains(design.templateId)) templateById(design.templateId),
      for (final id in _styles) templateById(id),
    ];
    Widget heading(String title, Widget value) => Row(spacing: 8, children: [
          Expanded(
            child: Text(context.l10n.upper(title), style: PmText.labelSm.copyWith(color: c.onSurfaceVariant)),
          ),
          value,
        ]);

    return Scaffold(
      backgroundColor: c.surface,
      body: Column(children: [
        PmBackHeader(
          title: l.newStamp,
          onBack: back,
          actions: [
            _Pill(label: l.retake, icon: Symbols.photo_camera, onTap: retake),
            const SizedBox(width: 8),
          ],
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.only(top: 14, bottom: 24),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, spacing: 14, children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(spacing: 10, children: [
                  Container(
                    width: double.infinity,
                    constraints: const BoxConstraints(minHeight: 248),
                    padding: const EdgeInsets.all(16),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: c.surfaceLow,
                      border: Border.all(color: c.outlineVariant),
                      borderRadius: BorderRadius.circular(PmRadius.lg),
                    ),
                    child: _Preview(
                      design,
                      onAdjust: _cropping ? ref.read(stampDraftProvider.notifier).edit : null,
                    ),
                  ),
                  Row(spacing: 10, children: [
                    _PhotoAction(
                      label: l.editPhoto,
                      icon: Symbols.tune,
                      iconColor: c.primary,
                      onTap: _editPhoto,
                    ),
                    _PhotoAction(
                      label: l.replace,
                      icon: Symbols.swap_horiz,
                      iconColor: c.onSurfaceVariant,
                      onTap: replace,
                    ),
                  ]),
                ]),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(spacing: 8, children: [
                  heading(
                    l.stampShape,
                    Text(shapeName(l, design.shape), style: PmText.labelSm.copyWith(color: c.primary)),
                  ),
                  Row(spacing: 8, children: [
                    for (final shape in StampShape.values)
                      Expanded(
                        child: _ShapeButton(
                          shape: shape,
                          selected: shape == design.shape,
                          onTap: () => update(design.copyWith(shape: shape, customSize: () => null)),
                        ),
                      ),
                  ]),
                ]),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(spacing: 8, children: [
                  heading(
                    l.stampSize,
                    Text(
                      l.twoParts(sizeName(l, design.size), sizeInMm(l, design)),
                      style: PmText.labelSm.copyWith(color: c.onSurfaceVariant),
                    ),
                  ),
                  PmSegmented<StampSize>(
                    expand: true,
                    padding: 4,
                    itemPadding: const EdgeInsets.symmetric(vertical: 6),
                    options: [for (final size in StampSize.values) (size, sizeName(l, size))],
                    value: design.size,
                    onChanged: (size) => update(design.copyWith(size: size, customSize: () => null)),
                  ),
                ]),
              ),
              Column(crossAxisAlignment: CrossAxisAlignment.stretch, spacing: 8, children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: heading(
                    l.chooseAStyle,
                    PmPressable(
                      onTap: () => context.go('/explore'),
                      child: Text(l.seeAllTitle, style: PmText.labelSm.copyWith(color: c.primary)),
                    ),
                  ),
                ),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsetsDirectional.fromSTEB(20, 0, 20, 4),
                  child: Row(spacing: 10, children: [
                    for (final t in styles)
                      _StyleCard(
                        t,
                        selected: t.id == design.templateId,
                        onTap: () async {
                          if (t.premium && !await ensurePremium(context, ref)) return;
                          ref.read(stampDraftProvider.notifier).applyTemplate(t.id);
                        },
                      ),
                  ]),
                ),
              ]),
            ]),
          ),
        ),
        Container(
          padding: EdgeInsetsDirectional.fromSTEB(20, 12, 20, 20 + MediaQuery.viewPaddingOf(context).bottom * .5),
          decoration: BoxDecoration(
            color: c.surface,
            border: Border(top: BorderSide(color: c.outlineVariant.withValues(alpha: .6))),
          ),
          child: PmPrimaryButton(
            label: l.continueToEditor,
            icon: Symbols.arrow_forward,
            iconSize: 20,
            iconAfter: true,
            radius: PmRadius.full,
            pressedScale: .99,
            shadow: PmShadows.md,
            onPressed: () => context.push('/create/editor'),
          ),
        ),
      ]),
    );
  }
}

/// The mockup's simple frame: paper, photo, and the style's name.
class _Preview extends StatelessWidget {
  const _Preview(this.design, {required this.onAdjust});

  final StampDesign design;
  final void Function(StampDesign Function(StampDesign design) change)? onAdjust;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    const time = Duration(milliseconds: 200);
    final (double w, double h) = switch (design.shape) {
      StampShape.portrait => (144, 192),
      StampShape.landscape => (208, 144),
      StampShape.square || StampShape.circle => (176, 176),
    };
    final round = BorderRadius.circular(design.shape == StampShape.circle ? 110 : 0);
    return AnimatedScale(
      scale: switch (design.size) { StampSize.small => .86, StampSize.medium => 1, StampSize.large => 1.1 },
      duration: time,
      child: AnimatedContainer(
        duration: time,
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: design.paper,
          border: Border.all(color: design.rule),
          borderRadius: round,
          boxShadow: StampView.softShadow,
        ),
        child: AnimatedContainer(
          duration: time,
          width: w,
          height: h,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(color: c.surfaceContainer, borderRadius: round),
          child: Stack(fit: StackFit.expand, children: [
            StampView.photoOnly(design: design, onAdjust: onAdjust),
            PositionedDirectional(
              end: 6,
              bottom: 6,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: c.surface.withValues(alpha: .9),
                  border: Border.all(color: c.outlineVariant.withValues(alpha: .8)),
                  borderRadius: BorderRadius.circular(PmRadius.base),
                ),
                child: Text(
                  templateById(design.templateId).name,
                  textScaler: TextScaler.noScaling,
                  style: PmText.labelSm.copyWith(color: c.onSurface),
                ),
              ),
            ),
          ]),
        ),
      ),
    );
  }
}

class _Pill extends StatelessWidget {
  const _Pill({required this.label, this.icon, required this.onTap});

  final String label;
  final IconData? icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    return PmPressable(
      onTap: onTap,
      scale: .95,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: c.surfaceLow,
          border: Border.all(color: c.outlineVariant),
          borderRadius: BorderRadius.circular(PmRadius.full),
        ),
        child: Row(mainAxisSize: MainAxisSize.min, spacing: 4, children: [
          if (icon != null) Icon(icon, size: 16, color: c.primary),
          Text(label, style: PmText.labelSm.copyWith(color: c.onSurface)),
        ]),
      ),
    );
  }
}

class _PhotoAction extends StatelessWidget {
  const _PhotoAction({required this.label, required this.icon, required this.iconColor, required this.onTap});

  final String label;
  final IconData icon;
  final Color iconColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    return Expanded(
      child: PmPressable(
        onTap: onTap,
        scale: .95,
        child: Container(
          constraints: const BoxConstraints(minHeight: 40),
          padding: const EdgeInsets.symmetric(horizontal: 8),
          decoration: BoxDecoration(
            color: c.surface,
            border: Border.all(color: c.outlineVariant),
            borderRadius: BorderRadius.circular(PmRadius.full),
          ),
          child: Row(mainAxisAlignment: MainAxisAlignment.center, spacing: 6, children: [
            Icon(icon, size: 18, color: iconColor),
            Flexible(child: Text(label, maxLines: 1, style: PmText.labelSm.copyWith(color: c.onSurface))),
          ]),
        ),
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
    return PmPressable(
      onTap: onTap,
      scale: .95,
      selected: selected,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 10),
        decoration: BoxDecoration(
          color: selected ? c.accentBlush : c.surface,
          border: Border.all(color: selected ? c.primary : c.outlineVariant),
          borderRadius: BorderRadius.circular(PmRadius.lg),
        ),
        child: Column(spacing: 6, children: [
          CustomPaint(
            size: const Size(28, 28),
            painter: _shapeIcon(shape, selected ? c.primary : c.onSurfaceVariant, selected ? .22 : .18),
          ),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(shapeName(context.l10n, shape), style: PmText.labelSm.copyWith(color: c.onSurface)),
          ),
        ]),
      ),
    );
  }
}

ShapeIconPainter _shapeIcon(StampShape shape, Color color, double fillOpacity) {
  Rect box(double w, double h) => Rect.fromCenter(center: const Offset(14, 14), width: w, height: h);
  final (outer, inner) = switch (shape) {
    StampShape.portrait => (box(18, 24), box(12, 18)),
    StampShape.landscape => (box(24, 16), box(18, 10)),
    StampShape.square => (box(18, 18), box(12, 12)),
    StampShape.circle => (box(19, 19), box(12, 12)),
  };
  return ShapeIconPainter(
    outer: outer,
    inner: inner,
    round: shape == StampShape.circle,
    color: color,
    fillOpacity: fillOpacity,
  );
}

class _StyleCard extends StatelessWidget {
  const _StyleCard(this.template, {required this.selected, required this.onTap});

  final StampTemplate template;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    final l = context.l10n;
    final border = selected ? 2.0 : 1.0;
    return PmPressable(
      onTap: onTap,
      selected: selected,
      child: Container(
        width: 96,
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: c.surface,
          border: Border.all(color: selected ? c.primary : c.outlineVariant, width: border),
          borderRadius: BorderRadius.circular(PmRadius.lg),
          boxShadow: selected ? PmShadows.sm : null,
        ),
        child: Column(spacing: 6, children: [
          Container(
            width: 64,
            height: 80,
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: c.surface,
              border: Border.all(color: template.design.rule),
              boxShadow: PmShadows.sm,
            ),
            child: Image.asset(
              template.card.sampleAsset,
              fit: BoxFit.cover,
              width: double.infinity,
              height: double.infinity,
              excludeFromSemantics: true,
            ),
          ),
          SizedBox(
            width: double.infinity,
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(
                template.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: PmText.labelSm.copyWith(color: c.onSurface),
              ),
              Text(
                template.premium ? l.premium : l.free,
                maxLines: 1,
                style: PmText.labelSm.copyWith(color: template.premium ? c.primary : c.onSurfaceVariant),
              ),
            ]),
          ),
        ]),
      ),
    );
  }
}

class _EditSheet extends ConsumerWidget {
  const _EditSheet({required this.onCrop});

  final VoidCallback onCrop;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.pm;
    final l = context.l10n;
    final design = ref.watch(stampDraftProvider).design;
    final a = design.adjustments;
    void update(StampDesign d) => ref.read(stampDraftProvider.notifier).update(d);
    void adjust(PhotoAdjustments a) => update(design.copyWith(adjustments: a));

    Widget action(String label, IconData icon, VoidCallback onTap) => Expanded(
          child: PmPressable(
            onTap: onTap,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
              decoration: BoxDecoration(
                color: c.surfaceLow,
                border: Border.all(color: c.outlineVariant),
                borderRadius: BorderRadius.circular(PmRadius.lg),
              ),
              child: Row(mainAxisAlignment: MainAxisAlignment.center, spacing: 6, children: [
                Icon(icon, size: 18, color: c.onSurface),
                Flexible(child: Text(label, maxLines: 1, style: PmText.labelSm.copyWith(color: c.onSurface))),
              ]),
            ),
          ),
        );

    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Row(spacing: 8, children: [
        action(l.crop, Symbols.crop, onCrop),
        action(
          l.rotate,
          Symbols.rotate_right,
          () => update(design.copyWith(quarterTurns: (design.quarterTurns + 1) % 4)),
        ),
        action(l.flip, Symbols.flip, () => update(design.flipped(horizontal: true))),
      ]),
      const SizedBox(height: 16),
      PmSliderRow(
        label: l.brightness,
        value: a.brightness,
        min: 60,
        max: 140,
        onChanged: (v) => adjust(a.copyWith(brightness: v)),
      ),
      const SizedBox(height: 12),
      PmSliderRow(
        label: l.contrast,
        value: a.contrast,
        min: 60,
        max: 140,
        onChanged: (v) => adjust(a.copyWith(contrast: v)),
      ),
      const SizedBox(height: 12),
      PmSliderRow(
        label: l.saturation,
        value: a.saturation,
        min: 40,
        max: 160,
        onChanged: (v) => adjust(a.copyWith(saturation: v)),
      ),
    ]);
  }
}

/// Returns true for the gallery, false for the camera.
class _ReplaceSheet extends StatelessWidget {
  const _ReplaceSheet();

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    final l = context.l10n;
    Widget row(IconData icon, String label, bool gallery) => PmPressable(
          onTap: () => Navigator.pop(context, gallery),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: c.surfaceLow,
              border: Border.all(color: c.outlineVariant),
              borderRadius: BorderRadius.circular(PmRadius.lg),
            ),
            child: Row(spacing: 12, children: [
              Icon(icon, size: 20, color: c.primary),
              Expanded(child: Text(label, style: PmText.bodyMd.copyWith(color: c.onSurface))),
            ]),
          ),
        );
    return Column(spacing: 8, children: [
      row(Symbols.photo_library, l.chooseFromGallery, true),
      row(Symbols.photo_camera, l.takeNewPhoto, false),
    ]);
  }
}

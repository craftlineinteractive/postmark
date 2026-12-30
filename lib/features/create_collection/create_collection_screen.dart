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
import '../../data/models.dart';
import '../../data/photo_library.dart';
import '../../data/repositories.dart';
import '../../l10n/l10n.dart';
import '../collections/album_cover.dart';
import '../collections/change_cover_sheet.dart';

/// A new album with its cover, name and an optional note.
class CreateCollectionScreen extends ConsumerStatefulWidget {
  const CreateCollectionScreen({super.key});

  @override
  ConsumerState<CreateCollectionScreen> createState() => _CreateCollectionScreenState();
}

class _CreateCollectionScreenState extends ConsumerState<CreateCollectionScreen> {
  final _name = TextEditingController();
  final _description = TextEditingController();
  CoverStyle _style = CoverStyle.classic;
  String? _photo;
  bool _describing = false, _busy = false;

  @override
  void dispose() {
    _name.dispose();
    _description.dispose();
    super.dispose();
  }

  Future<void> _pick() async {
    final photo = await ref.read(photoLibraryProvider).pickWithSystemPicker();
    if (photo == null || !mounted) return;
    setState(() => _photo = photo.id);
    showPmToast(context, context.l10n.coverPhotoUpdated);
  }

  Future<void> _changeCover() async {
    final change = await showChangeCoverSheet(context);
    if (!mounted) return;
    switch (change) {
      case CoverChange.gallery:
        await _pick();
      case CoverChange.builtIn:
        setState(() {
          _style = CoverStyle.values[(_style.index + 1) % CoverStyle.values.length];
          _photo = null;
        });
      case null:
    }
  }

  Future<void> _create() async {
    if (_busy) return;
    setState(() => _busy = true);
    final l = context.l10n;
    try {
      final album = await ref.read(collectionRepositoryProvider).create(
            name: _name.text.trim(),
            description: _description.text.trim(),
            coverStyle: _style,
            coverPhoto: _photo,
          );
      if (!mounted) return;
      showPmToast(context, l.createdNamed(album.name));
      final router = GoRouter.of(context)..go('/collections');
      unawaited(router.push('/collections/${album.id}'));
    } catch (_) {
      if (!mounted) return;
      setState(() => _busy = false);
      showPmToast(context, l.collectionNotCreated);
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    final l = context.l10n;
    final label = PmText.labelSm.copyWith(color: c.onSurface);
    return Scaffold(
      backgroundColor: c.surface,
      body: Column(children: [
        PmBackHeader(title: l.newCollectionTitle, actions: [
          PmIconButton(
            icon: Symbols.close,
            label: l.close,
            color: c.onSurfaceVariant,
            onTap: () => pmGoBack(context),
          ),
        ]),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(0, 14, 0, 24),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, spacing: 14, children: [
              Column(spacing: 10, children: [
                ValueListenableBuilder(
                  valueListenable: _name,
                  builder: (_, value, _) => _Cover(
                    style: _style,
                    photo: _photo,
                    title: value.text.trim().isEmpty ? l.untitledAlbum : value.text.trim(),
                  ),
                ),
                PmPressable(
                  onTap: _changeCover,
                  scale: .95,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: c.surfaceLow,
                      border: Border.all(color: c.outlineVariant),
                      borderRadius: BorderRadius.circular(PmRadius.full),
                    ),
                    child: Row(mainAxisSize: MainAxisSize.min, spacing: 6, children: [
                      Icon(Symbols.photo_library, size: 16, color: c.primary),
                      Text(l.changeCoverTitle, style: label),
                    ]),
                  ),
                ),
              ]),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, spacing: 6, children: [
                  ExcludeSemantics(child: Text(l.collectionName, style: label)),
                  PmTextField(
                    controller: _name,
                    label: l.collectionName,
                    hint: l.giveAlbumName,
                    maxLength: 32,
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
                    textInputAction: TextInputAction.done,
                  ),
                ]),
              ),
              Column(crossAxisAlignment: CrossAxisAlignment.stretch, spacing: 8, children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Wrap(alignment: WrapAlignment.spaceBetween, spacing: 8, runSpacing: 4, children: [
                    Text(l.coverStyle, style: label),
                    _IconLine(
                      icon: Symbols.add_photo_alternate,
                      iconColor: c.primary,
                      label: l.useYourOwnPhoto,
                      color: c.onSurface,
                      onTap: _pick,
                    ),
                  ]),
                ),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 2),
                  child: IntrinsicHeight(
                    child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, spacing: 10, children: [
                      for (final style in CoverStyle.values)
                        _StyleCard(style, selected: style == _style, onTap: () => setState(() => _style = style)),
                    ]),
                  ),
                ),
              ]),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 2, 20, 0),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, spacing: 8, children: [
                  _IconLine(
                    icon: Symbols.notes,
                    iconColor: c.onSurfaceVariant,
                    label: l.addDescription,
                    color: c.onSurfaceVariant,
                    onTap: () => setState(() => _describing = !_describing),
                  ),
                  if (_describing)
                    PmTextField(
                      controller: _description,
                      label: l.addDescription,
                      hint: l.descriptionHint,
                      maxLength: 120,
                      maxLines: 2,
                      style: PmText.bodyMd.copyWith(fontSize: 14, height: 20 / 14),
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    ),
                ]),
              ),
            ]),
          ),
        ),
        Container(
          padding: EdgeInsets.fromLTRB(20, 12, 20, 16 + MediaQuery.viewPaddingOf(context).bottom * .5),
          decoration: BoxDecoration(
            color: c.surface,
            border: Border(top: BorderSide(color: c.outlineVariant)),
          ),
          child: ValueListenableBuilder(
            valueListenable: _name,
            builder: (_, value, _) => PmPrimaryButton(
              label: l.createCollectionButton,
              radius: PmRadius.xl,
              busy: _busy,
              onPressed: value.text.trim().isEmpty ? null : _create,
            ),
          ),
        ),
      ]),
    );
  }
}

class _IconLine extends StatelessWidget {
  const _IconLine({
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final Color iconColor, color;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => PmPressable(
        onTap: onTap,
        scale: 1,
        child: Row(mainAxisSize: MainAxisSize.min, spacing: 4, children: [
          Icon(icon, size: 16, color: iconColor),
          Flexible(child: Text(label, style: PmText.labelSm.copyWith(color: color))),
        ]),
      );
}

/// The album as a small book.
class _Cover extends StatelessWidget {
  const _Cover({required this.style, required this.photo, required this.title});

  final CoverStyle style;
  final String? photo;
  final String title;

  static final _printShadows = [cssShadow(6, 14, .1), cssShadow(2, 4, .05)];

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    final photos = coverPhotos(style);
    const radius = BorderRadius.horizontal(
      left: Radius.circular(PmRadius.sm),
      right: Radius.circular(PmRadius.lg),
    );
    return Semantics(
      image: true,
      label: title,
      // A picture of a cover, so its print does not grow with the text size.
      child: MediaQuery.withNoTextScaling(
        child: Container(
          width: 176,
          height: 224,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: Color.alphaBlend(coverStyleColor(c, style), c.surface),
            borderRadius: radius,
            boxShadow: [cssShadow(18, 34, .16, spread: -10), cssShadow(4, 12, .07, spread: -2)],
          ),
          foregroundDecoration: BoxDecoration(
            border: Border.all(color: c.outlineVariant),
            borderRadius: radius,
          ),
          child: CustomPaint(
            painter: _GrainPainter(c.onSurface.withValues(alpha: .05)),
            child: Stack(children: [
              Positioned(
                left: 1,
                top: 1,
                bottom: 1,
                width: 8,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: c.onSurface.withValues(alpha: .05),
                    border: Border(right: BorderSide(color: c.outlineVariant.withValues(alpha: .6))),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(13),
                child: Column(children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 6),
                    child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                      Text(
                        coverStyleName(context.l10n, style).toUpperCase(),
                        style: PmText.labelTiny.copyWith(fontSize: 8, letterSpacing: .4, color: c.onSurface),
                      ),
                      CustomPaint(
                        size: const Size.square(24),
                        painter: _PostalPainter(c.onSurfaceVariant.withValues(alpha: .6)),
                      ),
                    ]),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(left: 4),
                      child: Stack(alignment: Alignment.center, clipBehavior: Clip.none, children: [
                        MiniPrint(
                          width: 80,
                          height: 96,
                          offset: const Offset(-20, 6),
                          degrees: -6,
                          shadows: _printShadows,
                          child: CoverPhoto(photos.back),
                        ),
                        MiniPrint(
                          width: 80,
                          height: 96,
                          offset: const Offset(12, -4),
                          degrees: 3,
                          shadows: _printShadows,
                          child: CoverPhoto(photo ?? photos.front),
                        ),
                      ]),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 6),
                    child: Row(spacing: 4, children: [
                      Expanded(
                        child: Text(
                          title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: PmText.headlineMd.copyWith(fontSize: 14, height: 20 / 14, color: c.onSurface),
                        ),
                      ),
                      Container(
                        width: 6,
                        height: 6,
                        decoration: BoxDecoration(color: c.accent, shape: BoxShape.circle),
                      ),
                    ]),
                  ),
                ]),
              ),
            ]),
          ),
        ),
      ),
    );
  }
}

/// Faint dots, 12 px apart.
class _GrainPainter extends CustomPainter {
  _GrainPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;
    for (var y = 7.0; y < size.height; y += 12) {
      for (var x = 7.0; x < size.width; x += 12) {
        canvas.drawCircle(Offset(x, y), 1, paint);
      }
    }
  }

  @override
  bool shouldRepaint(_GrainPainter old) => old.color != color;
}

/// The mockup's 40 × 40 postmark: a dashed ring with a line through it.
class _PostalPainter extends CustomPainter {
  _PostalPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 40);
    Paint pen(double width) => Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = width;
    final ring = (Path()..addOval(Rect.fromCircle(center: const Offset(20, 20), radius: 14))).computeMetrics().single;
    for (var at = 0.0; at < ring.length; at += 5) {
      canvas.drawPath(ring.extractPath(at, at + 3), pen(1.2));
    }
    canvas.drawLine(const Offset(8, 20), const Offset(32, 20), pen(.9));
  }

  @override
  bool shouldRepaint(_PostalPainter old) => old.color != color;
}

class _StyleCard extends StatelessWidget {
  const _StyleCard(this.style, {required this.selected, required this.onTap});

  final CoverStyle style;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    final photos = coverPhotos(style);
    Widget print(String photo, double dx, double degrees) => MiniPrint(
          width: 28,
          height: 36,
          padding: 2,
          offset: Offset(dx, 0),
          degrees: degrees,
          shadows: PmShadows.sm,
          child: CoverPhoto(photo),
        );
    return PmPressable(
      onTap: onTap,
      scale: 1,
      selected: selected,
      child: Container(
        width: 80,
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: selected ? c.accentBlush.withValues(alpha: .4) : c.surface,
          border: selected ? Border.all(color: c.primary, width: 2) : Border.all(color: c.outlineVariant),
          borderRadius: BorderRadius.circular(PmRadius.md),
        ),
        child: Column(spacing: 4, children: [
          Container(
            height: 56,
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              color: coverStyleColor(c, style),
              borderRadius: BorderRadius.circular(PmRadius.sm),
            ),
            foregroundDecoration: BoxDecoration(
              border: Border.all(color: c.outlineVariant.withValues(alpha: .6)),
              borderRadius: BorderRadius.circular(PmRadius.sm),
            ),
            child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              print(photos.back, -4, -6),
              print(photos.front, 4, 3),
            ]),
          ),
          Text(
            coverStyleName(context.l10n, style),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: PmText.labelSm.copyWith(color: c.onSurface),
          ),
        ]),
      ),
    );
  }
}

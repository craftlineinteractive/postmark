import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../core/theme/pm_colors.dart';
import '../../core/theme/pm_shadows.dart';
import '../../core/theme/pm_text.dart';
import '../../core/theme/pm_theme.dart';
import '../../core/widgets/paper_stamp.dart';
import '../../core/widgets/pm_timeline.dart';
import '../../l10n/l10n.dart';

const _degree = 3.14159265 / 180;
final _albumShadow = [cssShadow(18, 34, .09), cssShadow(4, 10, .05)];

/// Page 1: three layered photo stamps.
class CreateArt extends StatelessWidget {
  const CreateArt({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    final ink = c.onSurfaceVariant.withValues(alpha: .25);
    final sub = [cssDropShadow(10, 20, .09), cssDropShadow(2, 6, .05)];
    Widget dot(double size, Color color) =>
        Container(width: size, height: size, decoration: BoxDecoration(color: color, shape: BoxShape.circle));

    return SizedBox(
      width: 330,
      height: 350,
      child: Stack(clipBehavior: Clip.none, children: [
        Positioned(
          left: -16,
          top: -8,
          child: CustomPaint(
            size: const Size.square(210),
            painter: InkPainter(
              progress: PmTimeline.of(context, 500, 500),
              viewBox: 210,
              paintLines: (_, pen) => pen
                ..circle(const Offset(88, 88), 54, ink, 1, dash: 4, gap: 3)
                ..circle(const Offset(88, 88), 40, ink, .8)
                ..wave(const Offset(132, 74), 66, ink, .9)
                ..wave(const Offset(132, 86), 66, ink, .9),
            ),
          ),
        ),
        Positioned(right: 20, top: 24, child: PmStar(size: 16, color: c.accent.withValues(alpha: .75))),
        Positioned(left: 12, bottom: 32, child: PmStar(size: 14, color: c.accentSage.withValues(alpha: .8))),
        Positioned(
          left: 4,
          top: 20,
          child: PmReveal(
            start: 280,
            length: 450,
            dy: 14,
            child: Transform.rotate(
              angle: -6 * _degree,
              child: PaperStamp(
                width: 144,
                padding: const EdgeInsets.fromLTRB(10, 10, 10, 12),
                pitch: 13,
                notchRadius: 3.5,
                paper: c.surfaceLow,
                frameColor: c.accentSage,
                shadows: sub,
                photo: const SamplePhoto('eucalyptus'),
                footerGap: 6,
                footer: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Text('BOTANICAL', style: TextStyle(color: c.onSurface)),
                  dot(8, c.accentSage),
                ]),
              ),
            ),
          ),
        ),
        Center(
          child: Transform.translate(
            offset: const Offset(4, -8),
            child: PmReveal(
              start: 0,
              length: 500,
              dy: 14,
              child: PaperStamp(
                width: 204,
                padding: const EdgeInsets.fromLTRB(14, 14, 14, 16),
                pitch: 13,
                notchRadius: 4,
                frameColor: c.accentPeach,
                framePadding: 6,
                mat: c.surfaceLow,
                ticks: true,
                shadows: [cssDropShadow(16, 28, .12), cssDropShadow(4, 10, .06)],
                photo: const PmReveal(
                  start: 180,
                  length: 450,
                  opacity: .2,
                  wipe: PmWipe.right,
                  child: SamplePhoto('coastal_terrace'),
                ),
                footerGap: 8,
                footer: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 2),
                  child: Row(children: [
                    const Text('AUG 19'),
                    const Spacer(),
                    dot(6, c.accent),
                    const SizedBox(width: 4),
                    Text('NO. 042', style: TextStyle(color: c.primary)),
                  ]),
                ),
              ),
            ),
          ),
        ),
        Positioned(
          right: 0,
          bottom: 16,
          child: PmReveal(
            start: 400,
            length: 450,
            dy: 14,
            child: Transform.rotate(
              angle: 3 * _degree,
              child: PaperStamp(
                width: 152,
                padding: const EdgeInsets.fromLTRB(10, 10, 10, 12),
                pitch: 12,
                notchRadius: 3,
                photoAspect: 4 / 3,
                paper: c.surfaceLow,
                frameColor: c.accentButter,
                shadows: sub,
                photo: const SamplePhoto('pastel_street'),
                footerGap: 6,
                footer: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  const Text('ANNECY'),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: c.accentButter,
                      borderRadius: BorderRadius.circular(PmRadius.xs),
                    ),
                    child: Text('07', style: TextStyle(color: c.onSurface)),
                  ),
                ]),
              ),
            ),
          ),
        ),
      ]),
    );
  }
}

/// A photo in a thin coloured border, as on an album page.
class _MiniStamp extends StatelessWidget {
  const _MiniStamp(this.photo, this.border, this.aspect, {this.padding = 4, this.paper});

  final String photo;
  final Color border;
  final double aspect, padding;
  final Color? paper;

  @override
  Widget build(BuildContext context) => Container(
        padding: EdgeInsets.all(padding),
        alignment: Alignment.topCenter,
        decoration: BoxDecoration(
          color: paper ?? context.pm.surface,
          border: Border.all(color: border),
          borderRadius: BorderRadius.circular(PmRadius.xs),
          boxShadow: PmShadows.sm,
        ),
        child: AspectRatio(aspectRatio: aspect, child: SamplePhoto(photo)),
      );
}

/// Page 2: an open album above three album covers.
class CollectArt extends StatelessWidget {
  const CollectArt({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    final l = context.l10n;
    final small = PmText.labelSm.copyWith(color: c.onSurfaceVariant);

    Widget swatch(Color fill, Color border) => Container(
          width: 20,
          height: 24,
          margin: const EdgeInsets.only(right: 4),
          decoration: BoxDecoration(
            color: fill,
            border: Border.all(color: border),
            borderRadius: BorderRadius.circular(PmRadius.xs),
          ),
        );

    Widget cover(String photo, String name) => Expanded(
          child: Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: c.surfaceLow,
              border: Border.all(color: c.outlineVariant),
              borderRadius: BorderRadius.circular(PmRadius.sm),
            ),
            child: Row(children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(PmRadius.xs),
                child: SizedBox.square(dimension: 24, child: SamplePhoto(photo)),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(name, maxLines: 1, overflow: TextOverflow.ellipsis, style: small.copyWith(color: c.onSurface)),
              ),
            ]),
          ),
        );

    final left = Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: c.surfaceLow,
        border: Border(right: BorderSide(color: c.outlineVariant)),
      ),
      child: Column(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(child: _MiniStamp('coastal_terrace', c.outlineVariant, 3 / 4)),
          const SizedBox(width: 8),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 8),
              child: _MiniStamp('eucalyptus', c.accentSage, 1),
            ),
          ),
        ]),
        Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
          Expanded(child: _MiniStamp('cafe_table', c.accentPeach, 4 / 3)),
          const SizedBox(width: 8),
          Expanded(child: _MiniStamp('friends_pier', c.accentButter, 4 / 3)),
        ]),
        Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text('04', style: small),
            Container(width: 16, height: 1, color: c.outlineVariant),
          ]),
        ),
      ]),
    );

    final right = Container(
      padding: const EdgeInsets.all(12),
      color: c.surface,
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Text(l.travelCollection.toUpperCase(), style: small.copyWith(color: c.primary)),
        const SizedBox(height: 2),
        Text(l.momentsAndPlaces, style: PmText.headlineMd.copyWith(color: c.onSurface)),
        const SizedBox(height: 8),
        _MiniStamp('mountain_lake', c.accentPeach, 4 / 3, padding: 6, paper: c.surfaceLow),
        const SizedBox(height: 10),
        Row(children: [
          swatch(c.accentBlush, c.accentPeach),
          swatch(c.surfaceContainer, c.accentSage),
          swatch(c.surfaceContainer, c.accentButter),
          const SizedBox(width: 2),
          Expanded(child: Text(l.memoriesCount('08').toUpperCase(), style: small)),
        ]),
        const SizedBox(height: 12),
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Text('2026', style: small),
          Text('05', style: small),
        ]),
      ]),
    );

    return PmReveal(
      start: 0,
      length: 650,
      dy: 10,
      scale: .96,
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Stack(clipBehavior: Clip.none, children: [
          DecoratedBox(
            decoration: BoxDecoration(color: c.surfaceLow, boxShadow: _albumShadow),
            child: DecoratedBox(
              position: DecorationPosition.foreground,
              decoration: BoxDecoration(border: Border.all(color: c.outlineVariant)),
              child: Padding(
                padding: const EdgeInsets.all(1),
                child: IntrinsicHeight(
                  child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                    Expanded(child: left),
                    Expanded(child: right),
                  ]),
                ),
              ),
            ),
          ),
          // The fold between the pages.
          Positioned.fill(
            child: Center(
              child: SizedBox(
                width: 20,
                height: double.infinity,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(colors: [
                      c.onSurface.withValues(alpha: 0),
                      c.onSurface.withValues(alpha: .06),
                      c.onSurface.withValues(alpha: 0),
                    ]),
                  ),
                ),
              ),
            ),
          ),
          Positioned(right: 8, top: -12, child: PmStar(size: 16, color: c.accent.withValues(alpha: .7))),
        ]),
        const SizedBox(height: 16),
        Row(children: [
          cover('pastel_street', l.travels),
          const SizedBox(width: 8),
          cover('friends_pier', l.family),
          const SizedBox(width: 8),
          cover('cafe_table', l.moments),
        ]),
      ]),
    );
  }
}

/// Page 3: an album on the phone, and its optional backup.
class BackupArt extends StatelessWidget {
  const BackupArt({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    final l = context.l10n;
    final small = PmText.labelSm.copyWith(color: c.onSurfaceVariant);
    final line = c.onSurfaceVariant.withValues(alpha: .45);

    Widget soft(int start, int length, Widget child) => PmReveal(start: start, length: length, dy: 10, child: child);

    return Column(mainAxisSize: MainAxisSize.min, children: [
      SizedBox(
        width: 328,
        height: 310,
        child: Stack(clipBehavior: Clip.none, children: [
          Positioned.fill(
            child: CustomPaint(
              painter: InkPainter(
                progress: PmTimeline.of(context, 400, 500),
                viewBox: 328,
                paintLines: (_, pen) => pen
                  ..draw(Path()..moveTo(185, 110)..cubicTo(220, 75, 250, 75, 268, 92), line, 1.2, dash: 4, gap: 4)
                  ..draw(Path()..moveTo(276, 150)..cubicTo(276, 188, 252, 212, 224, 222), line, 1.2, dash: 4, gap: 4),
              ),
            ),
          ),
          Positioned(
            left: 0,
            top: 24,
            width: 214,
            child: soft(
              0,
              500,
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: c.surfaceLow,
                  border: Border.all(color: c.outlineVariant),
                  boxShadow: _albumShadow,
                ),
                child: Column(children: [
                  Row(children: [
                    Expanded(child: Text(l.privateAlbum.toUpperCase(), style: small.copyWith(color: c.onSurface))),
                    Icon(Symbols.folder_special, size: 16, color: c.accent),
                  ]),
                  const SizedBox(height: 10),
                  IntrinsicHeight(
                    child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                      Expanded(child: _MiniStamp('coastal_terrace', c.accentPeach, 3 / 4)),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Column(children: [
                          _MiniStamp('friends_pier', c.accentSage, 4 / 3),
                          const SizedBox(height: 8),
                          _MiniStamp('mountain_lake', c.accentButter, 4 / 3),
                        ]),
                      ),
                    ]),
                  ),
                  Container(
                    margin: const EdgeInsets.only(top: 10),
                    padding: const EdgeInsets.only(top: 8),
                    decoration: BoxDecoration(border: Border(top: BorderSide(color: c.outlineVariant))),
                    child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                      Text(l.onDevice, style: small),
                      Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(color: c.accentSage, shape: BoxShape.circle),
                      ),
                    ]),
                  ),
                ]),
              ),
            ),
          ),
          Positioned(
            right: 4,
            top: 48,
            width: 112,
            child: soft(
              250,
              450,
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: c.surface,
                  border: Border.all(color: c.outlineVariant),
                  borderRadius: BorderRadius.circular(PmRadius.md),
                  boxShadow: PmShadows.sm,
                ),
                child: Column(children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(color: c.accentBlush, shape: BoxShape.circle),
                    child: Icon(Symbols.cloud_upload, size: 20, color: c.primary),
                  ),
                  const SizedBox(height: 6),
                  Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                    CustomPaint(size: const Size.square(14), painter: _DriveMarkPainter(c.onSurfaceVariant)),
                    const SizedBox(width: 4),
                    Flexible(child: Text(l.backup, style: small.copyWith(color: c.onSurface))),
                  ]),
                ]),
              ),
            ),
          ),
          Positioned(
            right: 12,
            bottom: 16,
            width: 118,
            child: soft(
              250,
              450,
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: c.surfaceLow,
                  border: Border.all(color: c.outlineVariant),
                  boxShadow: PmShadows.sm,
                ),
                child: Row(children: [
                  Container(
                    width: 28,
                    height: 28,
                    decoration: BoxDecoration(
                      color: c.surface,
                      border: Border.all(color: c.outlineVariant),
                      borderRadius: BorderRadius.circular(PmRadius.sm),
                    ),
                    child: Icon(Symbols.history, size: 16, color: c.primary),
                  ),
                  const SizedBox(width: 8),
                  Expanded(child: Text(l.restore, style: small)),
                ]),
              ),
            ),
          ),
        ]),
      ),
      const SizedBox(height: 16),
      soft(
        250,
        450,
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          decoration: BoxDecoration(
            color: c.surfaceLow,
            border: Border.all(color: c.outlineVariant),
            borderRadius: BorderRadius.circular(PmRadius.full),
          ),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            Icon(Symbols.lock, size: 15, color: c.onSurfaceVariant),
            const SizedBox(width: 6),
            Flexible(child: Text(l.storedOnDevice, style: small)),
          ]),
        ),
      ),
    ]);
  }
}

class _DriveMarkPainter extends CustomPainter {
  _DriveMarkPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 24);
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeJoin = StrokeJoin.round;
    canvas
      ..drawPath(
        Path()
          ..addPolygon(const [
            Offset(8.5, 4), Offset(15.5, 4), Offset(21, 13.5), //
            Offset(17.5, 19.5), Offset(6.5, 19.5), Offset(3, 13.5),
          ], true),
        paint..strokeWidth = 1.6,
      )
      ..drawLine(const Offset(8.5, 4), const Offset(14, 13.5), paint..strokeWidth = 1.3)
      ..drawLine(const Offset(15.5, 4), const Offset(10, 13.5), paint)
      ..drawLine(const Offset(3, 13.5), const Offset(21, 13.5), paint);
  }

  @override
  bool shouldRepaint(_DriveMarkPainter old) => old.color != color;
}

import 'dart:math';
import 'dart:ui' as ui;

import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart' show Bidi;

import '../core/theme/pm_colors.dart';
import '../core/theme/pm_text.dart';
import 'photo_color_matrix.dart';
import 'stamp_design.dart';
import 'stamp_geometry.dart';

/// Draws a stamp at any size, on screen and in exports. Stamps keep their own
/// colours, so the accent chosen in Settings never changes one.
class StampPainter extends CustomPainter {
  StampPainter({required this.design, required this.number, this.photo, this.shadows = const []})
      : geometry = StampGeometry.of(design);

  final StampDesign design;
  final int number;
  final ui.Image? photo;
  final List<BoxShadow> shadows;
  final StampGeometry geometry;

  static const _colors = PmColors();

  @override
  void paint(Canvas canvas, Size size) {
    final g = geometry;
    canvas
      ..save()
      ..scale(size.width / g.size.width);
    for (final s in shadows) {
      final grown = Size(g.size.width + 2 * s.spreadRadius, g.size.height + 2 * s.spreadRadius);
      final spread = Matrix4.translationValues(s.offset.dx - s.spreadRadius, s.offset.dy - s.spreadRadius, 0)
        ..scaleByDouble(grown.width / g.size.width, grown.height / g.size.height, 1, 1);
      canvas.drawPath(g.outline.transform(spread.storage), s.toPaint());
    }
    canvas
      ..drawPath(g.outline, Paint()..color = design.paper)
      ..save()
      ..clipPath(g.outline)
      ..drawPath(g.outline, _stroke(_colors.outlineVariant, 2))
      ..restore();

    if (design.shows(StampLayer.frame)) _paintFrame(canvas);
    _paintPhoto(canvas);
    g.round ? _paintRoundText(canvas) : _paintText(canvas);
    canvas.restore();
  }

  static Paint _stroke(Color color, double width) => Paint()
    ..color = color
    ..style = PaintingStyle.stroke
    ..strokeWidth = width;

  // Frame

  void _paintFrame(Canvas canvas) {
    void line(double inset, double width, Color color, {bool dashed = false}) {
      final rect = geometry.frame.deflate(inset + width / 2);
      final path = Path();
      geometry.round ? path.addOval(rect) : path.addRect(rect);
      canvas.drawPath(dashed ? _dash(path, 5, 3) : path, _stroke(color, width));
    }

    switch (design.frame) {
      case FrameStyle.classic:
        line(0, 1, design.rule);
      case FrameStyle.minimal:
        line(0, 1, _colors.outlineVariant);
      case FrameStyle.double:
        line(0, .75, _colors.onSurface);
        line(2, .75, _colors.onSurface);
      case FrameStyle.ornate:
        line(0, 2, _colors.accent, dashed: true);
    }
  }

  static Path _dash(Path path, double on, double off) {
    final out = Path();
    for (final m in path.computeMetrics()) {
      final step = m.length / (m.length / (on + off)).round();
      for (var i = 0.0; i < m.length - .01; i += step) {
        out.addPath(m.extractPath(i, i + step * on / (on + off)), Offset.zero);
      }
    }
    return out;
  }

  // Photo and what lies on it

  void _paintPhoto(Canvas canvas) {
    final window = geometry.photo;
    canvas.save();
    geometry.round ? canvas.clipPath(Path()..addOval(window)) : canvas.clipRect(window);
    canvas.drawRect(window, Paint()..color = _colors.surfaceContainer);
    final image = photo;
    if (image != null && design.shows(StampLayer.photo)) paintStampPhoto(canvas, design, window, image);
    if (design.showBotanical) _paintBotanical(canvas, window);
    if (design.showPostmark && design.shows(StampLayer.postmark)) _paintPostmark(canvas, window);
    if (design.showBadge && design.badgeText.isNotEmpty) _paintBadge(canvas, window);
    canvas.restore();
  }

  /// The mockup's 80 × 80 SVG at 64, hanging 12 over the bottom-right corner.
  void _paintPostmark(Canvas canvas, Rect window) {
    var corner = window.bottomRight + const Offset(12 - 64, 12 - 64);
    if (geometry.round) {
      // Kept inside the round window instead of being cut in half by it.
      corner = window.center + Offset.fromDirection(pi / 4, window.width / 2 - 24) - const Offset(35.2, 35.2);
    }
    Paint ink(double width) => _stroke(_colors.surface.withValues(alpha: .8), width);
    const center = Offset(44, 44);
    final waves = Path();
    for (final y in [38.0, 44.0]) {
      waves
        ..moveTo(4, y)
        ..cubicTo(14, y - 4, 22, y + 4, 32, y);
    }
    canvas
      ..save()
      ..translate(corner.dx, corner.dy)
      ..scale(.8)
      ..drawPath(_dash(Path()..addOval(Rect.fromCircle(center: center, radius: 24)), 2.5, 2), ink(1.1))
      ..drawCircle(center, 16, ink(.8))
      ..drawPath(waves, ink(.9))
      ..restore();
  }

  void _paintBadge(Canvas canvas, Rect window) {
    const starRoom = 9.0;
    final text = _line(design.badgeText.toUpperCase(), _label(7, _colors.onSurface), window.width - 40 - starRoom);
    final size = Size(text.width + starRoom + 12, 14.5);
    final origin = geometry.round
        ? Offset(window.center.dx - size.width / 2, window.top + 14)
        : window.topLeft + const Offset(8, 8);
    canvas.drawRRect(
      RRect.fromRectAndRadius(origin & size, const Radius.circular(8)),
      Paint()..color = _colors.surface.withValues(alpha: .9),
    );
    text.paint(canvas, origin + Offset(6, (size.height - text.height) / 2));
    final star = Path();
    for (var i = 0; i < 10; i++) {
      final p = Offset.fromDirection(-pi / 2 + i * pi / 5, i.isEven ? 3.2 : 1.35);
      i == 0 ? star.moveTo(p.dx, p.dy) : star.lineTo(p.dx, p.dy);
    }
    canvas.drawPath(
      star.shift(origin + Offset(size.width - 9.2, size.height / 2)),
      Paint()..color = _colors.onSurface,
    );
  }

  /// Two pressed sprigs growing from the bottom-left corner.
  void _paintBotanical(Canvas canvas, Rect window) {
    final root = geometry.round
        ? window.center + Offset.fromDirection(pi * .75, window.width / 2 - 6)
        : window.bottomLeft + const Offset(6, -4);
    for (final (angle, length, color) in [
      (-.38 * pi, 66.0, _colors.accentSage),
      (-.2 * pi, 48.0, _colors.accentPeach),
    ]) {
      canvas
        ..save()
        ..translate(root.dx, root.dy)
        ..rotate(angle);
      final stem = Path()..quadraticBezierTo(length / 2, -5, length, 0);
      canvas.drawPath(stem, _stroke(color, 1)..strokeCap = StrokeCap.round);
      final metric = stem.computeMetrics().single;
      const pairs = 5;
      for (var i = 1; i <= pairs; i++) {
        final at = metric.getTangentForOffset(metric.length * i / pairs)!.position;
        final leaf = 13.0 - i * 1.3;
        for (final side in i == pairs ? [0.0] : [-.75, .75]) {
          canvas
            ..save()
            ..translate(at.dx, at.dy)
            ..rotate(side)
            ..drawPath(
              Path()
                ..quadraticBezierTo(leaf * .5, -leaf * .34, leaf, 0)
                ..quadraticBezierTo(leaf * .5, leaf * .34, 0, 0),
              Paint()..color = color.withValues(alpha: .95),
            )
            ..restore();
        }
      }
      canvas.restore();
    }
  }

  // Text

  String get _topRight => design.topRight ?? 'NO. ${number.toString().padLeft(3, '0')}';

  static TextStyle _label(double size, Color color) => TextStyle(
        fontFamily: PmText.sans,
        fontSize: size,
        height: 1.5,
        letterSpacing: size * .05,
        color: color,
        fontFeatures: const [FontFeature.tabularFigures()],
        leadingDistribution: TextLeadingDistribution.even,
      ).weight(FontWeight.w400);

  TextStyle get _captionStyle {
    final serif = TextStyle(
      fontFamily: PmText.serif,
      fontSize: 15,
      height: 1.25,
      color: _colors.onSurface,
      leadingDistribution: TextLeadingDistribution.even,
    );
    return switch (design.captionFont) {
      CaptionFont.serif => serif,
      CaptionFont.italic => serif.copyWith(fontSize: 16, fontStyle: FontStyle.italic),
      CaptionFont.sans => _label(12, _colors.onSurface).copyWith(height: 1.25).weight(FontWeight.w600),
    };
  }

  String get _caption =>
      design.captionFont == CaptionFont.sans ? design.caption.toUpperCase() : design.caption;

  /// One line that shrinks to 70 % and is then cut with an ellipsis.
  static TextPainter _line(String text, TextStyle wanted, double maxWidth) {
    final style = wanted.copyWith(letterSpacing: letterSpacingFor(text, wanted.letterSpacing));
    final painter = TextPainter(
      text: TextSpan(text: text, style: style),
      textDirection: TextDirection.ltr,
      maxLines: 1,
      ellipsis: '…',
    )..layout();
    if (painter.width <= maxWidth) return painter;
    final scale = max(.7, maxWidth / painter.width * .99);
    return painter
      ..text = TextSpan(
        text: text,
        style: style.copyWith(fontSize: style.fontSize! * scale, letterSpacing: (style.letterSpacing ?? 0) * scale),
      )
      ..layout(maxWidth: max(0, maxWidth));
  }

  void _paintText(Canvas canvas) {
    if (geometry.topRow case final row?) {
      final right = _line(_topRight, _label(8, _colors.onSurface), row.width * .55);
      final left = _line(design.topLeft, _label(8, _colors.onSurfaceVariant), row.width - right.width - 12);
      final y = row.center.dy;
      left.paint(canvas, Offset(row.left + 2, y - left.height / 2));
      right.paint(canvas, Offset(row.right - 2 - right.width, y - right.height / 2));
    }
    if (!design.shows(StampLayer.title)) return;
    final box = geometry.caption;
    final title = _line(_caption, _captionStyle, box.width - 18);
    final date = _line(design.dateMark, _label(7, _colors.onSurfaceVariant), box.width - 18);
    title.paint(canvas, box.topLeft + const Offset(2, 1));
    date.paint(canvas, box.topLeft + Offset(2, box.height - date.height));
    canvas.drawCircle(Offset(box.right - 5, box.center.dy + 1), 3, Paint()..color = design.dot);
  }

  /// A round stamp's text follows the band between the frame and the photo.
  void _paintRoundText(Canvas canvas) {
    final radius = geometry.photo.width / 2;
    if (geometry.topRow != null) {
      final text = [design.topLeft, _topRight].where((s) => s.isNotEmpty).join('  •  ');
      _arc(canvas, text, _label(8, _colors.onSurfaceVariant), radius + 7, top: true);
    }
    if (!design.shows(StampLayer.title)) return;
    _arc(canvas, _caption, _captionStyle.copyWith(fontSize: _captionStyle.fontSize! * .85), radius + 14, top: false);
    _arc(canvas, design.dateMark, _label(6, _colors.onSurfaceVariant), radius + 21, top: false);
    for (final side in [-1, 1]) {
      canvas.drawCircle(
        geometry.photo.center + Offset(side * (radius + 11.5), 0),
        3,
        Paint()..color = design.dot,
      );
    }
  }

  /// Letters along a circle, with their baseline at [radius] from its centre.
  void _arc(Canvas canvas, String text, TextStyle style, double radius, {required bool top}) {
    if (text.isEmpty) return;
    final line = _line(text, style, radius * pi * .8);
    final fitted = line.text!.style!;
    // Where the line was cut, the letters that fit are drawn and then "…".
    var letters = arcPieces(text);
    if (line.didExceedMaxLines) {
      final end = line.getPositionForOffset(Offset(Bidi.detectRtlDirectionality(text) ? fitted.fontSize! : line.width - fitted.fontSize!, 1)).offset;
      letters = arcPieces('${text.substring(0, end).trimRight()}…');
    }
    final glyphs = [
      for (final c in letters)
        TextPainter(text: TextSpan(text: c, style: fitted), textDirection: TextDirection.ltr)..layout(),
    ];
    final total = glyphs.fold(0.0, (sum, p) => sum + p.width);
    final center = geometry.photo.center;
    var along = -total / 2;
    for (final p in glyphs) {
      final angle = (along + p.width / 2) / radius;
      canvas
        ..save()
        ..translate(center.dx, center.dy)
        ..rotate(top ? angle : -angle);
      final baseline = p.computeDistanceToActualBaseline(TextBaseline.alphabetic);
      p.paint(canvas, Offset(-p.width / 2, (top ? -radius : radius) - baseline));
      canvas.restore();
      along += p.width;
    }
  }

  @override
  bool shouldRepaint(StampPainter old) =>
      old.design != design || old.number != number || old.photo != photo || old.shadows != shadows;
}

/// Draws the photo into [window] with the design's framing, turns, flips and
/// colour changes. The caller clips.
void paintStampPhoto(Canvas canvas, StampDesign design, Rect window, ui.Image image) {
  final natural = Size(image.width.toDouble(), image.height.toDouble());
  final rect = placePhoto(design, window, natural).rect;
  final drawn = design.quarterTurns.isOdd ? rect.size.flipped : rect.size;
  final paint = Paint()
    ..filterQuality = FilterQuality.medium
    ..isAntiAlias = true;
  if (design.effect != PhotoEffect.natural) {
    paint.colorFilter = ColorFilter.matrix(photoColorMatrix(design.adjustments, design.tint));
  }
  canvas
    ..save()
    ..translate(rect.center.dx, rect.center.dy)
    ..rotate(design.quarterTurns * pi / 2)
    ..scale(design.flipH ? -1 : 1, design.flipV ? -1 : 1)
    ..drawImageRect(
      image,
      Offset.zero & natural,
      Rect.fromCenter(center: Offset.zero, width: drawn.width, height: drawn.height),
      paint,
    )
    ..restore();
}

/// Only the photo, filling the canvas. Used where the stamp around it is
/// drawn by widgets.
class StampPhotoPainter extends CustomPainter {
  const StampPhotoPainter(this.design, this.photo);

  final StampDesign design;
  final ui.Image? photo;

  @override
  void paint(Canvas canvas, Size size) {
    final image = photo;
    if (image == null) return;
    canvas.clipRect(Offset.zero & size);
    paintStampPhoto(canvas, design, Offset.zero & size, image);
  }

  @override
  bool shouldRepaint(StampPhotoPainter old) => old.design != design || old.photo != photo;
}

final _joined = RegExp(r'[\u0590-\u0DFF\u0F00-\u109F\uFB1D-\uFDFF\uFE70-\uFEFF]');

/// What is turned as one piece along a circle, from left to right: a letter,
/// or a whole word where letters join.
@visibleForTesting
List<String> arcPieces(String text) {
  if (!_joined.hasMatch(text)) return text.characters.toList();
  final words = [for (final m in RegExp(r'\s+|\S+').allMatches(text)) m[0]!];
  return Bidi.detectRtlDirectionality(text) ? words.reversed.toList() : words;
}

import 'package:flutter/material.dart';

import 'left_to_right.dart';
import '../theme/pm_colors.dart';
import '../theme/pm_text.dart';
import 'perforated_paper.dart';

/// The decorative stamps on splash, onboarding and home: perforated paper, a
/// framed photo and a line of text. Real stamps are drawn by `StampView`.
class PaperStamp extends StatelessWidget {
  const PaperStamp({
    super.key,
    required this.width,
    required this.padding,
    required this.photo,
    required this.footer,
    required this.footerGap,
    required this.pitch,
    required this.notchRadius,
    required this.frameColor,
    this.framePadding = 4,
    this.photoAspect = 3 / 4,
    this.paper,
    this.mat,
    this.edgeColor,
    this.ticks = false,
    this.shadows = const [],
  });

  final double width, footerGap, pitch, notchRadius, framePadding, photoAspect;
  final EdgeInsetsGeometry padding;
  final Widget photo, footer;
  final Color frameColor;
  final Color? paper, mat, edgeColor;

  /// Small registration marks on the frame's corners.
  final bool ticks;
  final List<BoxShadow> shadows;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    return LeftToRight(child: SizedBox(
      width: width,
      child: PerforatedPaper(
        color: paper ?? c.surface,
        notchRadius: notchRadius,
        pitch: pitch,
        borderColor: edgeColor ?? c.outlineVariant,
        shadows: shadows,
        child: Padding(
          padding: padding,
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            CustomPaint(
              foregroundPainter: ticks ? _TicksPainter(c.primary) : null,
              child: Container(
                decoration: BoxDecoration(color: mat ?? c.surface, border: Border.all(color: frameColor)),
                padding: EdgeInsets.all(framePadding),
                child: AspectRatio(aspectRatio: photoAspect, child: photo),
              ),
            ),
            SizedBox(height: footerGap),
            // The paper has a fixed size, so its print does not grow with the
            // system text size.
            MediaQuery.withNoTextScaling(
              child: DefaultTextStyle(
                style: PmText.labelSm.copyWith(color: c.onSurfaceVariant),
                maxLines: 1,
                softWrap: false,
                child: footer,
              ),
            ),
          ]),
        ),
      ),
    ));
  }
}

class _TicksPainter extends CustomPainter {
  _TicksPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    // 6 long, drawn just outside the 1 px frame.
    final r = (Offset.zero & size).inflate(.5);
    for (final (x, dx) in [(r.left, 6.0), (r.right, -6.0)]) {
      for (final (y, dy) in [(r.top, 6.0), (r.bottom, -6.0)]) {
        canvas.drawPath(
          Path()
            ..moveTo(x + dx, y)
            ..lineTo(x, y)
            ..lineTo(x, y + dy),
          paint,
        );
      }
    }
  }

  @override
  bool shouldRepaint(_TicksPainter old) => old.color != color;
}

/// A bundled sample photo that fills its box.
class SamplePhoto extends StatelessWidget {
  const SamplePhoto(this.name, {super.key});

  final String name;

  @override
  Widget build(BuildContext context) => ColoredBox(
        color: context.pm.surfaceContainer,
        child: Image.asset(
          'assets/samples/$name.jpg',
          fit: BoxFit.cover,
          width: double.infinity,
          height: double.infinity,
          excludeFromSemantics: true,
        ),
      );
}

/// The four-pointed star beside decorative stamps.
class PmStar extends StatelessWidget {
  const PmStar({super.key, required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) => CustomPaint(size: Size.square(size), painter: _StarPainter(color));
}

class _StarPainter extends CustomPainter {
  _StarPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 24);
    canvas.drawPath(
      Path()
        ..addPolygon(const [
          Offset(12, 2), Offset(13.8, 9.2), Offset(21, 11), Offset(13.8, 12.8), //
          Offset(12, 20), Offset(10.2, 12.8), Offset(3, 11), Offset(10.2, 9.2),
        ], true),
      Paint()..color = color,
    );
  }

  @override
  bool shouldRepaint(_StarPainter old) => old.color != color;
}

/// Line art that draws itself as [progress] goes from 0 to 1, like an SVG
/// stroke-dashoffset animation. [paintLines] gets a pen to draw with.
class InkPainter extends CustomPainter {
  InkPainter({required this.progress, required this.viewBox, required this.paintLines}) : super(repaint: progress);

  final Animation<double> progress;
  final double viewBox;
  final void Function(Canvas canvas, InkPen pen) paintLines;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / viewBox);
    paintLines(canvas, InkPen._(canvas, progress.value));
  }

  @override
  bool shouldRepaint(InkPainter old) => old.progress != progress;
}

class InkPen {
  InkPen._(this._canvas, this.progress);

  final Canvas _canvas;
  final double progress;

  void draw(Path path, Color color, double width, {double dash = 0, double gap = 0}) {
    final paint = Paint()
      ..color = color.withValues(alpha: color.a * progress)
      ..style = PaintingStyle.stroke
      ..strokeCap = dash > 0 ? StrokeCap.butt : StrokeCap.round
      ..strokeWidth = width;
    for (final metric in path.computeMetrics()) {
      final end = metric.length * progress;
      if (dash == 0) {
        _canvas.drawPath(metric.extractPath(0, end), paint);
        continue;
      }
      for (var at = 0.0; at < end; at += dash + gap) {
        _canvas.drawPath(metric.extractPath(at, (at + dash).clamp(0, end)), paint);
      }
    }
  }

  void circle(Offset center, double radius, Color color, double width, {double dash = 0, double gap = 0}) =>
      draw(Path()..addOval(Rect.fromCircle(center: center, radius: radius)), color, width, dash: dash, gap: gap);

  /// A postmark's wave: up, then down, across [width].
  void wave(Offset from, double width, Color color, double strokeWidth, {double height = 10}) => draw(
        Path()
          ..moveTo(from.dx, from.dy)
          ..cubicTo(from.dx + width * .36, from.dy - height, from.dx + width * .64, from.dy + height,
              from.dx + width, from.dy),
        color,
        strokeWidth,
      );
}

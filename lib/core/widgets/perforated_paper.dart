import 'package:flutter/material.dart';

/// Notch centres along the line from [a] to [b]: a whole number of notches, as
/// close to [pitch] apart as fits, starting half a step in so corners stay whole.
List<Offset> perforationsAlong(Offset a, Offset b, double pitch) {
  final count = ((b - a).distance / pitch).round().clamp(1, 1000);
  return [for (var i = 0; i < count; i++) Offset.lerp(a, b, (i + .5) / count)!];
}

/// [rect] with round notches cut out of all four edges.
Path perforatedRect(Rect rect, {required double notchRadius, required double pitch}) {
  final notches = Path();
  for (final (a, b) in [
    (rect.topLeft, rect.topRight),
    (rect.topRight, rect.bottomRight),
    (rect.bottomLeft, rect.bottomRight),
    (rect.topLeft, rect.bottomLeft),
  ]) {
    for (final p in perforationsAlong(a, b, pitch)) {
      notches.addOval(Rect.fromCircle(center: p, radius: notchRadius));
    }
  }
  return Path.combine(PathOperation.difference, Path()..addRect(rect), notches);
}

/// Stamp-shaped paper for the decorative stamps on splash, onboarding and home.
class PerforatedPaper extends StatelessWidget {
  const PerforatedPaper({
    super.key,
    required this.color,
    required this.notchRadius,
    required this.pitch,
    this.borderColor,
    this.shadows = const [],
    required this.child,
  });

  final Color color;
  final double notchRadius, pitch;
  final Color? borderColor;
  final List<BoxShadow> shadows;
  final Widget child;

  @override
  Widget build(BuildContext context) => CustomPaint(
        painter: _PaperPainter(color, notchRadius, pitch, borderColor, shadows),
        child: child,
      );
}

class _PaperPainter extends CustomPainter {
  _PaperPainter(this.color, this.notchRadius, this.pitch, this.borderColor, this.shadows);

  final Color color;
  final double notchRadius, pitch;
  final Color? borderColor;
  final List<BoxShadow> shadows;

  @override
  void paint(Canvas canvas, Size size) {
    final paper = perforatedRect(Offset.zero & size, notchRadius: notchRadius, pitch: pitch);
    for (final s in shadows) {
      canvas.drawPath(paper.shift(s.offset), s.toPaint());
    }
    canvas.drawPath(paper, Paint()..color = color);
    if (borderColor != null) {
      canvas
        ..save()
        ..clipPath(paper)
        ..drawRect(
          (Offset.zero & size).deflate(.5),
          Paint()
            ..color = borderColor!
            ..style = PaintingStyle.stroke,
        )
        ..restore();
    }
  }

  @override
  bool shouldRepaint(_PaperPainter old) =>
      old.color != color ||
      old.notchRadius != notchRadius ||
      old.pitch != pitch ||
      old.borderColor != borderColor ||
      old.shadows != shadows;
}

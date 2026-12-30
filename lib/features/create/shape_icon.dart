import 'package:flutter/widgets.dart';

/// A small dashed stamp outline with its photo window, for the shape buttons.
class ShapeIconPainter extends CustomPainter {
  const ShapeIconPainter({
    required this.outer,
    required this.inner,
    required this.color,
    required this.fillOpacity,
    this.round = false,
    this.strokeWidth = 1.5,
    this.dash = 2,
    this.gap = 2,
  });

  final Rect outer, inner;
  final Color color;
  final double fillOpacity, strokeWidth, dash, gap;
  final bool round;

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path();
    round ? path.addOval(outer) : path.addRRect(RRect.fromRectAndRadius(outer, const Radius.circular(1.5)));
    canvas.drawPath(path, Paint()..color = const Color(0xFFFFFFFF));
    final stroke = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;
    for (final metric in path.computeMetrics()) {
      for (var at = 0.0; at < metric.length; at += dash + gap) {
        canvas.drawPath(metric.extractPath(at, at + dash), stroke);
      }
    }
    final fill = Paint()..color = color.withValues(alpha: fillOpacity);
    round ? canvas.drawOval(inner, fill) : canvas.drawRect(inner, fill);
  }

  @override
  bool shouldRepaint(ShapeIconPainter old) =>
      old.outer != outer || old.color != color || old.fillOpacity != fillOpacity;
}

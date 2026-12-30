import 'package:flutter/material.dart';

/// A CSS `border-dashed`, drawn inside [child]'s edges. A null [color] draws
/// nothing.
class DashedBorder extends StatelessWidget {
  const DashedBorder({super.key, required this.color, this.width = 1, this.radius = 0, required this.child});

  final Color? color;
  final double width, radius;
  final Widget child;

  @override
  Widget build(BuildContext context) => CustomPaint(
        foregroundPainter: color == null ? null : _DashPainter(color!, width, radius),
        child: child,
      );
}

class _DashPainter extends CustomPainter {
  _DashPainter(this.color, this.width, this.radius);

  final Color color;
  final double width, radius;

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..addRRect(RRect.fromRectAndRadius((Offset.zero & size).deflate(width / 2), Radius.circular(radius)));
    // Browsers draw thin dashes three widths long, thicker ones two.
    final dash = width * (width < 3 ? 3 : 2);
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = width;
    for (final metric in path.computeMetrics()) {
      final count = (metric.length / (dash * 2)).round().clamp(1, 1000);
      final step = metric.length / count;
      for (var i = 0; i < count; i++) {
        canvas.drawPath(metric.extractPath(i * step, i * step + step / 2), paint);
      }
    }
  }

  @override
  bool shouldRepaint(_DashPainter old) => old.color != color || old.width != width || old.radius != radius;
}

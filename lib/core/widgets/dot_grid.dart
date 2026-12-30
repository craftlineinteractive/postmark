import 'package:flutter/widgets.dart';

import '../theme/pm_colors.dart';

/// The faint paper dots behind stamps and on album covers.
class DotGrid extends StatelessWidget {
  const DotGrid({super.key, required this.step, required this.child});

  final double step;
  final Widget child;

  @override
  Widget build(BuildContext context) => CustomPaint(
        painter: _DotPainter(step, context.pm.onSurface.withValues(alpha: .05)),
        child: child,
      );
}

class _DotPainter extends CustomPainter {
  _DotPainter(this.step, this.color);

  final double step;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;
    for (var y = step / 2; y < size.height; y += step) {
      for (var x = step / 2; x < size.width; x += step) {
        canvas.drawCircle(Offset(x, y), 1, paint);
      }
    }
  }

  @override
  bool shouldRepaint(_DotPainter old) => old.step != step || old.color != color;
}

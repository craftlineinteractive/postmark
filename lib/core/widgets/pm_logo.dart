import 'package:flutter/material.dart';

import '../theme/pm_colors.dart';

/// The small stamp mark beside the POSTMARK name.
class PmLogo extends StatelessWidget {
  const PmLogo({super.key, this.width = 20, this.color});

  final double width;

  /// The stamp's paper colour; the accent by default.
  final Color? color;

  @override
  Widget build(BuildContext context) => CustomPaint(
        size: Size(width, width * 1.2),
        painter: PmLogoPainter(context.pm, color ?? context.pm.accent),
      );
}

/// Also drawn into the pictures people share.
class PmLogoPainter extends CustomPainter {
  PmLogoPainter(this.colors, this.paper);

  final PmColors colors;
  final Color paper;

  static final _outline = () {
    final notches = Path();
    void notch(double x, double y) => notches.addOval(Rect.fromCircle(center: Offset(x, y), radius: 1));
    for (final x in [7.0, 12.0, 17.0]) {
      notch(x, 2);
      notch(x, 26);
    }
    for (final y in [6.0, 11.0, 16.0, 21.0]) {
      notch(3, y);
      notch(21, y);
    }
    return Path.combine(
      PathOperation.difference,
      Path()..addRect(const Rect.fromLTRB(3, 2, 21, 26)),
      notches,
    );
  }();

  static final _hill = Path()
    ..moveTo(7.5, 19)
    ..cubicTo(9.5, 15.5, 13, 14.5, 16.5, 18)
    ..lineTo(16.5, 21)
    ..lineTo(7.5, 21)
    ..close();

  @override
  void paint(Canvas canvas, Size size) {
    // The artwork is drawn in a 24 × 28 box, fitted and centred.
    final scale = (size.width / 24) < (size.height / 28) ? size.width / 24 : size.height / 28;
    canvas
      ..translate((size.width - 24 * scale) / 2, (size.height - 28 * scale) / 2)
      ..scale(scale);
    final paint = Paint()..isAntiAlias = true;
    canvas
      ..drawPath(_outline, paint..color = paper)
      ..drawRRect(
        RRect.fromRectAndRadius(const Rect.fromLTWH(6, 5.5, 12, 17), const Radius.circular(1)),
        paint..color = colors.surface,
      )
      ..drawPath(_hill, paint..color = colors.accent)
      ..drawCircle(const Offset(14, 10.5), 1.7, paint..color = colors.primary);
  }

  @override
  bool shouldRepaint(PmLogoPainter old) => old.colors != colors || old.paper != paper;
}

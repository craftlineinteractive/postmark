import 'package:flutter/painting.dart';

const _ink = Color(0xFF282522);

/// A CSS `box-shadow`. CSS blurs with sigma = blur / 2, Flutter
/// with sigma = radius × 0.57735 + 0.5, so the radius is converted.
BoxShadow cssShadow(double y, double blur, double opacity, {double spread = 0, Color color = _ink}) =>
    BoxShadow(
      offset: Offset(0, y),
      blurRadius: blur <= 1 ? blur : (blur / 2 - .5) / .57735,
      spreadRadius: spread,
      color: color.withValues(alpha: opacity),
    );

/// A CSS `filter: drop-shadow`, whose blur is twice as wide as a `box-shadow`'s.
BoxShadow cssDropShadow(double y, double blur, double opacity, {Color color = _ink}) =>
    cssShadow(y, blur * 2, opacity, color: color);

abstract final class PmShadows {
  static const _black = Color(0xFF000000);

  static final sm = [cssShadow(1, 2, .05, color: _black)];
  static final md = [
    cssShadow(4, 6, .1, spread: -1, color: _black),
    cssShadow(2, 4, .1, spread: -2, color: _black),
  ];
  static final lg = [
    cssShadow(10, 15, .1, spread: -3, color: _black),
    cssShadow(4, 6, .1, spread: -4, color: _black),
  ];
  static final xl = [
    cssShadow(20, 25, .1, spread: -5, color: _black),
    cssShadow(8, 10, .1, spread: -6, color: _black),
  ];
}

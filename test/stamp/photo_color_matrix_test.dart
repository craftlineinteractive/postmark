import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:postmark/stamp/photo_color_matrix.dart';
import 'package:postmark/stamp/stamp_design.dart';

const _red = Color(0xFFC02010);

List<double> apply(PhotoAdjustments a, Color c) {
  final m = photoColorMatrix(a);
  final v = [c.r * 255, c.g * 255, c.b * 255, c.a * 255, 1.0];
  return [
    for (var row = 0; row < 4; row++)
      [for (var i = 0; i < 5; i++) m[row * 5 + i] * v[i]].reduce((a, b) => a + b).clamp(0, 255),
  ];
}

void main() {
  test('neutral matrix changes nothing', () {
    final out = apply(const PhotoAdjustments(), _red);
    for (final (i, v) in [192, 32, 16, 255].indexed) {
      expect(out[i], closeTo(v, .01));
    }
  });

  test('B&W makes channels equal', () {
    for (final c in [_red, const Color(0xFF123456), const Color(0xFFFFFF00)]) {
      final [r, g, b, a] = apply(PhotoEffect.bw.adjustments, c);
      expect(r, closeTo(g, .6));
      expect(g, closeTo(b, .6));
      expect(a, 255);
    }
  });

  test('brightness 50 halves', () {
    final [r, g, b, _] = apply(const PhotoAdjustments(brightness: 50), const Color(0xFFC8C8C8));
    expect([r, g, b], everyElement(closeTo(100, .01)));
  });

  test('contrast pivots on mid grey', () {
    final [r, g, _, _] = apply(const PhotoAdjustments(contrast: 150), const Color(0xFFC86400));
    expect(r, closeTo(127.5 + (200 - 127.5) * 1.5, .01));
    expect(g, closeTo(127.5 + (100 - 127.5) * 1.5, .01));
  });

  test('warmth moves white towards sepia', () {
    final [r, _, b, _] = apply(const PhotoAdjustments(warmth: 80), const Color(0xFFC8C8C8));
    expect(r, greaterThan(b));
  });
}

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:postmark/core/theme/pm_colors.dart';
import 'package:postmark/core/theme/pm_text.dart';
import 'package:postmark/core/theme/pm_theme.dart';

import '../support/harness.dart';

void main() {
  test('coral matches the mockup tokens', () {
    final c = pmTheme(PmAccent.coral).extension<PmColors>()!;
    expect(c.primary, const Color(0xFFC2503D));
    expect(c.accent, const Color(0xFFE98270));
    expect(c.outlineVariant, const Color(0xFFECE9E3));
  });
  test('accent changes only accent, primary and blush', () {
    final c = pmTheme(PmAccent.teal).extension<PmColors>()!;
    expect(c.primary, const Color(0xFF2D736A));
    expect(c.accentBlush, const Color(0xFFEDF6F5));
    expect(c.onSurface, const Color(0xFF282522));
  });
  test('label style', () {
    expect(PmText.labelMd.fontSize, 12);
    expect(PmText.labelMd.letterSpacing, 1.4);
    expect(PmText.labelMd.height, closeTo(16 / 12, .001));
    expect(PmText.headlineLg.fontFamily, 'InstrumentSerif');
  });
  testWidgets('text scale is clamped to 1.3 and the theme is available', (t) async {
    late double scaled;
    late Color primary;
    await pumpScreen(
      t,
      Builder(builder: (c) {
        scaled = MediaQuery.textScalerOf(c).scale(10);
        primary = c.pm.primary;
        return const SizedBox();
      }),
      textScale: 2,
    );
    expect(scaled, 13);
    expect(primary, const Color(0xFFC2503D));
  });
}

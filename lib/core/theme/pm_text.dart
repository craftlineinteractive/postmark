import 'package:flutter/painting.dart';

/// The mockups' type scale. Colour is left to the caller or the theme.
abstract final class PmText {
  static const serif = 'InstrumentSerif';
  static const sans = 'Manrope';

  static final displayLg = _serif(38, 42, -.4);
  static final displayLgMobile = _serif(32, 36, -.3);
  static final headlineLg = _serif(28, 33, -.2);
  static final headlineMd = _serif(22, 27, 0);
  static final titleMd = _sans(16, 22, .1, FontWeight.w600);
  static final bodyMd = _sans(15, 22, .1, FontWeight.w400);
  static final labelLg = _sans(15, 20, .2, FontWeight.w600);
  static final labelMd = _sans(12, 16, 1.4, FontWeight.w600);
  static final labelSm = _sans(12, 15, .8, FontWeight.w500);

  /// The mockups' 10 px capitals.
  static final labelTiny = _sans(10, 15, .5, FontWeight.w400);

  /// The mockups' 11 px second line in buttons and cards.
  static final bodyTiny = _sans(11, 16.5, 0, FontWeight.w400);

  static TextStyle _serif(double size, double line, double spacing) => TextStyle(
        fontFamily: serif,
        fontSize: size,
        height: line / size,
        letterSpacing: spacing,
        fontWeight: FontWeight.w400,
        leadingDistribution: TextLeadingDistribution.even,
      );

  static TextStyle _sans(double size, double line, double spacing, FontWeight weight) => TextStyle(
        fontFamily: sans,
        fontSize: size,
        height: line / size,
        letterSpacing: spacing,
        leadingDistribution: TextLeadingDistribution.even,
      ).weight(weight);
}

extension PmTextStyle on TextStyle {
  /// Manrope is one variable font, so its weight axis must be set as well.
  TextStyle weight(FontWeight w) =>
      copyWith(fontWeight: w, fontVariations: [FontVariation('wght', w.value.toDouble())]);
}

/// Languages whose marks above and below the letters come loose when letters are spaced.
const unspacedLanguages = {'ar', 'hi', 'bn', 'th'};

final _marks = RegExp(r'[\u0590-\u109F\uFB1D-\uFDFF\uFE70-\uFEFF]');

/// The [spacing] a [text] can take: none in scripts from Hebrew to Burmese.
double? letterSpacingFor(String text, double? spacing) => spacing != null && _marks.hasMatch(text) ? 0 : spacing;

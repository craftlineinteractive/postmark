import 'package:flutter/material.dart';

/// The accent the user picks in Settings. Values come from `settings/code.html`.
enum PmAccent {
  coral(Color(0xFFE98270), Color(0xFFC2503D), Color(0xFFFFF0EB)),
  lavender(Color(0xFFA995D4), Color(0xFF6D56A3), Color(0xFFF4F0FA)),
  sage(Color(0xFF91A98A), Color(0xFF4B6943), Color(0xFFF0F5EE)),
  butter(Color(0xFFE7C56D), Color(0xFF8C6A16), Color(0xFFFBF6E6)),
  rose(Color(0xFFD98DA0), Color(0xFFA34860), Color(0xFFFBF0F3)),
  teal(Color(0xFF66AFA6), Color(0xFF2D736A), Color(0xFFEDF6F5));

  const PmAccent(this.accent, this.primary, this.blush);

  final Color accent, primary, blush;
}

/// The mockups' colour tokens. Only [accent], [primary] and [accentBlush]
/// follow the chosen [PmAccent].
@immutable
class PmColors extends ThemeExtension<PmColors> {
  const PmColors({
    this.primary = const Color(0xFFC2503D),
    this.onPrimary = const Color(0xFFFFFFFF),
    this.accent = const Color(0xFFE98270),
    this.accentBlush = const Color(0xFFFFF0EB),
    this.accentPeach = const Color(0xFFF5C3A8),
    this.accentSage = const Color(0xFFA8B99D),
    this.accentButter = const Color(0xFFF0D995),
    this.surface = const Color(0xFFFFFFFF),
    this.surfaceLow = const Color(0xFFFCFBF8),
    this.surfaceContainer = const Color(0xFFF7F4EE),
    this.surfaceHigh = const Color(0xFFEFECE5),
    this.surfaceHighest = const Color(0xFFE6E2D9),
    this.onSurface = const Color(0xFF282522),
    this.onSurfaceVariant = const Color(0xFF77736E),
    this.outlineVariant = const Color(0xFFECE9E3),
    this.success = const Color(0xFF2E6F4E),
    this.warning = const Color(0xFFA3621B),
    this.error = const Color(0xFFBA1A1A),
  });

  factory PmColors.forAccent(PmAccent a) =>
      PmColors(primary: a.primary, accent: a.accent, accentBlush: a.blush);

  final Color primary, onPrimary;
  final Color accent, accentBlush, accentPeach, accentSage, accentButter;
  final Color surface, surfaceLow, surfaceContainer, surfaceHigh, surfaceHighest;
  final Color onSurface, onSurfaceVariant, outlineVariant;
  final Color success, warning, error;

  @override
  PmColors copyWith({Color? primary, Color? accent, Color? accentBlush}) => PmColors(
        primary: primary ?? this.primary,
        accent: accent ?? this.accent,
        accentBlush: accentBlush ?? this.accentBlush,
      );

  @override
  PmColors lerp(PmColors? other, double t) => other == null
      ? this
      : copyWith(
          primary: Color.lerp(primary, other.primary, t),
          accent: Color.lerp(accent, other.accent, t),
          accentBlush: Color.lerp(accentBlush, other.accentBlush, t),
        );
}

extension PmColorsContext on BuildContext {
  PmColors get pm => Theme.of(this).extension<PmColors>()!;
}

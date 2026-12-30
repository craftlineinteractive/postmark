import 'package:flutter/material.dart';

import 'pm_colors.dart';
import 'pm_text.dart';

/// Corner radii from the mockups.
abstract final class PmRadius {
  static const double xs = 2, sm = 4, base = 8, xl = 12, md = 14, lg = 18, full = 999;
}

ThemeData pmTheme(PmAccent accent) {
  final c = PmColors.forAccent(accent);
  final body = PmText.bodyMd.copyWith(color: c.onSurface);
  return ThemeData(
    brightness: Brightness.light,
    fontFamily: PmText.sans,
    scaffoldBackgroundColor: c.surface,
    colorScheme: ColorScheme.fromSeed(
      seedColor: c.primary,
      primary: c.primary,
      onPrimary: c.onPrimary,
      surface: c.surface,
      // The date picker sits on this one.
      surfaceContainerHigh: c.surface,
      onSurface: c.onSurface,
      onSurfaceVariant: c.onSurfaceVariant,
      outlineVariant: c.outlineVariant,
      error: c.error,
    ),
    textTheme: TextTheme(
      headlineLarge: PmText.headlineLg.copyWith(color: c.onSurface),
      headlineMedium: PmText.headlineMd.copyWith(color: c.onSurface),
      titleMedium: PmText.titleMd.copyWith(color: c.onSurface),
      bodyLarge: body,
      bodyMedium: body,
      labelLarge: PmText.labelLg.copyWith(color: c.onSurface),
      labelMedium: PmText.labelMd.copyWith(color: c.onSurface),
      labelSmall: PmText.labelSm.copyWith(color: c.onSurface),
    ),
    iconTheme: IconThemeData(color: c.onSurface, size: 24, weight: 400, fill: 0, opticalSize: 24, grade: 0),
    textSelectionTheme: TextSelectionThemeData(
      cursorColor: c.primary,
      selectionColor: c.accentPeach,
      selectionHandleColor: c.primary,
    ),
    // The mockups shrink a pressed control instead of showing an ink ripple.
    splashFactory: NoSplash.splashFactory,
    splashColor: Colors.transparent,
    highlightColor: Colors.transparent,
    hoverColor: Colors.transparent,
    extensions: [c],
  );
}

import 'package:flutter/material.dart';

import '../core/theme/pm_colors.dart';
import '../core/theme/pm_theme.dart';
import '../l10n/app_localizations.dart';

/// Applied around every route: keeps the system text scale within 1.0–1.3.
Widget pmAppBuilder(BuildContext context, Widget? child) => MediaQuery.withClampedTextScaling(
      minScaleFactor: 1,
      maxScaleFactor: 1.3,
      child: child!,
    );

class PostmarkApp extends StatelessWidget {
  const PostmarkApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        onGenerateTitle: (c) => AppLocalizations.of(c).appTitle,
        debugShowCheckedModeBanner: false,
        theme: pmTheme(PmAccent.coral),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: pmAppBuilder,
        home: const Scaffold(),
      );
}

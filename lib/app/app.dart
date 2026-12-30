import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/theme/pm_colors.dart';
import '../core/theme/pm_theme.dart';
import '../l10n/app_localizations.dart';
import 'router.dart';

/// Applied around every route: keeps the system text scale within 1.0–1.3.
Widget pmAppBuilder(BuildContext context, Widget? child) => AnnotatedRegion<SystemUiOverlayStyle>(
      // Dark icons, unless a screen asks for light ones over a dark picture.
      value: SystemUiOverlayStyle.dark.copyWith(statusBarColor: Colors.transparent),
      child: MediaQuery.withClampedTextScaling(
        minScaleFactor: 1,
        maxScaleFactor: 1.3,
        child: child!,
      ),
    );

class PostmarkApp extends ConsumerWidget {
  const PostmarkApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) => MaterialApp.router(
        onGenerateTitle: (c) => AppLocalizations.of(c).appTitle,
        debugShowCheckedModeBanner: false,
        theme: pmTheme(PmAccent.coral),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: pmAppBuilder,
        routerConfig: ref.watch(routerProvider),
      );
}

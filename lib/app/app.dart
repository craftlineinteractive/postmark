import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../backup/backup_state.dart';
import '../core/theme/pm_theme.dart';
import '../data/settings_store.dart';
import '../l10n/app_localizations.dart';
import '../premium/premium_controller.dart';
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

Locale _locale(String code) {
  final parts = code.split('_');
  return Locale.fromSubtags(languageCode: parts.first, scriptCode: parts.elementAtOrNull(1));
}

class PostmarkApp extends ConsumerWidget {
  const PostmarkApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // From the start, so that a purchase finished elsewhere is not missed.
    ref.watch(isPremiumProvider);
    // An automatic backup may be due.
    ref.listen(backupProvider, (_, _) {});
    final accent = ref.watch(settingsProvider.select((s) => s.accent));
    final locale = ref.watch(settingsProvider.select((s) => s.localeCode));
    return MaterialApp.router(
        onGenerateTitle: (c) => AppLocalizations.of(c).appTitle,
        debugShowCheckedModeBanner: false,
        theme: pmTheme(accent),
        locale: locale == null ? null : _locale(locale),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: pmAppBuilder,
        routerConfig: ref.watch(routerProvider),
      );
  }
}

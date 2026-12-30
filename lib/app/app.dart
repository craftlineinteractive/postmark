import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../backup/backup_state.dart';
import '../core/theme/pm_text.dart';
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
        // Always here, so that a change of language keeps the screens as they are.
        child: MediaQuery.applyTextStyleOverrides(
          lineHeightScaleFactorOverride: null,
          letterSpacingOverride: unspacedLanguages.contains(Localizations.localeOf(context).languageCode) ? 0 : null,
          wordSpacingOverride: null,
          paragraphSpacingOverride: null,
          child: child!,
        ),
      ),
    );

Locale _locale(String code) {
  final parts = code.split('_');
  return Locale.fromSubtags(languageCode: parts.first, scriptCode: parts.elementAtOrNull(1));
}

/// The first of the phone's languages that the app has, else English.
/// Taiwan, Hong Kong and Macau read Traditional Chinese, also when the phone does not say so.
Locale _phoneLocale(List<Locale>? phone, Iterable<Locale> supported) {
  for (final wanted in phone ?? const <Locale>[]) {
    if (wanted.languageCode == 'zh') {
      final traditional = wanted.scriptCode == null
          ? const {'TW', 'HK', 'MO'}.contains(wanted.countryCode)
          : wanted.scriptCode == 'Hant';
      return _locale(traditional ? 'zh_Hant' : 'zh');
    }
    if (supported.any((l) => l.languageCode == wanted.languageCode)) return Locale(wanted.languageCode);
  }
  return const Locale('en');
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
        localeListResolutionCallback: _phoneLocale,
        builder: pmAppBuilder,
        routerConfig: ref.watch(routerProvider),
      );
  }
}

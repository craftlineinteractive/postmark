import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:postmark/app/app.dart';
import 'package:postmark/app/router.dart';
import 'package:postmark/backup/backup_service.dart';
import 'package:postmark/backup/drive_gateway.dart';
import 'package:postmark/core/theme/pm_colors.dart';
import 'package:postmark/core/theme/pm_theme.dart';
import 'package:postmark/data/draft_store.dart';
import 'package:postmark/features/links/links.dart';
import 'package:postmark/data/photo_import.dart';
import 'package:postmark/data/photo_library.dart';
import 'package:postmark/data/repositories.dart';
import 'package:postmark/data/settings_store.dart';
import 'package:postmark/data/instagram_share.dart';
import 'package:postmark/data/share_service.dart';
import 'package:postmark/data/storage_usage.dart';
import 'package:postmark/features/camera/camera_gateway.dart';
import 'package:postmark/l10n/app_localizations.dart';
import 'package:postmark/premium/store_gateway.dart';
import 'package:postmark/stamp/stamp_exporter.dart';

import 'fake_backup_service.dart';
import 'fake_drive.dart';
import 'fake_store.dart';
import 'fixtures.dart';
import 'memory_drafts.dart';
import 'memory_settings.dart';
import 'sample_camera.dart';
import 'sample_library.dart';
import 'sample_links.dart';
import 'sample_share.dart';

/// The app's stores, in memory.
List<Override> _stores([String? language, MemorySettings? settings]) => [
      settingsProvider.overrideWith((_) => settings ?? (MemorySettings()..localeCode = language)),
      stampRepositoryProvider.overrideWith((ref) => ref.watch(testStampsProvider)),
      collectionRepositoryProvider.overrideWith((ref) => ref.watch(memoryDataProvider).collections),
      draftStoreProvider.overrideWith((ref) => ref.watch(testDraftsProvider)),
      storageUsageProvider.overrideWith((_) async => 0),
      appVersionProvider.overrideWith((_) async => '4.5.6'),
      linkOpenerProvider.overrideWith((ref) => ref.watch(testLinksProvider)),
      photoLibraryProvider.overrideWith((ref) => ref.watch(testLibraryProvider)),
      importPhotoProvider.overrideWith((ref) => ref.watch(testImportProvider)),
      cameraGatewayProvider.overrideWith((ref) => ref.watch(testCameraProvider)),
      instagramShareProvider.overrideWith((ref) => ref.watch(testShareProvider)),
      shareServiceProvider.overrideWith((ref) => ref.watch(testShareProvider)),
      stampExporterProvider.overrideWith((ref) => ref.watch(testShareProvider)),
      backupServiceProvider.overrideWith((ref) => ref.watch(testBackupsProvider)),
      driveGatewayProvider.overrideWith((ref) => ref.watch(testDriveProvider)),
      storeGatewayProvider.overrideWith((ref) => ref.watch(testStoreProvider)),
      importCaptureProvider.overrideWith((ref) => ref.watch(testCaptureProvider)),
    ];

bool _fontsLoaded = false;

/// Loads the bundled fonts, so text is measured as it is on a device.
Future<void> loadAppFonts() async {
  if (_fontsLoaded) return;
  final manifest = jsonDecode(await rootBundle.loadString('FontManifest.json')) as List;
  for (final family in manifest.cast<Map<String, dynamic>>()) {
    final loader = FontLoader(family['family'] as String);
    for (final font in (family['fonts'] as List).cast<Map<String, dynamic>>()) {
      loader.addFont(rootBundle.load(font['asset'] as String));
    }
    await loader.load();
  }
  _fontsLoaded = true;
}

/// The app goes to the background, as when Home is pressed.
void leaveApp(WidgetTester t) => _states(t, [AppLifecycleState.inactive, AppLifecycleState.hidden, AppLifecycleState.paused]);

/// And comes back.
void returnToApp(WidgetTester t) => _states(t, [AppLifecycleState.hidden, AppLifecycleState.inactive, AppLifecycleState.resumed]);

void _states(WidgetTester t, List<AppLifecycleState> states) => states.forEach(t.binding.handleAppLifecycleStateChanged);

/// Sizes the test view and text scale, and restores both afterwards.
void setTestView(WidgetTester t, {required Size size, required double textScale}) {
  t.view.devicePixelRatio = 1;
  t.view.physicalSize = size;
  t.platformDispatcher.textScaleFactorTestValue = textScale;
  addTearDown(t.view.reset);
  addTearDown(t.platformDispatcher.clearTextScaleFactorTestValue);
}

/// Pumps one widget inside the app's theme, strings and providers.
Future<void> pumpScreen(
  WidgetTester t,
  Widget child, {
  Size size = const Size(390, 884),
  double textScale = 1,
  List<Override> overrides = const [],
}) async {
  setTestView(t, size: size, textScale: textScale);
  await t.runAsync(loadAppFonts);
  await t.pumpWidget(ProviderScope(
    overrides: [..._stores(), ...overrides],
    child: MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: pmTheme(PmAccent.coral),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      builder: pmAppBuilder,
      home: Scaffold(body: child),
    ),
  ));
}

/// Pumps the whole app at [initial], in [language], mirrored if [rightToLeft], and returns its router.
Future<GoRouter> pumpApp(
  WidgetTester t, {
  required String initial,
  Size size = const Size(390, 884),
  double textScale = 1,
  bool rightToLeft = false,
  String? language,
  MemorySettings? settings,
  List<Override> overrides = const [],
}) async {
  setTestView(t, size: size, textScale: textScale);
  await t.runAsync(loadAppFonts);
  final router = createRouter(initial: initial);
  addTearDown(router.dispose);
  await t.pumpWidget(ProviderScope(
    key: UniqueKey(),
    overrides: [
      routerProvider.overrideWithValue(router),
      ..._stores(language, settings),
      ...overrides,
    ],
    // Mirrored English, so tests can find their texts.
    child: rightToLeft
        ? MaterialApp.router(
            theme: pmTheme(PmAccent.coral),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            builder: (context, child) =>
                Directionality(textDirection: TextDirection.rtl, child: pmAppBuilder(context, child)),
            routerConfig: router,
          )
        : const PostmarkApp(),
  ));
  await t.pump();
  return router;
}

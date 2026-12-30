import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'app/app.dart';
import 'data/media_store.dart';
import 'data/photo_cleanup.dart';
import 'data/repositories.dart';
import 'data/settings_store.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  LicenseRegistry.addLicense(_fontLicenses);
  final settings = await PrefsSettingsStore.open();
  final support = await getApplicationSupportDirectory();
  final media = MediaStore(Directory(p.join(support.path, 'media')));
  final app = ProviderContainer(
    overrides: [
      settingsProvider.overrideWith((_) => settings),
      mediaStoreProvider.overrideWithValue(media),
    ],
  );
  runApp(UncontrolledProviderScope(container: app, child: const PostmarkApp()));
  // Once the first screens are up.
  await Future<void>.delayed(const Duration(seconds: 5));
  try {
    await cleanUpPhotos(app.read(databaseProvider), media);
  } catch (e) {
    debugPrint('photo clean-up: $e');
  }
}

Stream<LicenseEntry> _fontLicenses() async* {
  for (final font in const ['Manrope', 'InstrumentSerif']) {
    yield LicenseEntryWithLineBreaks([font], await rootBundle.loadString('assets/fonts/$font-OFL.txt'));
  }
}

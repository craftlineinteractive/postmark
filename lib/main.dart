import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'app/app.dart';
import 'data/media_store.dart';
import 'data/settings_store.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  LicenseRegistry.addLicense(_fontLicenses);
  final settings = await PrefsSettingsStore.open();
  final support = await getApplicationSupportDirectory();
  runApp(ProviderScope(
    overrides: [
      settingsProvider.overrideWith((_) => settings),
      mediaStoreProvider.overrideWithValue(MediaStore(Directory(p.join(support.path, 'media')))),
    ],
    child: const PostmarkApp(),
  ));
}

Stream<LicenseEntry> _fontLicenses() async* {
  for (final font in const ['Manrope', 'InstrumentSerif']) {
    yield LicenseEntryWithLineBreaks([font], await rootBundle.loadString('assets/fonts/$font-OFL.txt'));
  }
}

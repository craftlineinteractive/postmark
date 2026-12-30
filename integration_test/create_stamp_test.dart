import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:postmark/app/app.dart';
import 'package:postmark/data/database.dart';
import 'package:postmark/data/media_store.dart';
import 'package:postmark/data/photo_library.dart';
import 'package:postmark/data/repositories.dart';
import 'package:postmark/data/settings_store.dart';

import '../test/support/memory_settings.dart';
import '../test/support/sample_library.dart';

/// The sample photos as real files, so that they are really copied in.
class _FilePhotos extends SamplePhotoLibrary {
  _FilePhotos(this.folder);

  final Directory folder;

  @override
  Future<File> fileOf(LibraryPhoto photo) async {
    final bytes = await rootBundle.load(photo.id);
    return File('${folder.path}/${photo.id.split('/').last}').writeAsBytes(bytes.buffer.asUint8List());
  }
}

/// Everything is real except the photo library. What it keeps goes to a
/// folder of its own, never to the app's.
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('a first stamp, from the first start to its page', (t) async {
    final folder = await Directory.systemTemp.createTemp('pm_integration');
    final database = PostmarkDatabase(NativeDatabase.memory());
    await t.pumpWidget(ProviderScope(
      overrides: [
        settingsProvider.overrideWith((_) => MemorySettings()..localeCode = 'en'),
        databaseProvider.overrideWithValue(database),
        mediaStoreProvider.overrideWithValue(MediaStore(Directory('${folder.path}/media'))),
        photoLibraryProvider.overrideWithValue(_FilePhotos(folder)),
      ],
      child: const PostmarkApp(),
    ));

    Future<void> see(Finder what) async {
      for (var i = 0; i < 150 && what.hitTestable().evaluate().isEmpty; i++) {
        await t.pump(const Duration(milliseconds: 100));
      }
      expect(what.hitTestable(), findsWidgets);
    }

    Future<void> tap(Finder what) async {
      await see(what);
      // Let a page that is still sliding in come to rest.
      for (var i = 0; i < 6; i++) {
        await t.pump(const Duration(milliseconds: 100));
      }
      await t.tap(what.hitTestable().last);
      await t.pump();
    }

    for (final button in ['Continue', 'Continue', 'Get Started']) {
      await tap(find.text(button));
    }
    await tap(find.text('Explore'));
    await see(find.text('Find your style.'));
    // The first card, below the fold.
    await t.scrollUntilVisible(find.text('Sunday Memories'), 200, scrollable: find.byType(Scrollable).hitTestable().first);
    await t.ensureVisible(find.text('Sunday Memories').last);
    await tap(find.text('Sunday Memories'));
    await tap(find.text('Use This Template'));
    await tap(find.bySemanticsLabel(RegExp('^Photo 1')));
    await tap(find.text('Continue'));
    await tap(find.text('Continue to Editor'));
    await tap(find.text('Done'));
    await tap(find.text('New'));
    await see(find.text('Create Collection'));
    await t.enterText(find.byType(TextField).last, 'First Album');
    await tap(find.text('Create Collection'));
    await see(find.text('Location'));
    // The first of the page's two fields; it starts with the template's name.
    await t.enterText(find.byType(TextField).first, 'First Stamp');
    await tap(find.text('Save Stamp'));

    // Its page, and behind it the album.
    await see(find.text('First Stamp'));
    await see(find.text('First Album'));
    final stamp = await database.select(database.stamps).getSingle();
    final album = await database.select(database.collections).getSingle();
    expect((stamp.name, stamp.collectionId, album.name), ('First Stamp', album.id, 'First Album'));
    expect(Directory('${folder.path}/media').listSync(), hasLength(1));
    await tap(find.bySemanticsLabel('Back'));
    await see(find.text('First Stamp'));
    await see(find.bySemanticsLabel('Collection options'));
  });
}

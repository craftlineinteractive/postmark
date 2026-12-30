import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:postmark/backup/backup_service.dart';
import 'package:postmark/data/database.dart';
import 'package:postmark/data/drift_repositories.dart';
import 'package:postmark/data/media_store.dart';
import 'package:postmark/data/models.dart';
import 'package:postmark/stamp/stamp_design.dart';

import '../support/fake_drive.dart';
import '../support/memory_settings.dart';

/// One phone with the real database and photo folder, and a Drive in memory
/// that several phones can share.
class Phone {
  Phone({FakeDrive? drive, DateTime Function()? clock})
      : drive = drive ?? FakeDrive(email: FakeDrive.account),
        folder = Directory.systemTemp.createTempSync('postmark') {
    media = MediaStore(Directory('${folder.path}/media')..createSync());
    service = BackupService(
      drive: this.drive,
      library: DriftLibrary(db),
      media: media,
      settings: settings,
      clock: clock ?? DateTime.now,
      freeSpace: () async => free,
    );
    addTearDown(() async {
      await db.close();
      folder.deleteSync(recursive: true);
    });
  }

  final FakeDrive drive;
  final Directory folder;
  final db = PostmarkDatabase(NativeDatabase.memory());
  final settings = MemorySettings();

  /// Bytes left on the phone; null when it cannot tell.
  int? free;
  late final MediaStore media;
  late final BackupService service;
  late final stamps = DriftStampRepository(db);
  late final collections = DriftCollectionRepository(db);

  /// Puts a photo in the store and returns its hash.
  String photo(String content) {
    final hash = sha256.convert(content.codeUnits).toString();
    media.fileFor(hash).writeAsStringSync(content);
    return hash;
  }

  Future<Stamp> stamp(String name, {String? photoOf, String? album}) => stamps.create(
        name: name,
        date: DateTime(2026, 10, 14),
        location: 'Amalfi, Italy',
        collectionId: album,
        design: StampDesign(photoHash: photo(photoOf ?? name), caption: name, hiddenLayers: const {StampLayer.frame}),
      );

  List<String> uploads() => [for (final c in drive.calls) if (c.startsWith('upload') && c.endsWith('.jpg')) c];

  /// Everything the user has, comparable.
  Future<Object> contents() async {
    final all = await DriftLibrary(db).read();
    return [
      for (final c in all.collections)
        (c.id, c.name, c.description, c.coverStyle, c.coverPhoto, c.tint, c.favourite, c.createdAt, c.updatedAt),
      for (final s in all.stamps)
        (s.id, s.number, s.name, s.date, s.location, s.collectionId, s.favourite, s.design, s.createdAt, s.updatedAt),
      ...photos(),
      ...settings.favouriteTemplates,
    ];
  }

  List<String> photos() => [
        for (final f in media.root.listSync().whereType<File>())
          '${f.uri.pathSegments.last} ${f.readAsStringSync()}',
      ]..sort();
}

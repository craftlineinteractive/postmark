import 'dart:io';

import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:postmark/data/database.dart';
import 'package:postmark/data/draft_store.dart';
import 'package:postmark/data/drift_repositories.dart';
import 'package:postmark/data/media_store.dart';
import 'package:postmark/data/photo_cleanup.dart';
import 'package:postmark/stamp/stamp_design.dart';

void main() {
  late Directory folder;
  late PostmarkDatabase db;
  late MediaStore media;

  setUp(() async {
    folder = Directory.systemTemp.createTempSync('postmark');
    db = PostmarkDatabase(NativeDatabase.memory());
    media = MediaStore(folder);
    for (final name in ['stamp', 'cover', 'draft', 'unused']) {
      media.fileFor(name)
        ..writeAsBytesSync([1])
        ..setLastModifiedSync(DateTime.now().subtract(const Duration(days: 3)));
    }
    await DriftStampRepository(db)
        .create(name: 'x', date: DateTime(2026), design: const StampDesign(photoHash: 'stamp'));
    await DriftCollectionRepository(db).create(name: 'a', coverPhoto: 'cover');
    await DriftDraftStore(db).save(SavedDraft(
      design: const StampDesign(photoHash: 'draft'),
      step: CreateStep.editor,
      takenAt: DateTime(2026),
    ));
  });
  tearDown(() async {
    await db.close();
    folder.deleteSync(recursive: true);
  });

  List<String> left() => [for (final f in folder.listSync()) f.path.split(RegExp(r'[/\\]')).last]..sort();

  test('photos of stamps, covers and the draft stay; the rest goes', () async {
    expect(await cleanUpPhotos(db, media), 1);
    expect(left(), ['cover.jpg', 'draft.jpg', 'stamp.jpg']);
  });

  test('nothing is deleted when a stamp cannot be read', () async {
    await db.update(db.stamps).write(const StampsCompanion(designJson: Value('{broken')));
    await expectLater(cleanUpPhotos(db, media), throwsFormatException);
    expect(left(), hasLength(4));
  });
}

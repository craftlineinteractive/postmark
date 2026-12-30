import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:postmark/data/database.dart';
import 'package:postmark/data/draft_store.dart';
import 'package:postmark/data/drift_repositories.dart';
import 'package:postmark/data/models.dart';
import 'package:postmark/stamp/stamp_design.dart';

import 'repository_contract.dart';

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  Repos repos(PostmarkDatabase db) => (stamps: DriftStampRepository(db), collections: DriftCollectionRepository(db));

  runRepositoryContract(() {
    final db = PostmarkDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    return repos(db);
  });

  test('data survives closing and reopening a file database', () async {
    final folder = Directory.systemTemp.createTempSync('postmark');
    addTearDown(() => folder.deleteSync(recursive: true));
    final file = File('${folder.path}/test.sqlite');
    const design = StampDesign(caption: 'AMALFI COAST', shape: StampShape.circle, photoHash: 'abc', photoScale: 1.5);

    var db = PostmarkDatabase(NativeDatabase(file));
    var (:stamps, :collections) = repos(db);
    final album = await collections.create(
      name: 'Travels',
      description: 'Italy',
      coverStyle: CoverStyle.floral,
      coverPhoto: 'def',
      tint: 4,
    );
    final stamp = await stamps.create(name: 'Steps', date: DateTime(2026, 10, 14), collectionId: album.id, design: design);
    final gone = await stamps.create(name: 'Gone', date: DateTime(2026), design: design);
    await stamps.delete(gone.id);
    await db.close();

    db = PostmarkDatabase(NativeDatabase(file));
    addTearDown(db.close);
    (:stamps, :collections) = repos(db);
    final read = (await stamps.watch(stamp.id).first)!;
    expect((read.design, read.date, read.createdAt), (design, DateTime(2026, 10, 14), stamp.createdAt));
    final c = (await collections.watch(album.id).first)!.collection;
    expect((c.description, c.coverStyle, c.coverPhoto, c.tint), ('Italy', CoverStyle.floral, 'def', 4));
    final next = await stamps.create(name: 'Next', date: DateTime(2026), design: design);
    expect(next.number, gone.number + 1);
  });

  test('two creates at once get different numbers', () async {
    final db = PostmarkDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    final (:stamps, collections: _) = repos(db);
    final made = await Future.wait([
      for (var i = 0; i < 8; i++) stamps.create(name: '$i', date: DateTime(2026), design: const StampDesign()),
    ]);
    expect(made.map((s) => s.number).toSet(), {1, 2, 3, 4, 5, 6, 7, 8});
  });

  test('a stamp cannot be filed in an album that does not exist', () async {
    final db = PostmarkDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    final (:stamps, collections: _) = repos(db);
    await expectLater(
      stamps.create(name: 'x', date: DateTime(2026), collectionId: 'nothing', design: const StampDesign()),
      throwsException,
    );
    expect(await stamps.watchCount().first, 0);
    // The failed stamp did not use up a number.
    expect((await stamps.create(name: 'x', date: DateTime(2026), design: const StampDesign())).number, 1);
  });

  test('an album list updates when its stamps change', () async {
    final db = PostmarkDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    final (:stamps, :collections) = repos(db);
    final album = await collections.create(name: 'Travels');
    final counts = <int>[];
    final sub = collections.watchAll().listen((all) => counts.add(all.single.stampCount));
    await pumpEventQueue();
    final s = await stamps.create(name: 'x', date: DateTime(2026), collectionId: album.id, design: const StampDesign());
    await pumpEventQueue();
    await stamps.move(s.id, null);
    await pumpEventQueue();
    await sub.cancel();
    expect((counts.first, counts.contains(1), counts.last), (0, true, 0));
  });

  test('unsorted stamps reappear at once when their album is deleted', () async {
    final db = PostmarkDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    final (:stamps, :collections) = repos(db);
    final album = await collections.create(name: 'Travels');
    await stamps.create(name: 'x', date: DateTime(2026), collectionId: album.id, design: const StampDesign());
    var unsorted = -1;
    final sub = stamps.watchIn(null).listen((all) => unsorted = all.length);
    await pumpEventQueue();
    expect(unsorted, 0);
    await collections.delete(album.id);
    await pumpEventQueue();
    await sub.cancel();
    expect(unsorted, 1);
  });

  test('a phone with version 1 keeps its stamps and its draft', () async {
    final design = jsonEncode(const StampDesign(caption: 'OLD', photoHash: 'abc').toJson());
    final schema = jsonDecode(File('drift_schemas/drift_schema_v1.json').readAsStringSync()) as Map<String, dynamic>;
    // The file as version 1 left it, from its recorded schema.
    final db = PostmarkDatabase(NativeDatabase.memory(setup: (old) {
      for (final entity in (schema['fixed_sql'] as List).cast<Map<String, dynamic>>()) {
        for (final sql in (entity['sql'] as List).cast<Map<String, dynamic>>()) {
          old.execute(sql['sql'] as String);
        }
      }
      old
        ..execute('INSERT INTO stamps VALUES (?, 7, ?, ?, ?, NULL, 1, ?, 5, 6)', ['s', 'Steps', '2026-10-14', 'Amalfi', design])
        ..execute('INSERT INTO drafts VALUES (?, ?, ?, NULL, 5, 6)', ['active', design, 'save'])
        ..userVersion = 1;
    }));
    addTearDown(db.close);
    final stamp = (await DriftStampRepository(db).watch('s').first)!;
    expect((stamp.number, stamp.name, stamp.design.caption), (7, 'Steps', 'OLD'));
    final drafts = DriftDraftStore(db);
    final draft = (await drafts.load())!;
    expect((draft.design.caption, draft.step, draft.form), ('OLD', CreateStep.save, const SaveForm()));

    final form = SaveForm(name: 'Lake', location: 'Como', date: DateTime(2024, 5, 17), album: (id: null));
    await drafts.save(SavedDraft(design: draft.design, step: draft.step, takenAt: draft.takenAt, form: form));
    expect((await drafts.load())!.form, form);
  });
}

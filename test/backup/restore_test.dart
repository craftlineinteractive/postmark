import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:flutter_test/flutter_test.dart';
import 'package:postmark/backup/backup_service.dart';
import 'package:postmark/backup/drive_gateway.dart';
import 'package:postmark/data/draft_store.dart';
import 'package:postmark/data/drift_repositories.dart';
import 'package:postmark/data/models.dart';
import 'package:postmark/stamp/stamp_design.dart';

import '../support/fake_drive.dart';
import 'backup_rig.dart';

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  /// A phone with two albums, three stamps and a bookmark.
  Future<Phone> full() async {
    final phone = Phone();
    final italy = await phone.collections.create(
      name: 'Italy',
      description: 'Summer',
      coverStyle: CoverStyle.floral,
      coverPhoto: phone.photo('cover'),
      tint: 3,
    );
    await phone.collections.create(name: 'Empty');
    final one = await phone.stamp('one', album: italy.id);
    await phone.stamps.update(one.copyWith(favourite: true));
    await phone.stamp('two', album: italy.id);
    await phone.stamp('loose');
    phone.settings.favouriteTemplates = {'little-blooms'};
    return phone;
  }

  /// Changes the index of the only backup.
  String forge(FakeDrive drive, void Function(Map<String, dynamic> json) change) {
    final MapEntry(key: id, value: (file, bytes)) =
        drive.files.entries.firstWhere((e) => e.value.$1.kind == RemoteKind.backup);
    final json = jsonDecode(utf8.decode(bytes)) as Map<String, dynamic>;
    change(json);
    drive.files[id] = (file, utf8.encode(jsonEncode(json)));
    return id;
  }

  /// Restoring [id] fails with [error] and leaves the phone as it was.
  /// Photos fetched so far may wait beside it if [goesOn].
  Future<void> refuses(Phone phone, String id, Matcher error, {bool goesOn = false}) async {
    final before = await phone.contents();
    await expectLater(phone.service.restore(id), throwsA(error));
    expect(await phone.contents(), before);
    expect(phone.folder.listSync().map((f) => f.uri.pathSegments.lastWhere((s) => s.isNotEmpty)),
        unorderedEquals(['media', if (goesOn) 'restore']));
  }

  test('back up, wipe, restore gives equal albums, stamps, numbers, photos and bookmarks', () async {
    final old = await full();
    final expected = await old.contents();
    final (:entry, skipped: _) = await old.service.backUp();

    final phone = Phone(drive: old.drive);
    final seen = <double>[];
    await phone.service.restore(entry.id, onProgress: seen.add);
    expect(await phone.contents(), expected);
    expect(seen, [...seen]..sort());
    expect(seen.last, 1);
    expect(phone.folder.listSync(), hasLength(1), reason: 'nothing is left of the download');
  });

  test('what was on the phone is replaced', () async {
    final old = await full();
    final expected = await old.contents();
    final (:entry, skipped: _) = await old.service.backUp();

    final phone = Phone(drive: old.drive);
    final gone = await phone.stamp('gone');
    await phone.collections.create(name: 'Gone');
    phone.settings.favouriteTemplates = {'golden-hour'};
    phone.media.fileFor(gone.design.photoHash!).setLastModifiedSync(DateTime(2020));
    await phone.service.restore(entry.id);
    expect(await phone.contents(), expected);
  });

  test('photo with the wrong hash aborts; local data unchanged', () async {
    final old = await full();
    final (:entry, skipped: _) = await old.service.backUp();
    final id = old.drive.files.entries.firstWhere((e) => e.value.$1.kind == RemoteKind.media).key;
    old.drive.files[id] = (old.drive.files[id]!.$1, utf8.encode('broken'));

    final phone = Phone(drive: old.drive);
    await phone.stamp('mine');
    await refuses(phone, entry.id, isA<BackupDamaged>());
  });

  test('a photo missing in Drive aborts', () async {
    final old = await full();
    final (:entry, skipped: _) = await old.service.backUp();
    old.drive.files.removeWhere((_, f) => f.$1.kind == RemoteKind.media);
    final phone = Phone(drive: old.drive);
    await phone.stamp('mine');
    await refuses(phone, entry.id, isA<BackupDamaged>());
  });

  test('losing the connection half way changes nothing', () async {
    final old = await full();
    final (:entry, skipped: _) = await old.service.backUp();
    final phone = Phone(drive: old.drive);
    await phone.stamp('mine');
    var downloads = 0;
    old.drive.onDownload = (_) {
      if (++downloads == 3) throw const DriveOffline();
    };
    await refuses(phone, entry.id, isA<DriveOffline>(), goesOn: true);
  });

  test('failure during the database swap rolls back completely', () async {
    final old = await full();
    await old.service.backUp();
    final id = forge(old.drive, (json) {
      final stamps = json['stamps'] as List;
      (stamps[2] as Map)['number'] = (stamps[0] as Map)['number'];
    });
    final phone = Phone(drive: old.drive);
    final album = await phone.collections.create(name: 'Mine');
    await phone.stamp('mine', album: album.id);
    final before = await phone.contents();
    final next = await phone.stamps.watchNextNumber().first;
    await expectLater(phone.service.restore(id), throwsA(anything));
    final after = await DriftLibrary(phone.db).read();
    expect([for (final s in after.stamps) s.name], ['mine']);
    expect(await phone.stamps.watchNextNumber().first, next);
    // New photos may stay until the clean-up; the old ones are all there.
    expect(phone.photos(), containsAll((before as List).whereType<String>()));
  });

  test('next new stamp number is above every restored and every used number', () async {
    final old = await full();
    final four = await old.stamp('four');
    await old.stamps.delete(four.id);
    final (:entry, skipped: _) = await old.service.backUp();

    final fresh = Phone(drive: old.drive);
    await fresh.service.restore(entry.id);
    expect((await fresh.stamp('next')).number, 5);

    final busy = Phone(drive: old.drive);
    for (var i = 0; i < 9; i++) {
      await busy.stamp('$i');
    }
    await busy.service.restore(entry.id);
    expect((await busy.stamp('next')).number, 10);
  });

  test('manifest version 2 is too new and changes nothing', () async {
    final old = await full();
    await old.service.backUp();
    final id = forge(old.drive, (json) => json
      ..clear()
      ..['version'] = 2);
    final phone = Phone(drive: old.drive);
    await phone.stamp('mine');
    await refuses(phone, id, isA<BackupTooNew>());
  });

  for (final (what, change) in <(String, void Function(Map<String, dynamic>))>[
    ('is not one of ours', (json) => json.clear()),
    ('names a file outside the photo folder', (json) => json['media'] = ['../../databases/x']),
    ('uses a photo it does not list', (json) => json['media'] = <String>[]),
    ('has a stamp in an unknown album', (json) => ((json['stamps'] as List)[0] as Map)['collectionId'] = 'nowhere'),
    ('has a stamp without a number', (json) => ((json['stamps'] as List)[0] as Map).remove('number')),
  ]) {
    test('an index that $what is refused', () async {
      final old = await full();
      await old.service.backUp();
      final id = forge(old.drive, change);
      final phone = Phone(drive: old.drive);
      await phone.stamp('mine');
      await refuses(phone, id, isA<BackupDamaged>());
    });
  }

  test('photos already on the phone are not downloaded again, unless they are broken', () async {
    final phone = await full();
    final (:entry, skipped: _) = await phone.service.backUp();
    phone.media.fileFor(phone.photo('two')).writeAsStringSync('tw');
    phone.drive.calls.clear();
    await phone.service.restore(entry.id);
    expect([for (final c in phone.drive.calls) if (c.endsWith('.jpg')) c], ['download ${phone.photo('two')}.jpg']);
  });

  test('too little free space stops it before the first photo', () async {
    final old = await full();
    final (:entry, skipped: _) = await old.service.backUp();
    final phone = Phone(drive: old.drive)..free = 1000;
    await phone.stamp('mine');
    old.drive.calls.clear();
    await refuses(phone, entry.id, isA<PhoneFull>());
    expect(old.drive.calls.where((c) => c.endsWith('.jpg')), isEmpty);
  });

  test('a draft goes only if it changes a stamp that is gone', () async {
    final old = await full();
    final (:entry, skipped: _) = await old.service.backUp();
    Future<SavedDraft?> after(Phone phone, String? editing) async {
      final drafts = DriftDraftStore(phone.db);
      await drafts.save(SavedDraft(
        design: StampDesign(photoHash: phone.photo('draft')),
        step: CreateStep.editor,
        takenAt: DateTime(2026),
        editingStampId: editing,
      ));
      await phone.service.restore(entry.id);
      return drafts.load();
    }

    final phone = Phone(drive: old.drive);
    expect(await after(phone, null), isNotNull);
    expect(phone.media.fileFor(phone.photo('draft')).existsSync(), isTrue);
    final kept = (await DriftLibrary(phone.db).read()).stamps.first;
    expect(await after(phone, kept.id), isNotNull);
    expect(await after(phone, (await phone.stamp('mine')).id), isNull);
  });

  test('bookmarks of unknown templates are dropped', () async {
    final old = await full();
    await old.service.backUp();
    final id = forge(old.drive, (json) => json['favouriteTemplates'] = ['little-blooms', 'from-the-future']);
    final phone = Phone(drive: old.drive);
    await phone.service.restore(id);
    expect(phone.settings.favouriteTemplates, {'little-blooms'});
  });

  test('left-overs of an interrupted restore are cleared', () async {
    final old = await full();
    final (:entry, skipped: _) = await old.service.backUp();
    final phone = Phone(drive: old.drive);
    File('${phone.folder.path}/restore/half.jpg')
      ..parent.createSync()
      ..writeAsStringSync('x');
    await phone.service.restore(entry.id);
    expect(phone.folder.listSync(), hasLength(1));
  });

  group('an interrupted restore', () {
    List<String> fetched(FakeDrive drive) =>
        [for (final c in drive.calls) if (c.startsWith('download') && c.endsWith('.jpg')) c];

    /// A phone that lost the connection at the third photo of four.
    Future<(Phone, String, Object)> halfWay() async {
      final old = await full();
      final expected = await old.contents();
      final (:entry, skipped: _) = await old.service.backUp();
      final phone = Phone(drive: old.drive);
      var photos = 0;
      old.drive.onDownload = (name) {
        if (name.endsWith('.jpg') && ++photos == 3) throw const DriveOffline();
      };
      await expectLater(phone.service.restore(entry.id), throwsA(isA<DriveOffline>()));
      expect(fetched(old.drive), hasLength(2));
      old.drive
        ..onDownload = null
        ..calls.clear();
      return (phone, entry.id, expected);
    }

    test('goes on with the photos it already has', () async {
      final (phone, id, expected) = await halfWay();
      final seen = <double>[];
      await phone.service.restore(id, onProgress: seen.add);
      expect(fetched(phone.drive), hasLength(2));
      expect(await phone.contents(), expected);
      expect(seen, [...seen]..sort());
      expect(seen[1], greaterThan(.3), reason: 'the bar starts where it was');
      expect(phone.folder.listSync(), hasLength(1), reason: 'nothing is left of the download');
    });

    test('fetches a photo again that was cut off by a kill', () async {
      final (phone, id, expected) = await halfWay();
      final part = Directory('${phone.folder.path}/restore').listSync().whereType<File>().first;
      part.writeAsStringSync('x');
      await phone.service.restore(id);
      expect(fetched(phone.drive), hasLength(3));
      expect(await phone.contents(), expected);
    });

    test('needs room only for what is still to come', () async {
      final (phone, id, expected) = await halfWay();
      final left = phone.drive.files.values.where((f) => f.$1.kind == RemoteKind.media).fold(0, (n, f) => n + f.$1.bytes);
      phone.free = (50 << 20) + left - 1;
      await phone.service.restore(id);
      expect(await phone.contents(), expected);
    });

    test('leaves nothing behind once another backup is restored', () async {
      final (phone, _, _) = await halfWay();
      final other = Phone(drive: phone.drive);
      await other.stamp('other');
      final (:entry, skipped: _) = await other.service.backUp();
      await phone.service.restore(entry.id);
      expect(await phone.contents(), await other.contents());
      expect(phone.folder.listSync(), hasLength(1));
    });
  });
}

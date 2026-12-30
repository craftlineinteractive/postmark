import 'dart:convert';

import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:flutter_test/flutter_test.dart';
import 'package:postmark/backup/backup_service.dart';
import 'package:postmark/backup/drive_gateway.dart';
import 'package:postmark/data/settings_store.dart';
import 'package:postmark/stamp/stamp_design.dart';

import '../support/fake_drive.dart';
import 'backup_rig.dart';

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  test('a backup holds the photos and one index with everything in it', () async {
    final phone = Phone();
    final album = await phone.collections.create(name: 'Italy', coverPhoto: phone.photo('cover'));
    await phone.stamp('one', album: album.id);
    await phone.stamp('two');
    phone.settings.favouriteTemplates = {'little-blooms'};
    final (:entry, :skipped) = await phone.service.backUp();
    expect(skipped, 0);
    expect(phone.uploads(), hasLength(3));
    final [index] = phone.drive.names(RemoteKind.backup);
    expect(index, endsWith('.json'));
    final (file, bytes) = phone.drive.files[entry.id]!;
    final json = jsonDecode(utf8.decode(bytes)) as Map<String, dynamic>;
    expect(json['version'], 1);
    expect((json['stamps'] as List).length, 2);
    expect(json['favouriteTemplates'], ['little-blooms']);
    expect((json['media'] as List).toSet(), {phone.photo('cover'), phone.photo('one'), phone.photo('two')});
    expect(entry.bytes, 'cover'.length + 'one'.length + 'two'.length + file.bytes);
    final [listed] = await phone.service.history();
    expect((listed.id, listed.bytes), (entry.id, entry.bytes));
    expect(listed.time.isAtSameMomentAs(entry.time), isTrue);
  });

  test('second backup with no changes uploads no photos', () async {
    final phone = Phone();
    await phone.stamp('one');
    await phone.service.backUp();
    phone.drive.calls.clear();
    await phone.service.backUp();
    expect(phone.uploads(), isEmpty);
    expect(await phone.service.history(), hasLength(2));
  });

  test('a photo two stamps share goes up once', () async {
    final phone = Phone();
    await phone.stamp('one', photoOf: 'same');
    await phone.stamp('two', photoOf: 'same');
    await phone.service.backUp();
    expect(phone.uploads(), hasLength(1));
  });

  test('manifest is uploaded last; failure on photo 3 of 5 leaves history empty; a retry uploads only the rest',
      () async {
    final phone = Phone();
    for (var i = 0; i < 5; i++) {
      await phone.stamp('photo $i');
    }
    var count = 0;
    phone.drive.onUpload = (_) {
      if (++count == 3) throw const DriveOffline();
    };
    await expectLater(phone.service.backUp(), throwsA(isA<DriveOffline>()));
    expect(await phone.service.history(), isEmpty);
    expect(phone.uploads(), hasLength(2));

    phone.drive.calls.clear();
    await phone.service.backUp();
    expect(phone.uploads(), hasLength(3));
    expect(phone.drive.calls.last, endsWith('.json'));
    expect(await phone.service.history(), hasLength(1));
  });

  test('progress goes up to 1', () async {
    final phone = Phone();
    await phone.stamp('one');
    await phone.stamp('two');
    final seen = <double>[];
    await phone.service.backUp(onProgress: seen.add);
    expect(seen, [...seen]..sort());
    expect(seen.length, greaterThan(1));
    expect(seen.last, 1);
  });

  test('two backups started together run once', () async {
    final phone = Phone();
    await phone.stamp('one');
    final [a, b] = await Future.wait([phone.service.backUp(), phone.service.backUp()]);
    expect(a.entry.id, b.entry.id);
    expect(await phone.service.history(), hasLength(1));
    await phone.service.backUp();
    expect(await phone.service.history(), hasLength(2));
  });

  test('deleting a backup keeps photos another backup uses, and any under 24 h old', () async {
    var now = DateTime.utc(2026, 12, 1);
    final drive = FakeDrive(email: FakeDrive.account)..clock = () => now;
    final phone = Phone(drive: drive, clock: () => now);
    await phone.stamp('kept');
    final old = await phone.stamp('old');
    final first = await phone.service.backUp();
    now = now.add(const Duration(days: 3));
    await phone.stamps.delete(old.id);
    drive.put('${phone.photo('fresh')}.jpg', RemoteKind.media, [1]);
    await phone.service.backUp();

    await phone.service.deleteBackup(first.entry.id);
    expect(await phone.service.history(), hasLength(1));
    expect(drive.names(RemoteKind.media).toSet(), {'${phone.photo('kept')}.jpg', '${phone.photo('fresh')}.jpg'});
  });

  test('a backup just made keeps its photos, also while Drive does not list it yet', () async {
    var now = DateTime.utc(2026, 12, 1);
    final drive = FakeDrive(email: FakeDrive.account)..clock = () => now;
    final phone = Phone(drive: drive, clock: () => now);
    await phone.stamp('one');
    final first = await phone.service.backUp();
    now = now.add(const Duration(days: 3));
    drive.slowList = true;
    await phone.service.backUp();
    await phone.service.deleteBackup(first.entry.id);
    expect(drive.names(RemoteKind.media), hasLength(1));
  });

  test('no photo is deleted while another backup cannot be read', () async {
    var now = DateTime.utc(2026, 12, 1);
    final drive = FakeDrive(email: FakeDrive.account)..clock = () => now;
    final phone = Phone(drive: drive, clock: () => now);
    await phone.stamp('one');
    final first = await phone.service.backUp();
    drive.put('newer.json', RemoteKind.backup, utf8.encode('{"version": 2}'));
    now = now.add(const Duration(days: 3));
    await phone.service.deleteBackup(first.entry.id);
    expect(await phone.service.history(), hasLength(1));
    expect(drive.names(RemoteKind.media), hasLength(1));
  });

  test('stamp whose photo file is missing is skipped with a warning, the rest is backed up', () async {
    final phone = Phone();
    await phone.collections.create(name: 'Album', coverPhoto: '0' * 64);
    await phone.stamp('good');
    final lost = await phone.stamp('lost');
    final broken = await phone.stamp('broken');
    phone.media.fileFor(lost.design.photoHash!).deleteSync();
    phone.media.fileFor(broken.design.photoHash!).writeAsStringSync('brok');
    final (:entry, :skipped) = await phone.service.backUp();
    expect(skipped, 2);
    final json = jsonDecode(utf8.decode(phone.drive.files[entry.id]!.$2)) as Map<String, dynamic>;
    expect([for (final s in json['stamps'] as List) (s as Map)['name']], ['good']);
    expect((json['collections'] as List).single, containsPair('coverPhoto', null));
    expect(phone.uploads(), hasLength(1));
  });

  test('a photo lost on the phone but still in Drive keeps its stamp', () async {
    final phone = Phone();
    final s = await phone.stamp('one');
    await phone.service.backUp();
    phone.media.fileFor(s.design.photoHash!).deleteSync();
    expect((await phone.service.backUp()).skipped, 0);
  });

  test('a stamp without a photo of the user\'s own is backed up', () async {
    final phone = Phone();
    await phone.stamps.create(name: 'x', date: DateTime(2026), design: const StampDesign());
    final result = await phone.service.backUp();
    expect(result.skipped, 0);
    expect(phone.uploads(), isEmpty);
  });

  test('nothing to back up', () async {
    final phone = Phone();
    expect(await phone.service.isEmpty(), isTrue);
    await phone.collections.create(name: 'Album');
    expect(await phone.service.isEmpty(), isFalse);
  });

  test('due: never backed up, a day or a week ago; not when the clock was set back', () {
    final now = DateTime.utc(2026, 12, 10, 12);
    bool due(Duration? ago, BackupFrequency f) => isBackupDue(ago == null ? null : now.subtract(ago), f, now);
    expect(due(null, BackupFrequency.weekly), isTrue);
    expect(due(const Duration(hours: 23), BackupFrequency.daily), isFalse);
    expect(due(const Duration(hours: 24), BackupFrequency.daily), isTrue);
    expect(due(const Duration(days: 6), BackupFrequency.weekly), isFalse);
    expect(due(const Duration(days: 7), BackupFrequency.weekly), isTrue);
    expect(due(const Duration(days: -2), BackupFrequency.daily), isFalse);
  });
}

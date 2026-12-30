import 'dart:io';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;
import 'package:uuid/uuid.dart';

import '../core/clock.dart';
import '../data/drift_repositories.dart';
import '../data/free_space.dart';
import '../data/media_store.dart';
import '../data/photo_cleanup.dart';
import '../data/repositories.dart';
import '../data/settings_store.dart';
import '../stamp/template_catalog.dart';
import 'backup_manifest.dart';
import 'drive_gateway.dart';

export 'backup_manifest.dart' show BackupDamaged, BackupTooNew;

/// A backup in the user's Drive.
@immutable
class BackupEntry {
  const BackupEntry({required this.id, required this.time, required this.bytes});

  /// Of its index file in Drive.
  final String id;
  final DateTime time;

  /// With its photos, also those it shares with other backups.
  final int bytes;
}

/// [skipped] stamps were left out, as their photo is gone or broken.
typedef BackupResult = ({BackupEntry entry, int skipped});

/// The phone has no room for the photos of a backup.
class PhoneFull implements Exception {
  const PhoneFull();
}

/// Whether an automatic backup should run now.
bool isBackupDue(DateTime? last, BackupFrequency frequency, DateTime now) {
  if (last == null) return true;
  final wait = switch (frequency) {
    BackupFrequency.daily => const Duration(days: 1),
    BackupFrequency.weekly => const Duration(days: 7),
  };
  return now.difference(last) >= wait;
}

/// Backs the collection up to Drive. Each photo goes up once; each backup is
/// a small index of them, which goes up last. Everything here throws a
/// [DriveFailure] when Drive does not work.
class BackupService {
  BackupService({
    required this._drive,
    required this._library,
    required this._media,
    required this._settings,
    required this._clock,
    required this._freeSpace,
  });

  final DriveGateway _drive;
  final DriftLibrary _library;
  final MediaStore _media;
  final SettingsStore _settings;
  final DateTime Function() _clock;
  final Future<int?> Function() _freeSpace;

  Future<BackupResult>? _running;

  /// The photos of each backup made since the app was opened, as Drive may not
  /// list a new backup at once.
  final _justMade = <String, Set<String>>{};

  Future<bool> isEmpty() async {
    final all = await _library.read();
    return all.stamps.isEmpty && all.collections.isEmpty;
  }

  /// A second call while one is running joins it.
  Future<BackupResult> backUp({void Function(double progress)? onProgress}) =>
      _running ??= _backUp(onProgress ?? (_) {}).whenComplete(() => _running = null);

  Future<BackupResult> _backUp(void Function(double) onProgress) async {
    onProgress(0);
    final all = await _library.read();
    final remote = {for (final f in await _drive.list(RemoteKind.media)) p.basenameWithoutExtension(f.name): f.bytes};

    // Photo by photo, its size; those that must go up apart.
    final sizes = <String, int>{}, missing = <String, int>{};
    for (final photo in BackupManifest.photosOf(all.collections, all.stamps)) {
      if (remote[photo] case final bytes?) {
        sizes[photo] = bytes;
      } else if (await _intactSize(photo) case final bytes?) {
        sizes[photo] = missing[photo] = bytes;
      }
    }
    final total = missing.values.fold(0, (a, b) => a + b);
    var done = 0;
    for (final MapEntry(key: photo, value: bytes) in missing.entries) {
      await _drive.upload(_media.fileFor(photo), name: '$photo.jpg', kind: RemoteKind.media);
      done += bytes;
      onProgress(.99 * done / total);
    }

    bool has(String? photo) => photo == null || isBundledPhoto(photo) || sizes.containsKey(photo);
    final stamps = [for (final s in all.stamps) if (has(s.design.photoHash)) s];
    final collections = [
      for (final c in all.collections) has(c.coverPhoto) ? c : c.copyWith(coverPhoto: () => null),
    ];
    final media = BackupManifest.photosOf(collections, stamps);
    final manifest = BackupManifest(
      id: const Uuid().v4(),
      createdAt: _clock(),
      bytes: media.fold(0, (sum, photo) => sum + sizes[photo]!),
      lastNumber: all.lastNumber,
      collections: collections,
      stamps: stamps,
      favouriteTemplates: _settings.favouriteTemplates,
      media: media,
    );
    final entry = await _uploadIndex(manifest);
    _justMade[entry.id] = media;
    onProgress(1);
    return (entry: entry, skipped: all.stamps.length - stamps.length);
  }

  /// The photo's size, or null if it is not what its name says.
  Future<int?> _intactSize(String photo) async {
    final file = _media.fileFor(photo);
    if (!await file.exists() || await _hash(file) != photo) return null;
    return file.length();
  }

  static Future<String> _hash(File file) async => '${await sha256.bind(file.openRead()).first}';

  Future<BackupEntry> _uploadIndex(BackupManifest manifest) => _inTemp((folder) async {
        final json = manifest.encode();
        final file = await File(p.join(folder.path, 'index.json')).writeAsBytes(json);
        final bytes = manifest.bytes + json.length;
        final id = await _drive.upload(file, name: '${manifest.id}.json', kind: RemoteKind.backup, props: {
          'createdAt': manifest.createdAt.toUtc().toIso8601String(),
          'bytes': '$bytes',
        });
        return BackupEntry(id: id, time: manifest.createdAt, bytes: bytes);
      });

  static Future<T> _inTemp<T>(Future<T> Function(Directory folder) work) async {
    final folder = await Directory.systemTemp.createTemp('backup');
    try {
      return await work(folder);
    } finally {
      await folder.delete(recursive: true);
    }
  }

  /// Newest first.
  Future<List<BackupEntry>> history() async => [
        for (final f in await _drive.list(RemoteKind.backup))
          BackupEntry(
            id: f.id,
            time: (DateTime.tryParse(f.props['createdAt'] ?? '') ?? f.createdAt).toLocal(),
            bytes: int.tryParse(f.props['bytes'] ?? '') ?? f.bytes,
          ),
      ]..sort((a, b) => b.time.compareTo(a.time));

  /// Its photos go too, unless another backup needs them.
  Future<void> deleteBackup(String id) async {
    await _drive.delete(id);
    _justMade.remove(id);
    try {
      await _deleteUnusedPhotos();
    } catch (e) {
      // The backup is gone; the next deletion takes the photos as well.
      debugPrint('photos in Drive: $e');
    }
  }

  Future<void> _deleteUnusedPhotos() async {
    final used = {for (final photos in _justMade.values) ...photos};
    for (final f in await _drive.list(RemoteKind.backup)) {
      used.addAll((await _readIndex(f.id)).media);
    }
    // A newer one may belong to a backup that is still being made.
    final limit = _clock().subtract(const Duration(hours: 24));
    for (final f in await _drive.list(RemoteKind.media)) {
      if (!used.contains(p.basenameWithoutExtension(f.name)) && f.createdAt.isBefore(limit)) await _drive.delete(f.id);
    }
  }

  /// What must stay free besides the photos.
  static const _spareBytes = 50 << 20;

  /// Puts a backup in place of the collection on the phone. All of it is
  /// fetched and checked before anything changes, and whatever fails leaves
  /// the phone as it was. Throws [BackupTooNew], [BackupDamaged] or
  /// [PhoneFull], or a [DriveFailure]. After a [DriveFailure], or if the app is
  /// closed, the next restore goes on with the photos fetched so far.
  Future<void> restore(String id, {void Function(double progress)? onProgress}) async {
    final staging = _media.stagingFolder;
    Future<void> clear() async {
      if (await staging.exists()) await staging.delete(recursive: true);
    }

    onProgress?.call(0);
    var goesOn = false;
    try {
      final manifest = await _readIndex(id);
      final photos = await _download(manifest, staging, onProgress ?? (_) {});
      for (final MapEntry(key: photo, value: file) in photos.entries) {
        await _media.root.create(recursive: true);
        await file.rename(_media.fileFor(photo).path);
      }
      try {
        await _library.replaceAll((
          collections: manifest.collections,
          stamps: manifest.stamps,
          lastNumber: manifest.lastNumber,
        ));
      } catch (e) {
        throw BackupDamaged(e);
      }
      final known = {for (final t in templateCatalog) t.id};
      _settings.favouriteTemplates = manifest.favouriteTemplates.intersection(known);
    } on DriveFailure {
      goesOn = true;
      rethrow;
    } on FileSystemException catch (e) {
      if (e.osError?.errorCode == _noSpaceLeft) throw const PhoneFull();
      rethrow;
    } finally {
      if (!goesOn) await clear();
    }
    try {
      await cleanUpPhotos(_library.db, _media);
    } catch (e) {
      debugPrint('photo clean-up: $e');
    }
    onProgress?.call(1);
  }

  /// Linux's ENOSPC.
  static const _noSpaceLeft = 28;

  /// The photos this phone does not have, whole and checked, in [staging].
  /// Those an interrupted restore left there are used again.
  Future<Map<String, File>> _download(
    BackupManifest manifest,
    Directory staging,
    void Function(double) onProgress,
  ) async {
    final needed = [for (final photo in manifest.media) if (await _intactSize(photo) == null) photo];
    if (needed.isEmpty) return const {};
    final photos = {for (final photo in needed) photo: File(p.join(staging.path, '$photo.jpg'))};
    final missing = <String>[];
    var done = 0;
    for (final MapEntry(key: photo, value: file) in photos.entries) {
      if (await file.exists() && await _hash(file) == photo) {
        done += await file.length();
      } else {
        missing.add(photo);
      }
    }
    if (missing.isEmpty) return photos;
    final remote = {for (final f in await _drive.list(RemoteKind.media)) p.basenameWithoutExtension(f.name): f};
    var toCome = 0;
    for (final photo in missing) {
      toCome += (remote[photo] ?? (throw BackupDamaged('photo $photo is gone'))).bytes;
    }
    if (await _freeSpace() case final free? when free < toCome + _spareBytes) throw const PhoneFull();

    final total = max(done + toCome, 1);
    if (done > 0) onProgress(.99 * done / total);
    await staging.create(recursive: true);
    for (final photo in missing) {
      final RemoteFile(:id, :bytes) = remote[photo]!;
      final file = photos[photo]!;
      await _drive.download(id, file);
      if (await _hash(file) != photo) throw BackupDamaged('photo $photo is broken');
      done += bytes;
      onProgress(.99 * done / total);
    }
    return photos;
  }

  Future<BackupManifest> _readIndex(String id) => _inTemp((folder) async {
        final file = File(p.join(folder.path, 'index.json'));
        await _drive.download(id, file);
        return BackupManifest.decode(await file.readAsBytes());
      });
}

final backupServiceProvider = Provider<BackupService>((ref) => BackupService(
      drive: ref.watch(driveGatewayProvider),
      library: DriftLibrary(ref.watch(databaseProvider)),
      media: ref.watch(mediaStoreProvider),
      settings: ref.read(settingsProvider),
      clock: ref.watch(clockProvider),
      freeSpace: ref.watch(freeSpaceProvider),
    ));

import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;
import 'package:uuid/uuid.dart';

import '../core/clock.dart';
import '../data/drift_repositories.dart';
import '../data/media_store.dart';
import '../data/repositories.dart';
import '../data/settings_store.dart';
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
  });

  final DriveGateway _drive;
  final DriftLibrary _library;
  final MediaStore _media;
  final SettingsStore _settings;
  final DateTime Function() _clock;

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

  Future<void> restore(String id, {void Function(double progress)? onProgress}) => throw UnimplementedError();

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
    ));

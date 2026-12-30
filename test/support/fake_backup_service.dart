import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:postmark/backup/backup_service.dart';

/// The backups in a test. A test can put its own here.
final testBackupsProvider = Provider<BackupService>((_) => FakeBackupService());

/// Remembers backups without files or a database.
class FakeBackupService implements BackupService {
  FakeBackupService({List<BackupEntry> entries = const [], this.work = Duration.zero}) : entries = [...entries];

  /// Newest first.
  final List<BackupEntry> entries;

  /// How long backing up and restoring take.
  Duration work;

  /// Thrown by everything while set.
  Object? failure;
  int skipped = 0;
  bool empty = false;
  DateTime Function() clock = DateTime.now;
  int backUps = 0;
  final restored = <String>[];

  Future<void> _work(void Function(double)? onProgress) async {
    onProgress?.call(0);
    await Future<void>.delayed(work ~/ 2);
    onProgress?.call(.4);
    await Future<void>.delayed(work ~/ 2);
    if (failure case final failure?) throw failure;
  }

  @override
  Future<bool> isEmpty() async => empty;

  @override
  Future<BackupResult> backUp({void Function(double)? onProgress}) async {
    backUps++;
    await _work(onProgress);
    final entry = BackupEntry(id: 'backup$backUps', time: clock(), bytes: 512);
    entries.insert(0, entry);
    return (entry: entry, skipped: skipped);
  }

  @override
  Future<List<BackupEntry>> history() async => failure == null ? [...entries] : throw failure!;

  @override
  Future<void> deleteBackup(String id) async =>
      failure == null ? entries.removeWhere((b) => b.id == id) : throw failure!;

  @override
  Future<void> restore(String id, {void Function(double)? onProgress}) async {
    await _work(onProgress);
    restored.add(id);
  }
}

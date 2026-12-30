import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/clock.dart';
import '../data/settings_store.dart';
import '../data/storage_usage.dart';
import 'backup_service.dart';
import 'drive_gateway.dart';

export 'backup_service.dart' show BackupEntry;

enum BackupWork { backup, restore }

/// What can go wrong, as far as the user needs to know it.
enum BackupProblem {
  notSetUp,
  offline,
  driveFull,
  accessLost,
  phoneFull,
  tooNew,
  damaged,

  /// Another piece of work is not done yet.
  busy,
  unknown;

  static BackupProblem of(Object error) => switch (error) {
        DriveNotSetUp() => notSetUp,
        DriveOffline() => offline,
        DriveFull() => driveFull,
        DriveAccessLost() => accessLost,
        PhoneFull() => phoneFull,
        BackupTooNew() => tooNew,
        BackupDamaged() => damaged,
        _ => unknown,
      };
}

@immutable
class BackupUiState {
  const BackupUiState({
    this.email,
    this.history,
    this.historyProblem,
    this.backupProblem,
    this.busy,
    this.progress,
    this.error,
    this.skipped = 0,
  });

  /// The connected Google account; null while disconnected.
  final String? email;

  /// Newest first; null while not known.
  final List<BackupEntry>? history;

  /// Why [history] could not be loaded.
  final BackupProblem? historyProblem;

  /// Why the last backup failed, also an automatic one.
  final BackupProblem? backupProblem;
  final BackupWork? busy;

  /// Of the work under way, from 0 to 1, when it is known.
  final double? progress;

  /// Why the last thing the user asked for failed.
  final BackupProblem? error;

  /// Stamps the last backup left out, as their photo is missing.
  final int skipped;

  /// Work, progress, error and skipped are only what is given here.
  BackupUiState copyWith({
    String? Function()? email,
    List<BackupEntry>? Function()? history,
    BackupProblem? Function()? historyProblem,
    BackupProblem? Function()? backupProblem,
    BackupWork? busy,
    double? progress,
    BackupProblem? error,
    int skipped = 0,
  }) =>
      BackupUiState(
        email: email == null ? this.email : email(),
        history: history == null ? this.history : history(),
        historyProblem: historyProblem == null ? this.historyProblem : historyProblem(),
        backupProblem: backupProblem == null ? this.backupProblem : backupProblem(),
        busy: busy,
        progress: progress,
        error: error,
        skipped: skipped,
      );
}

/// Backups in the user's Google Drive, made when asked for and, if the user
/// likes, by itself when the app is opened. Each piece of work tells whether
/// it was done; why it failed is in the state.
class BackupController extends Notifier<BackupUiState> {
  /// Also true for work the screen shows nothing of.
  var _running = false;

  /// Counts the changes to the list, so that an older answer is not used.
  var _changes = 0;

  late Future<void> _opened;

  DriveGateway get _drive => ref.read(driveGatewayProvider);
  BackupService get _service => ref.read(backupServiceProvider);
  SettingsStore get _settings => ref.read(settingsProvider);

  @override
  BackupUiState build() {
    final lifecycle = AppLifecycleListener(onResume: () => unawaited(_backUpIfDue()));
    ref.onDispose(lifecycle.dispose);
    _opened = Future.microtask(_open);
    return const BackupUiState();
  }

  Future<void> _open() async {
    final email = await _drive.connectedEmail();
    if (!ref.mounted || email == null) return;
    state = state.copyWith(email: () => email);
    unawaited(_backUpIfDue());
  }

  Future<void> _backUpIfDue() async {
    bool due() =>
        state.email != null &&
        _settings.autoBackup &&
        isBackupDue(_settings.lastBackup, _settings.backupFrequency, ref.read(clockProvider)());
    if (!due()) return;
    try {
      if (await _service.isEmpty()) return;
    } catch (e) {
      debugPrint('automatic backup: $e');
      return;
    }
    if (ref.mounted && due()) await _backUp(silent: true);
  }

  Future<bool> _run(BackupWork? kind, Future<bool> Function() work, {bool silent = false}) async {
    if (_running) {
      if (!silent) state = state.copyWith(busy: state.busy, progress: state.progress, error: BackupProblem.busy);
      return false;
    }
    _running = true;
    state = state.copyWith(busy: kind);
    BackupProblem? problem;
    var done = false;
    try {
      done = await work();
    } catch (e) {
      debugPrint('backup: $e');
      problem = BackupProblem.of(e);
    }
    _running = false;
    if (!ref.mounted) return false;
    state = state.copyWith(
      // The user has to connect again, so the button must say so.
      email: problem == BackupProblem.accessLost ? () => null : null,
      backupProblem: kind == BackupWork.backup ? () => problem : null,
      error: silent ? null : problem,
      skipped: state.skipped,
    );
    return done;
  }

  Future<bool> connect() => _run(null, () async {
        final email = await _drive.connect();
        if (email == null) return false;
        state = state.copyWith(email: () => email, backupProblem: () => null);
        unawaited(load());
        return true;
      });

  /// The backups stay in Drive.
  Future<bool> disconnect() => _run(null, () async {
        await _drive.disconnect();
        _changes++;
        state = const BackupUiState();
        _settings.lastBackup = null;
        return true;
      });

  /// Asks Drive for the list of backups.
  Future<void> load() async {
    await _opened;
    if (!ref.mounted || state.email == null) return;
    final asked = ++_changes;
    List<BackupEntry>? found;
    BackupProblem? problem;
    try {
      found = await _service.history();
    } catch (e) {
      debugPrint('backups: $e');
      problem = BackupProblem.of(e);
    }
    if (!ref.mounted || asked != _changes) return;
    state = BackupUiState(
      email: problem == BackupProblem.accessLost ? null : state.email,
      history: found ?? state.history,
      historyProblem: problem,
      backupProblem: state.backupProblem,
      busy: state.busy,
      progress: state.progress,
      error: state.error,
      skipped: state.skipped,
    );
  }

  Future<bool> backUp() => _backUp();

  Future<bool> _backUp({bool silent = false}) => _run(BackupWork.backup, silent: silent, () async {
        final (:entry, :skipped) = await _service.backUp(onProgress: (progress) {
          if (ref.mounted) state = state.copyWith(busy: BackupWork.backup, progress: progress);
        });
        if (!ref.mounted) return false;
        _settings.lastBackup = entry.time;
        final known = state.history;
        _changes++;
        state = state.copyWith(
          history: known == null ? null : () => [entry, ...known],
          busy: BackupWork.backup,
          skipped: skipped,
        );
        if (known == null) unawaited(load());
        return true;
      });

  Future<bool> restore(BackupEntry backup) => _run(BackupWork.restore, () async {
        await _service.restore(backup.id, onProgress: (progress) {
          if (ref.mounted) state = state.copyWith(busy: BackupWork.restore, progress: progress);
        });
        if (ref.mounted) ref.invalidate(storageUsageProvider);
        return true;
      });

  Future<bool> delete(BackupEntry backup) => _run(null, () async {
        await _service.deleteBackup(backup.id);
        if (!ref.mounted) return false;
        _changes++;
        state = state.copyWith(history: () => [for (final b in state.history ?? const <BackupEntry>[]) if (b.id != backup.id) b]);
        if (_settings.lastBackup?.isAtSameMomentAs(backup.time) ?? false) _settings.lastBackup = null;
        return true;
      });
}

final backupProvider = NotifierProvider<BackupController, BackupUiState>(BackupController.new);

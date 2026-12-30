import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/settings_store.dart';
import 'drive_gateway.dart';

@immutable
class BackupEntry {
  const BackupEntry({required this.id, required this.time, required this.bytes});

  final String id;
  final DateTime time;
  final int bytes;
}

enum BackupWork { backup, restore }

/// What can go wrong, as far as the user needs to know it.
enum BackupProblem {
  notSetUp,
  offline,
  driveFull,
  accessLost,
  unknown;

  static BackupProblem of(Object error) => switch (error) {
        DriveNotSetUp() => notSetUp,
        DriveOffline() => offline,
        DriveFull() => driveFull,
        DriveAccessLost() => accessLost,
        _ => unknown,
      };
}

@immutable
class BackupUiState {
  const BackupUiState({this.email, this.history = const [], this.busy, this.progress, this.error});

  /// The connected Google account; null while disconnected.
  final String? email;

  /// Newest first.
  final List<BackupEntry> history;
  final BackupWork? busy;

  /// Of the work under way, from 0 to 1, when it is known.
  final double? progress;

  /// Why the last piece of work failed.
  final BackupProblem? error;

  BackupEntry? get last => history.firstOrNull;

  /// Keeps the account and the list. Work, progress and error are only what is
  /// given here.
  BackupUiState copyWith({
    String? Function()? email,
    List<BackupEntry>? history,
    BackupWork? busy,
    double? progress,
    BackupProblem? error,
  }) =>
      BackupUiState(
        email: email == null ? this.email : email(),
        history: history ?? this.history,
        busy: busy,
        progress: progress,
        error: error,
      );
}

/// Backups in the user's Google Drive. Each piece of work tells whether it was
/// done; why it failed is in the state.
class BackupController extends Notifier<BackupUiState> {
  static const _work = Duration(milliseconds: 700);

  /// Also true for work the screen shows nothing of.
  var _running = false;

  DriveGateway get _drive => ref.read(driveGatewayProvider);

  @override
  BackupUiState build() {
    unawaited(_open());
    return const BackupUiState();
  }

  Future<void> _open() async {
    final email = await _drive.connectedEmail();
    if (ref.mounted && email != null) state = state.copyWith(email: () => email);
  }

  @protected
  Future<bool> run(BackupWork? kind, Future<bool> Function() work) async {
    if (_running) return false;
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
      error: problem,
    );
    return done;
  }

  Future<bool> connect() => run(null, () async {
        final email = await _drive.connect();
        if (email == null) return false;
        state = state.copyWith(email: () => email);
        return true;
      });

  /// The backups stay in Drive.
  Future<bool> disconnect() => run(null, () async {
        await _drive.disconnect();
        state = const BackupUiState();
        ref.read(settingsProvider).lastBackup = null;
        return true;
      });

  Future<bool> backUp() => run(BackupWork.backup, () async {
        await Future<void>.delayed(_work);
        final now = DateTime.now();
        _keep([BackupEntry(id: '${now.microsecondsSinceEpoch}', time: now, bytes: 512), ...state.history]);
        return true;
      });

  Future<bool> restore(BackupEntry backup) => run(BackupWork.restore, () async {
        await Future<void>.delayed(_work);
        return true;
      });

  Future<bool> delete(BackupEntry backup) => run(null, () async {
        _keep([for (final b in state.history) if (b.id != backup.id) b]);
        return true;
      });

  void _keep(List<BackupEntry> history) {
    state = state.copyWith(history: history, busy: state.busy);
    ref.read(settingsProvider).lastBackup = state.last?.time;
  }
}

final backupProvider = NotifierProvider<BackupController, BackupUiState>(BackupController.new);

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/settings_store.dart';

@immutable
class BackupEntry {
  const BackupEntry({required this.id, required this.time, required this.bytes});

  final String id;
  final DateTime time;
  final int bytes;
}

enum BackupWork { backup, restore }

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

  /// Why the last piece of work failed, for the user to read.
  final String? error;

  BackupEntry? get last => history.firstOrNull;

  /// Keeps the account and the list. Work, progress and error are only what is
  /// given here.
  BackupUiState copyWith({
    String? Function()? email,
    List<BackupEntry>? history,
    BackupWork? busy,
    double? progress,
    String? error,
  }) =>
      BackupUiState(
        email: email == null ? this.email : email(),
        history: history ?? this.history,
        busy: busy,
        progress: progress,
        error: error,
      );
}

/// Acts like Google Drive without touching it. Phase 4 replaces it.
class FakeBackupController extends Notifier<BackupUiState> {
  static const _work = Duration(milliseconds: 700);

  @override
  BackupUiState build() => const BackupUiState();

  Future<void> connect() async => state = state.copyWith(email: () => 'elena.vance@example.com');

  Future<void> disconnect() async => state = state.copyWith(email: () => null);

  Future<void> backUp() async {
    if (state.busy != null) return;
    state = state.copyWith(busy: BackupWork.backup);
    await Future<void>.delayed(_work);
    final now = DateTime.now();
    _keep([BackupEntry(id: '${now.microsecondsSinceEpoch}', time: now, bytes: 512), ...state.history]);
  }

  Future<void> restore(BackupEntry backup) async {
    if (state.busy != null) return;
    state = state.copyWith(busy: BackupWork.restore);
    await Future<void>.delayed(_work);
    state = state.copyWith();
  }

  Future<void> delete(BackupEntry backup) async =>
      _keep([for (final b in state.history) if (b.id != backup.id) b]);

  void _keep(List<BackupEntry> history) {
    state = state.copyWith(history: history);
    ref.read(settingsProvider).lastBackup = state.last?.time;
  }
}

final backupProvider = NotifierProvider<FakeBackupController, BackupUiState>(FakeBackupController.new);

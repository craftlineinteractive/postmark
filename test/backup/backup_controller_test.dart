import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:postmark/backup/backup_service.dart' show backupServiceProvider;
import 'package:postmark/backup/backup_state.dart';
import 'package:postmark/backup/drive_gateway.dart';
import 'package:postmark/core/clock.dart';
import 'package:postmark/data/settings_store.dart';

import '../support/fake_backup_service.dart';
import '../support/fake_drive.dart';
import '../support/memory_settings.dart';

void main() {
  final binding = TestWidgetsFlutterBinding.ensureInitialized();

  var now = DateTime.utc(2026, 12, 10);
  late FakeDrive drive;
  late FakeBackupService service;
  late MemorySettings settings;
  late ProviderContainer app;

  setUp(() {
    drive = FakeDrive(email: FakeDrive.account);
    service = FakeBackupService()..clock = () => now;
    settings = MemorySettings()
      ..autoBackup = true
      ..backupFrequency = BackupFrequency.daily;
  });

  Future<void> settle() async {
    for (var i = 0; i < 5; i++) {
      await Future<void>.delayed(Duration.zero);
    }
  }

  Future<void> launch() async {
    app = ProviderContainer(overrides: [
      settingsProvider.overrideWith((_) => settings),
      driveGatewayProvider.overrideWithValue(drive),
      backupServiceProvider.overrideWithValue(service),
      clockProvider.overrideWithValue(() => now),
    ]);
    addTearDown(app.dispose);
    app.listen(backupProvider, (_, _) {});
    await settle();
  }

  Future<void> comeBack() async {
    for (final s in [
      AppLifecycleState.inactive, AppLifecycleState.hidden, AppLifecycleState.paused, //
      AppLifecycleState.hidden, AppLifecycleState.inactive, AppLifecycleState.resumed,
    ]) {
      binding.handleAppLifecycleStateChanged(s);
    }
    await settle();
  }

  BackupUiState state() => app.read(backupProvider);
  BackupController controller() => app.read(backupProvider.notifier);

  test('automatic backup runs at launch, and on coming back once a day has passed', () async {
    await launch();
    expect(service.backUps, 1);
    expect(settings.lastBackup, now);
    await comeBack();
    expect(service.backUps, 1);
    now = now.add(const Duration(hours: 24));
    await comeBack();
    expect(service.backUps, 2);
  });

  for (final (why, prepare) in <(String, void Function())>[
    ('it is off', () => settings.autoBackup = false),
    ('Drive is not connected', () => drive.email = null),
    ('the last one is recent', () => settings.lastBackup = now.subtract(const Duration(hours: 3))),
    ('there is nothing to back up', () => service.empty = true),
  ]) {
    test('no automatic backup when $why', () async {
      prepare();
      await launch();
      expect(service.backUps, 0);
    });
  }

  test('an automatic backup that fails shows only in the status, until one works', () async {
    service.failure = const DriveOffline();
    await launch();
    expect((state().error, state().backupProblem), (null, BackupProblem.offline));
    expect(settings.lastBackup, isNull);
    service.failure = null;
    await comeBack();
    expect(state().backupProblem, isNull);
    expect(settings.lastBackup, now);
  });

  test('losing the permission asks to connect again', () async {
    service.failure = const DriveAccessLost();
    await launch();
    expect((state().email, state().backupProblem), (null, BackupProblem.accessLost));
    service.failure = null;
    expect(await controller().connect(), isTrue);
    expect(state().email, FakeDrive.account);
  });

  test('the list of backups: unknown, then loaded, or why it cannot be', () async {
    settings.autoBackup = false;
    service.entries.add(BackupEntry(id: 'a', time: now, bytes: 9));
    service.failure = const DriveOffline();
    await launch();
    expect((state().history, state().historyProblem), (null, null));
    await controller().load();
    expect((state().history, state().historyProblem), (null, BackupProblem.offline));
    service.failure = null;
    await controller().load();
    expect((state().history!.single.id, state().historyProblem), ('a', null));
  });

  test('a list asked for before a backup does not hide the new one', () async {
    settings.autoBackup = false;
    await launch();
    final loading = controller().load();
    await controller().backUp();
    await loading;
    await settle();
    expect(state().history, hasLength(1));
  });

  test('deleting the last backup forgets its date; deleting an older one does not', () async {
    settings.autoBackup = false;
    await launch();
    await controller().backUp();
    await settle();
    final first = state().history!.single;
    now = now.add(const Duration(hours: 1));
    await controller().backUp();
    await controller().delete(first);
    expect(settings.lastBackup, now);
    await controller().delete(state().history!.single);
    expect(settings.lastBackup, isNull);
    expect(state().history, isEmpty);
  });

  test('disconnecting forgets the account, the list and the date', () async {
    await launch();
    expect(await controller().disconnect(), isTrue);
    expect((state().email, state().history, settings.lastBackup, drive.email), (null, null, null, null));
  });

  test('one piece of work at a time', () async {
    settings.autoBackup = false;
    await launch();
    service.work = const Duration(milliseconds: 20);
    final first = controller().backUp();
    expect(await controller().backUp(), isFalse);
    expect(await controller().disconnect(), isFalse);
    expect(await first, isTrue);
    expect(service.backUps, 1);
  });
}

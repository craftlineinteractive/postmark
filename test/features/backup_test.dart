import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:postmark/backup/backup_service.dart' hide BackupEntry;
import 'package:postmark/backup/backup_state.dart';
import 'package:postmark/backup/drive_gateway.dart';
import 'package:postmark/core/config.dart';
import 'package:postmark/core/widgets/pm_controls.dart';
import 'package:postmark/data/settings_store.dart';

import '../support/fake_backup_service.dart';
import '../support/fake_drive.dart';
import '../support/harness.dart';
import '../support/memory_settings.dart';

void main() {
  const wait = Duration(seconds: 1);

  Future<ProviderContainer> open(
    WidgetTester t, {
    Size size = const Size(390, 884),
    double scale = 1,
    FakeDrive? drive,
    FakeBackupService? backups,
  }) async {
    await pumpApp(t, initial: '/backup', size: size, textScale: scale, overrides: [
      if (drive != null) testDriveProvider.overrideWithValue(drive),
      testBackupsProvider.overrideWithValue(backups ?? FakeBackupService(work: const Duration(milliseconds: 700))),
    ]);
    await t.pumpAndSettle();
    return ProviderScope.containerOf(t.element(find.byType(Scaffold).first), listen: false);
  }

  Future<void> tap(WidgetTester t, Finder f) async {
    await t.tap(f);
    await t.pumpAndSettle();
  }

  Future<ProviderContainer> withBackup(WidgetTester t) async {
    final scope = await open(t);
    await tap(t, find.text('Connect Drive'));
    await t.tap(find.text('Back Up Now'));
    await t.pump(wait);
    await t.pumpAndSettle();
    return scope;
  }

  testWidgets('Back Up Now while disconnected says "Connect Google Drive first to back up"', (t) async {
    final scope = await open(t);
    expect(find.text('Not connected'), findsOneWidget);
    await tap(t, find.text('Back Up Now'));
    expect(find.text('Connect Google Drive first to back up'), findsOneWidget);
    expect(scope.read(backupProvider).history, isNull);
    expect(find.text('No backups yet.'), findsOneWidget);
  });

  testWidgets('connecting shows the account, and Disconnect forgets it', (t) async {
    final scope = await open(t);
    await tap(t, find.text('Connect Drive'));
    expect(find.text(scope.read(backupProvider).email!), findsOneWidget);
    expect(find.text('Connected'), findsOneWidget);
    expect(find.text('Google Drive connected'), findsOneWidget);
    await tap(t, find.text('Disconnect'));
    expect(scope.read(backupProvider).email, isNull);
    expect(find.text('Connect Drive'), findsOneWidget);
  });

  testWidgets('an account connected earlier is still there', (t) async {
    await open(t, drive: FakeDrive(email: FakeDrive.account));
    expect(find.text(FakeDrive.account), findsOneWidget);
    expect(find.text('Disconnect'), findsOneWidget);
  });

  testWidgets('changing your mind while connecting says nothing', (t) async {
    await open(t, drive: FakeDrive()..cancels = true);
    await tap(t, find.text('Connect Drive'));
    expect(find.text('Not connected'), findsOneWidget);
    expect(find.byKey(const ValueKey('toast')), findsNothing);
  });

  for (final (failure, text) in const [
    (DriveNotSetUp(), "Google Drive backup isn't available in this version yet."),
    (DriveOffline(), 'No internet connection. Try again when you are online.'),
    (DriveAccessLost(), 'Google Drive needs your permission. Connect it again.'),
    (DriveUnknown(), 'Something went wrong with Google Drive. Try again later.'),
  ]) {
    testWidgets('connecting fails with ${failure.runtimeType}: "$text"', (t) async {
      await open(t, drive: FakeDrive()..failure = failure);
      await tap(t, find.text('Connect Drive'));
      expect(find.text(text), findsOneWidget);
      expect(find.text('Not connected'), findsOneWidget);
      expect(find.text('Google Drive connected'), findsNothing);
    });
  }

  testWidgets('the app as built, without a client id, cannot connect', (t) async {
    expect(googleServerClientId, isEmpty, reason: 'once it is set, delete this test');
    final app = ProviderContainer(overrides: [settingsProvider.overrideWith((_) => MemorySettings())]);
    addTearDown(app.dispose);
    await expectLater(app.read(driveGatewayProvider).connect(), throwsA(isA<DriveNotSetUp>()));
  });

  testWidgets('a backup shows its progress, then joins the list once', (t) async {
    final scope = await open(t);
    expect(find.text('Never'), findsOneWidget);
    await tap(t, find.text('Connect Drive'));
    await t.tap(find.text('Back Up Now'));
    await t.pump();
    expect(find.text('Backing up...'), findsOneWidget);
    await t.pump(const Duration(milliseconds: 400));
    expect(find.text('Backing up... 40%'), findsOneWidget);
    await t.tap(find.text('Backing up... 40%'));
    await t.pump(wait);
    await t.pumpAndSettle();
    expect(find.text('Backup saved to Google Drive'), findsOneWidget);
    expect(find.text('Never'), findsNothing);
    expect(find.text('1 backup'), findsOneWidget);
    expect(find.text('Success'), findsNWidgets(2));
    expect(scope.read(settingsProvider).lastBackup, scope.read(backupProvider).history!.first.time);
  });

  for (final (failure, text) in const <(Object, String)>[
    (DriveFull(), 'Your Google Drive is full.'),
    (DriveOffline(), 'No internet connection. Try again when you are online.'),
  ]) {
    testWidgets('a backup that fails with $failure says why, in the status too', (t) async {
      final backups = FakeBackupService();
      await open(t, backups: backups);
      await tap(t, find.text('Connect Drive'));
      backups.failure = failure;
      await tap(t, find.text('Back Up Now'));
      expect(find.text(text), findsNWidgets(2), reason: 'the message and the status');
      expect(find.text('Failed'), findsOneWidget);
      expect(find.text('Backup saved to Google Drive'), findsNothing);
    });
  }

  testWidgets('stamps left out of a backup are counted', (t) async {
    await open(t, backups: FakeBackupService()..skipped = 2);
    await tap(t, find.text('Connect Drive'));
    await tap(t, find.text('Back Up Now'));
    expect(find.text('Backup saved without 2 stamps whose photos are missing'), findsOneWidget);
  });

  testWidgets('a list that cannot be loaded says why and can be tried again', (t) async {
    final backups = FakeBackupService(entries: [BackupEntry(id: 'a', time: DateTime(2026, 12), bytes: 2048)])
      ..failure = const DriveOffline();
    await open(t, drive: FakeDrive(email: FakeDrive.account), backups: backups);
    expect(find.text('No backups yet.'), findsNothing);
    expect(find.text('No internet connection. Try again when you are online.'), findsOneWidget);
    backups.failure = null;
    await tap(t, find.text('Try Again'));
    expect(find.text('1 backup'), findsOneWidget);
    expect(find.text('2.0 KB'), findsNWidgets(2));
  });

  testWidgets('frequency row appears only when Automatic Backup is on', (t) async {
    final scope = await open(t);
    final settings = scope.read(settingsProvider);
    expect(find.text('Frequency'), findsNothing);
    await tap(t, find.byType(PmSwitch));
    expect(settings.autoBackup, isTrue);
    expect(find.text('Automatic backup enabled'), findsOneWidget);
    expect(find.text('Frequency'), findsOneWidget);
    expect(settings.backupFrequency, BackupFrequency.weekly);
    await tap(t, find.text('Daily'));
    expect(settings.backupFrequency, BackupFrequency.daily);
    expect(find.text('Backup frequency: Daily'), findsOneWidget);
    await tap(t, find.byType(PmSwitch));
    expect(find.text('Frequency'), findsNothing);
  });

  testWidgets('restore dialog cannot be dismissed while restoring', (t) async {
    final backups = FakeBackupService(entries: [BackupEntry(id: 'a', time: DateTime(2026, 12), bytes: 9)], work: const Duration(seconds: 3));
    await open(t, drive: FakeDrive(email: FakeDrive.account), backups: backups);
    await tap(t, find.bySemanticsLabel('Backup actions'));
    await tap(t, find.text('Restore'));
    expect(find.text('Restore Backup'), findsOneWidget);
    await t.tap(find.text('Restore'));
    await t.pump();
    expect(find.text('Restoring stamps & collections...'), findsOneWidget);
    await t.pump(const Duration(milliseconds: 1600));
    expect(find.text('40%'), findsOneWidget);
    expect(find.text('Cancel'), findsNothing);

    await t.tapAt(const Offset(10, 100));
    await t.pump(const Duration(milliseconds: 400));
    expect(find.text('Restore Backup'), findsOneWidget);
    await t.binding.handlePopRoute();
    await t.pump(const Duration(milliseconds: 400));
    expect(find.text('Restore Backup'), findsOneWidget);

    await t.pump(const Duration(seconds: 2));
    await t.pumpAndSettle();
    expect(find.text('Restore Backup'), findsNothing);
    expect(find.text('Collection restored successfully'), findsOneWidget);
  });

  for (final (failure, text) in const <(Object, String)>[
    (BackupTooNew(), 'Update POSTMARK to restore this backup'),
    (BackupDamaged('x'), "This backup is damaged and can't be restored. Your collection is unchanged."),
    (PhoneFull(), "There isn't enough free space on this phone."),
    (DriveOffline(), 'No internet connection. Try again when you are online.'),
  ]) {
    testWidgets('a restore that fails: "$text"', (t) async {
      final backups = FakeBackupService(entries: [BackupEntry(id: 'a', time: DateTime(2026, 12), bytes: 9)]);
      await open(t, drive: FakeDrive(email: FakeDrive.account), backups: backups);
      backups.failure = failure;
      await tap(t, find.bySemanticsLabel('Backup actions'));
      await tap(t, find.text('Restore'));
      await tap(t, find.text('Restore'));
      expect(find.text(text), findsOneWidget);
      expect(find.text('Collection restored successfully'), findsNothing);
      expect(find.text('Success'), findsNWidgets(2), reason: 'the backups themselves are fine');
    });
  }

  testWidgets('while a backup runs, restoring says to wait', (t) async {
    final backups = FakeBackupService(entries: [BackupEntry(id: 'a', time: DateTime(2026, 12), bytes: 9)]);
    await open(t, drive: FakeDrive(email: FakeDrive.account), backups: backups);
    await tap(t, find.bySemanticsLabel('Backup actions'));
    await tap(t, find.text('Restore'));
    backups.work = const Duration(seconds: 2);
    final running = ProviderScope.containerOf(t.element(find.byType(Scaffold).first), listen: false)
        .read(backupProvider.notifier)
        .backUp();
    await t.tap(find.text('Restore'));
    await t.pump(const Duration(milliseconds: 500));
    expect(find.text('Please wait until the backup is done.'), findsOneWidget);
    expect(find.text('Collection restored successfully'), findsNothing);
    expect(backups.restored, isEmpty);
    await t.pump(const Duration(seconds: 2));
    expect(await running, isTrue);
    await t.pumpAndSettle(const Duration(seconds: 1));
  });

  testWidgets('Cancel leaves the collection alone', (t) async {
    final scope = await withBackup(t);
    await tap(t, find.bySemanticsLabel('Backup actions'));
    await tap(t, find.text('Restore'));
    await tap(t, find.text('Cancel'));
    expect(find.text('Restore Backup'), findsNothing);
    expect(scope.read(backupProvider).busy, isNull);
  });

  testWidgets('Delete removes the backup from the list', (t) async {
    final scope = await withBackup(t);
    await tap(t, find.bySemanticsLabel('Backup actions'));
    await tap(t, find.text('Delete'));
    expect(find.text('Backup deleted'), findsOneWidget);
    expect(find.text('No backups yet.'), findsOneWidget);
    expect(find.text('Never'), findsOneWidget);
    expect(scope.read(settingsProvider).lastBackup, isNull);
  });

  testWidgets('backup fits a small phone with large text', (t) async {
    await open(t, size: const Size(360, 640), scale: 1.3);
    await tap(t, find.byType(PmSwitch));
    await tap(t, find.text('Connect Drive'));
    expect(t.takeException(), isNull);
  });
}

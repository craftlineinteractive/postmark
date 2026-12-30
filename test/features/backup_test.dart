import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:postmark/backup/backup_state.dart';
import 'package:postmark/core/widgets/pm_controls.dart';
import 'package:postmark/data/settings_store.dart';

import '../support/harness.dart';

/// Refuses every backup.
class _FailingBackup extends FakeBackupController {
  @override
  Future<void> backUp() async => state = state.copyWith(error: 'Google Drive is full');
}

void main() {
  const wait = Duration(seconds: 1);
  final spinner = find.text('Backing up...');

  Future<ProviderContainer> open(
    WidgetTester t, {
    Size size = const Size(390, 884),
    double scale = 1,
    FakeBackupController Function()? controller,
  }) async {
    await pumpApp(t, initial: '/backup', size: size, textScale: scale, overrides: [
      if (controller != null) backupProvider.overrideWith(controller),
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
    expect(scope.read(backupProvider).history, isEmpty);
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

  testWidgets('a backup shows its progress, then joins the list once', (t) async {
    final scope = await open(t);
    expect(find.text('Never'), findsOneWidget);
    await tap(t, find.text('Connect Drive'));
    await t.tap(find.text('Back Up Now'));
    await t.pump();
    expect(spinner, findsOneWidget);
    await t.tap(spinner);
    await t.pump(wait);
    await t.pumpAndSettle();
    expect(find.text('Backup saved to Google Drive'), findsOneWidget);
    expect(find.text('Never'), findsNothing);
    expect(find.text('1 backup'), findsOneWidget);
    expect(find.text('Success'), findsNWidgets(2));
    expect(scope.read(settingsProvider).lastBackup, scope.read(backupProvider).last!.time);
  });

  testWidgets('a backup that fails says why', (t) async {
    await open(t, controller: _FailingBackup.new);
    await tap(t, find.text('Connect Drive'));
    await tap(t, find.text('Back Up Now'));
    expect(find.text('Google Drive is full'), findsOneWidget);
    expect(find.text('Backup saved to Google Drive'), findsNothing);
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
    await withBackup(t);
    await tap(t, find.bySemanticsLabel('Backup actions'));
    await tap(t, find.text('Restore'));
    expect(find.text('Restore Backup'), findsOneWidget);
    await t.tap(find.text('Restore'));
    await t.pump();
    expect(find.text('Restoring stamps & collections...'), findsOneWidget);
    expect(find.text('Cancel'), findsNothing);

    await t.tapAt(const Offset(10, 100));
    await t.pump(const Duration(milliseconds: 400));
    expect(find.text('Restore Backup'), findsOneWidget);
    await t.binding.handlePopRoute();
    await t.pump(const Duration(milliseconds: 400));
    expect(find.text('Restore Backup'), findsOneWidget);

    await t.pump(wait);
    await t.pumpAndSettle();
    expect(find.text('Restore Backup'), findsNothing);
    expect(find.text('Collection restored successfully'), findsOneWidget);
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

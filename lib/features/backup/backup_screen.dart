import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../backup/backup_state.dart';
import '../../core/format.dart';
import '../../core/theme/pm_colors.dart';
import '../../core/theme/pm_text.dart';
import '../../core/theme/pm_theme.dart';
import '../../core/widgets/pm_buttons.dart';
import '../../core/widgets/pm_controls.dart';
import '../../core/widgets/pm_headers.dart';
import '../../core/widgets/pm_overlays.dart';
import '../../core/widgets/pm_pressable.dart';
import '../../core/widgets/pm_section.dart';
import '../../core/widgets/pm_spinner.dart';
import '../../data/settings_store.dart';
import '../../l10n/l10n.dart';

void _toast(BuildContext context, String message) =>
    showPmToast(context, message, bottom: 24 + MediaQuery.viewPaddingOf(context).bottom);

String _explain(AppLocalizations l, BackupProblem problem) => switch (problem) {
      BackupProblem.notSetUp => l.driveNotSetUp,
      BackupProblem.offline => l.driveOffline,
      BackupProblem.driveFull => l.driveFull,
      BackupProblem.accessLost => l.driveAccessLost,
      BackupProblem.phoneFull => l.phoneFull,
      BackupProblem.tooNew => l.backupTooNew,
      BackupProblem.damaged => l.backupDamaged,
      BackupProblem.busy => l.backupBusy,
      BackupProblem.unknown => l.driveUnknown,
    };

class BackupScreen extends ConsumerStatefulWidget {
  const BackupScreen({super.key});

  @override
  ConsumerState<BackupScreen> createState() => _BackupScreenState();
}

class _BackupScreenState extends ConsumerState<BackupScreen> {
  @override
  void initState() {
    super.initState();
    // Not while the screen is being built.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) ref.read(backupProvider.notifier).load();
    });
  }

  /// Does [work], then shows [done] or why it failed. Says nothing if the user
  /// changed their mind.
  Future<void> _run(Future<bool> Function() work, String Function() done) async {
    final ok = await work();
    if (!mounted) return;
    final problem = ref.read(backupProvider).error;
    if (ok || problem != null) _toast(context, problem == null ? done() : _explain(context.l10n, problem));
  }

  Future<void> _options(BackupEntry backup) async {
    final l = context.l10n;
    final restore = await showPmSheet<bool>(
      context,
      title: l.backupOptions,
      builder: (context) => Column(crossAxisAlignment: CrossAxisAlignment.stretch, spacing: 4, children: [
        PmSheetRow(
          icon: Symbols.restore,
          iconColor: context.pm.primary,
          label: l.restore,
          onTap: () => Navigator.pop(context, true),
        ),
        PmSheetRow(
          icon: Symbols.delete,
          color: context.pm.error,
          label: l.delete,
          onTap: () => Navigator.pop(context, false),
        ),
      ]),
    );
    if (restore == null || !mounted) return;
    if (!restore) {
      return _run(() => ref.read(backupProvider.notifier).delete(backup), () => l.backupDeleted);
    }
    final restored = await showPmDialog<bool>(context, builder: (_) => _RestoreDialog(backup));
    if ((restored ?? false) && mounted) {
      final problem = ref.read(backupProvider).error;
      _toast(context, problem == null ? l.backupRestored : _explain(l, problem));
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    final l = context.l10n;
    final state = ref.watch(backupProvider);
    final controller = ref.read(backupProvider.notifier);
    final settings = ref.watch(settingsProvider);
    final connected = state.email != null;
    final small = PmText.labelSm.copyWith(color: c.onSurfaceVariant);
    final good = small.copyWith(color: c.success);

    final drive = PmCard(
      low: true,
      padding: const EdgeInsets.all(14),
      child: Row(spacing: 12, children: [
        Container(
          width: 40,
          height: 40,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: c.surface,
            border: Border.all(color: c.outlineVariant),
            borderRadius: BorderRadius.circular(PmRadius.lg),
          ),
          child: const CustomPaint(size: Size.square(20), painter: _DriveMark()),
        ),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(
              state.email ?? l.googleDrive,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: PmText.bodyMd.copyWith(color: c.onSurface),
            ),
            Text(connected ? l.driveConnected : l.notConnected, style: connected ? good : small),
          ]),
        ),
        _PillButton(
          connected ? l.disconnect : l.connectDrive,
          primary: !connected,
          padding: connected
              ? const EdgeInsets.symmetric(horizontal: 11, vertical: 5)
              : const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          onTap: () => connected
              ? _run(controller.disconnect, () => l.driveNowDisconnected)
              : _run(controller.connect, () => l.driveNowConnected),
        ),
      ]),
    );

    Widget fact(String name, String value, TextStyle style) => Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, spacing: 2, children: [
            for (final (text, style) in [(name, small), (value, style)])
              Text(text, maxLines: 1, overflow: TextOverflow.ellipsis, style: style),
          ]),
        );
    final last = state.history?.firstOrNull;
    // Known also before the list is.
    final lastTime = state.history == null ? settings.lastBackup : last?.time;
    final failed = state.backupProblem;
    final backingUp = state.busy == BackupWork.backup;
    final value = small.copyWith(color: c.onSurface);
    final appData = PmCard(
      padding: const EdgeInsets.all(14),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, spacing: 14, children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: c.surfaceLow,
            border: Border.all(color: c.outlineVariant.withValues(alpha: .8)),
            borderRadius: BorderRadius.circular(PmRadius.md),
          ),
          child: Row(spacing: 8, children: [
            fact(l.lastBackup, lastTime == null ? l.never : formatDateTime(l, lastTime), value),
            fact(l.backupSize, last == null ? '—' : formatBytes(l, last.bytes), value),
            if (failed != null)
              fact(l.backupStatus, l.backupFailed, small.copyWith(color: c.error))
            else if (lastTime == null)
              fact(l.backupStatus, l.notBackedUp, small)
            else
              fact(l.backupStatus, l.backupSuccess, good),
          ]),
        ),
        if (failed != null) Text(_explain(l, failed), style: small),
        PmPrimaryButton(
          label: switch (state.progress) {
            final progress? when backingUp && progress > 0 => l.backingUpPercent(formatPercent(l, progress)),
            _ => backingUp ? l.backingUp : l.backUpNow,
          },
          icon: Symbols.backup,
          busy: backingUp,
          spinner: true,
          height: 44,
          radius: PmRadius.full,
          pressedScale: .99,
          onPressed: () => connected
              ? _run(controller.backUp, () {
                  final skipped = ref.read(backupProvider).skipped;
                  return skipped == 0 ? l.backupSaved : l.backupSavedWithout(skipped);
                })
              : _toast(context, l.connectDriveFirst),
        ),
        const PmLine(),
        Column(spacing: 12, children: [
          Row(children: [
            Icon(Symbols.schedule, size: 20, color: c.onSurfaceVariant),
            const SizedBox(width: 10),
            Expanded(child: Text(l.automaticBackup, style: PmText.bodyMd.copyWith(color: c.onSurface))),
            const SizedBox(width: 12),
            PmSwitch(
              label: l.automaticBackup,
              value: settings.autoBackup,
              onChanged: (on) {
                settings.autoBackup = on;
                _toast(context, on ? l.automaticBackupOn : l.automaticBackupOff);
              },
            ),
          ]),
          if (settings.autoBackup)
            Row(children: [
              const SizedBox(width: 32),
              Expanded(child: Text(l.frequency, style: small)),
              PmSegmented<BackupFrequency>(
                options: [(BackupFrequency.daily, l.daily), (BackupFrequency.weekly, l.weekly)],
                itemPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                value: settings.backupFrequency,
                onChanged: (frequency) {
                  settings.backupFrequency = frequency;
                  _toast(context, l.frequencySet(frequency == BackupFrequency.daily ? l.daily : l.weekly));
                },
              ),
            ]),
        ]),
      ]),
    );

    Widget note(List<Widget> children) => PmCard(
          low: true,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
          child: Column(spacing: 6, children: children),
        );
    final backups = state.history ?? const <BackupEntry>[];
    final Widget history;
    if (connected && state.historyProblem != null) {
      history = note([
        Text(
          _explain(l, state.historyProblem!),
          textAlign: TextAlign.center,
          style: PmText.bodyMd.copyWith(color: c.onSurfaceVariant),
        ),
        const SizedBox(height: 4),
        _PillButton(
          l.tryAgain,
          primary: false,
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 7),
          onTap: controller.load,
        ),
      ]);
    } else if (connected && state.history == null) {
      history = note([PmSpinner(size: 24, color: c.primary)]);
    } else if (backups.isEmpty) {
      history = note([
        Icon(Symbols.cloud_queue, size: 24, color: c.onSurfaceVariant),
        Text(l.noBackupsYet, style: PmText.bodyMd.copyWith(color: c.onSurfaceVariant)),
      ]);
    } else {
      history = PmCard.list(children: [
            for (final backup in backups)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                child: Row(spacing: 10, children: [
                  Icon(Symbols.cloud_done, size: 20, color: c.onSurfaceVariant),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(
                        formatDateTime(l, backup.time),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: PmText.bodyMd.copyWith(color: c.onSurface),
                      ),
                      Row(spacing: 6, children: [
                        Text(formatBytes(l, backup.bytes), style: small),
                        Text('·', style: small),
                        Text(l.backupSuccess, style: good),
                      ]),
                    ]),
                  ),
                  PmIconButton(
                    icon: Symbols.more_vert,
                    label: l.backupActions,
                    size: 32,
                    color: c.onSurfaceVariant,
                    onTap: () => _options(backup),
                  ),
                ]),
              ),
          ]);
    }

    return Scaffold(
      backgroundColor: c.surface,
      body: Column(children: [
        PmBackHeader(title: l.backupAndRestore),
        Expanded(
          child: SingleChildScrollView(
            padding: EdgeInsetsDirectional.fromSTEB(20, 16, 20, 40 + MediaQuery.viewPaddingOf(context).bottom),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, spacing: 16, children: [
              PmSection(title: l.googleDrive, child: drive),
              PmSection(title: l.appDataBackup, child: appData),
              PmSection(
                title: l.previousBackups,
                trailing: backups.isEmpty ? null : l.backupCount(backups.length),
                child: history,
              ),
            ]),
          ),
        ),
      ]),
    );
  }
}

/// Asks, then stays open until the restore is over.
class _RestoreDialog extends ConsumerWidget {
  const _RestoreDialog(this.backup);

  final BackupEntry backup;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.pm;
    final l = context.l10n;
    final BackupUiState(:busy, :progress) = ref.watch(backupProvider);
    final restoring = busy == BackupWork.restore;
    return PopScope(
      canPop: !restoring,
      child: PmDialogCard(title: l.restoreBackup, gap: 8, children: [
        Text(l.restoreBackupBody, style: PmText.bodyMd.copyWith(color: c.onSurfaceVariant)),
        Padding(
          padding: const EdgeInsets.only(top: 8),
          child: restoring
              ? Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  decoration: BoxDecoration(
                    color: c.surfaceLow,
                    border: Border.all(color: c.outlineVariant),
                    borderRadius: BorderRadius.circular(PmRadius.md),
                  ),
                  child: Row(spacing: 10, children: [
                    PmSpinner(color: c.primary),
                    Expanded(
                      child: Text(l.restoringBackup, style: PmText.labelSm.copyWith(color: c.onSurface)),
                    ),
                    if (progress != null && progress > 0)
                      Text(formatPercent(l, progress), style: PmText.labelSm.copyWith(color: c.onSurfaceVariant)),
                  ]),
                )
              : Wrap(alignment: WrapAlignment.end, spacing: 8, runSpacing: 8, children: [
                  for (final primary in [false, true])
                    _PillButton(
                      primary ? l.restore : l.cancel,
                      primary: primary,
                      padding: EdgeInsets.symmetric(horizontal: primary ? 16 : 15, vertical: primary ? 8 : 7),
                      style: PmText.labelMd,
                      onTap: () async {
                        final navigator = Navigator.of(context);
                        if (!primary) return navigator.pop(false);
                        await ref.read(backupProvider.notifier).restore(backup);
                        navigator.pop(true);
                      },
                    ),
                ]),
        ),
      ]),
    );
  }
}

class _PillButton extends StatelessWidget {
  const _PillButton(this.label, {required this.primary, required this.padding, required this.onTap, this.style});

  final String label;
  final bool primary;

  /// Inside the border, which only the plain button has.
  final EdgeInsetsGeometry padding;
  final VoidCallback onTap;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    return PmPressable(
      onTap: onTap,
      scale: .95,
      child: Container(
        padding: padding,
        decoration: BoxDecoration(
          color: primary ? c.primary : c.surface,
          border: primary ? null : Border.all(color: c.outlineVariant),
          borderRadius: BorderRadius.circular(PmRadius.full),
        ),
        child: Text(
          label,
          style: (style ?? PmText.labelSm).copyWith(color: primary ? c.onPrimary : c.onSurface),
        ),
      ),
    );
  }
}

/// Google Drive's three colours, as the mockup draws them.
class _DriveMark extends CustomPainter {
  const _DriveMark();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 24);
    for (final (color, points) in const [
      (Color(0xFFFBBC04), [Offset(8.5, 3.5), Offset(15.5, 3.5), Offset(21.5, 14), Offset(14.5, 14)]),
      (Color(0xE634A853), [Offset(2.5, 14), Offset(6, 20.5), Offset(18, 20.5), Offset(21.5, 14)]),
      (Color(0xFF4285F4), [Offset(8.5, 3.5), Offset(2.5, 14), Offset(6, 20.5), Offset(12, 10)]),
    ]) {
      canvas.drawPath(Path()..addPolygon(points, true), Paint()..color = color);
    }
  }

  @override
  bool shouldRepaint(_DriveMark old) => false;
}

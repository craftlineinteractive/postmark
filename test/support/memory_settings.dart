import 'package:flutter/foundation.dart';
import 'package:postmark/core/theme/pm_colors.dart';
import 'package:postmark/data/settings_store.dart';
import 'package:postmark/premium/plans.dart';

/// Settings that forget everything afterwards.
class MemorySettings extends ChangeNotifier implements SettingsStore {
  final _values = <Symbol, Object?>{};

  T _get<T>(Symbol key, T initial) => _values.containsKey(key) ? _values[key] as T : initial;

  void _set(Symbol key, Object? value) {
    _values[key] = value;
    notifyListeners();
  }

  @override
  PmAccent get accent => _get(#accent, PmAccent.coral);
  @override
  set accent(PmAccent value) => _set(#accent, value);

  @override
  bool get editorDark => _get(#editorDark, true);
  @override
  set editorDark(bool value) => _set(#editorDark, value);

  @override
  bool get haptics => _get(#haptics, true);
  @override
  set haptics(bool value) => _set(#haptics, value);

  @override
  ExportFormat get exportFormat => _get(#exportFormat, ExportFormat.png);
  @override
  set exportFormat(ExportFormat value) => _set(#exportFormat, value);

  @override
  bool get autoSaveDrafts => _get(#autoSaveDrafts, true);
  @override
  set autoSaveDrafts(bool value) => _set(#autoSaveDrafts, value);

  @override
  String? get localeCode => _get(#localeCode, null);
  @override
  set localeCode(String? value) => _set(#localeCode, value);

  @override
  bool get autoBackup => _get(#autoBackup, false);
  @override
  set autoBackup(bool value) => _set(#autoBackup, value);

  @override
  BackupFrequency get backupFrequency => _get(#backupFrequency, BackupFrequency.weekly);
  @override
  set backupFrequency(BackupFrequency value) => _set(#backupFrequency, value);

  @override
  String? get driveEmail => _get(#driveEmail, null);
  @override
  set driveEmail(String? value) => _set(#driveEmail, value);

  @override
  DateTime? get lastBackup => _get(#lastBackup, null);
  @override
  set lastBackup(DateTime? value) => _set(#lastBackup, value);

  @override
  bool get onboardingDone => _get(#onboardingDone, false);
  @override
  set onboardingDone(bool value) => _set(#onboardingDone, value);

  @override
  Set<String> get favouriteTemplates => _get(#favouriteTemplates, const {});
  @override
  set favouriteTemplates(Set<String> value) => _set(#favouriteTemplates, value);

  @override
  bool get reviewAccess => _get(#reviewAccess, false);
  @override
  set reviewAccess(bool value) => _set(#reviewAccess, value);

  @override
  PremiumRecord? get premium => _get(#premium, null);
  @override
  set premium(PremiumRecord? value) => _set(#premium, value);
}

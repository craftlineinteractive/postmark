import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/legacy.dart';

import '../core/theme/pm_colors.dart';

enum ExportFormat { png, jpeg }

enum BackupFrequency { daily, weekly }

/// The user's choices. Setting one tells every listener.
abstract interface class SettingsStore extends ChangeNotifier {
  PmAccent get accent;
  set accent(PmAccent value);

  /// Colours of the stamp editor only.
  bool get editorDark;
  set editorDark(bool value);

  bool get haptics;
  set haptics(bool value);

  ExportFormat get exportFormat;
  set exportFormat(ExportFormat value);

  bool get autoSaveDrafts;
  set autoSaveDrafts(bool value);

  /// A language, with its script where it has two: `fr`, `zh_Hant`. Null
  /// follows the phone.
  String? get localeCode;
  set localeCode(String? value);

  bool get autoBackup;
  set autoBackup(bool value);

  BackupFrequency get backupFrequency;
  set backupFrequency(BackupFrequency value);

  DateTime? get lastBackup;
  set lastBackup(DateTime? value);

  bool get onboardingDone;
  set onboardingDone(bool value);

  /// Ids of bookmarked templates.
  Set<String> get favouriteTemplates;
  set favouriteTemplates(Set<String> value);
}

/// Forgets everything when the app closes. Phase 2 stores the choices.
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
}

final settingsProvider = ChangeNotifierProvider<SettingsStore>((_) => MemorySettings());

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/theme/pm_colors.dart';
import '../premium/plans.dart';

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

  /// The Google account that backups go to.
  String? get driveEmail;
  set driveEmail(String? value);

  /// When this phone last made a backup.
  DateTime? get lastBackup;
  set lastBackup(DateTime? value);

  bool get onboardingDone;
  set onboardingDone(bool value);

  /// Ids of bookmarked templates.
  Set<String> get favouriteTemplates;
  set favouriteTemplates(Set<String> value);

  /// Whether a review code opened Premium on this phone. Apart from the store.
  bool get reviewAccess;
  set reviewAccess(bool value);

  /// What the store last said about Premium.
  PremiumRecord? get premium;
  set premium(PremiumRecord? value);
}

/// The choices, kept on the phone. Reading never waits; writing happens behind
/// the scenes.
class PrefsSettingsStore extends ChangeNotifier implements SettingsStore {
  PrefsSettingsStore._(this._prefs);

  static Future<PrefsSettingsStore> open() async =>
      PrefsSettingsStore._(await SharedPreferencesWithCache.create(cacheOptions: const SharedPreferencesWithCacheOptions()));

  final SharedPreferencesWithCache _prefs;

  bool _flag(String key, {required bool initial}) => _prefs.getBool(key) ?? initial;
  T _choice<T extends Enum>(String key, List<T> values, T initial) =>
      values.asNameMap()[_prefs.getString(key)] ?? initial;

  void _write(String key, Object? value) {
    unawaited(switch (value) {
      null => _prefs.remove(key),
      final bool v => _prefs.setBool(key, v),
      final Enum v => _prefs.setString(key, v.name),
      final Set<String> v => _prefs.setStringList(key, [...v]),
      _ => _prefs.setString(key, '$value'),
    });
    notifyListeners();
  }

  @override
  PmAccent get accent => _choice('accent', PmAccent.values, PmAccent.coral);
  @override
  set accent(PmAccent value) => _write('accent', value);

  @override
  bool get editorDark => _flag('editorDark', initial: true);
  @override
  set editorDark(bool value) => _write('editorDark', value);

  @override
  bool get haptics => _flag('haptics', initial: true);
  @override
  set haptics(bool value) => _write('haptics', value);

  @override
  ExportFormat get exportFormat => _choice('exportFormat', ExportFormat.values, ExportFormat.png);
  @override
  set exportFormat(ExportFormat value) => _write('exportFormat', value);

  @override
  bool get autoSaveDrafts => _flag('autoSaveDrafts', initial: true);
  @override
  set autoSaveDrafts(bool value) => _write('autoSaveDrafts', value);

  @override
  String? get localeCode => _prefs.getString('localeCode');
  @override
  set localeCode(String? value) => _write('localeCode', value);

  @override
  bool get autoBackup => _flag('autoBackup', initial: false);
  @override
  set autoBackup(bool value) => _write('autoBackup', value);

  @override
  BackupFrequency get backupFrequency => _choice('backupFrequency', BackupFrequency.values, BackupFrequency.weekly);
  @override
  set backupFrequency(BackupFrequency value) => _write('backupFrequency', value);

  @override
  String? get driveEmail => _prefs.getString('driveEmail');
  @override
  set driveEmail(String? value) => _write('driveEmail', value);

  @override
  DateTime? get lastBackup => DateTime.tryParse(_prefs.getString('lastBackup') ?? '');
  @override
  set lastBackup(DateTime? value) => _write('lastBackup', value?.toIso8601String());

  @override
  bool get onboardingDone => _flag('onboardingDone', initial: false);
  @override
  set onboardingDone(bool value) => _write('onboardingDone', value);

  @override
  Set<String> get favouriteTemplates => {...?_prefs.getStringList('favouriteTemplates')};
  @override
  set favouriteTemplates(Set<String> value) => _write('favouriteTemplates', value);

  @override
  bool get reviewAccess => _flag('reviewAccess', initial: false);
  @override
  set reviewAccess(bool value) => _write('reviewAccess', value);

  @override
  PremiumRecord? get premium => switch (_prefs.getString('premium')?.split(' ')) {
        [final plan, final seen, final age] => switch ((
            PremiumPlan.values.asNameMap()[plan],
            DateTime.tryParse(seen),
            int.tryParse(age),
          )) {
            (final plan?, final seen?, final age?) => (plan: plan, seen: seen, age: Duration(seconds: age)),
            _ => null,
          },
        _ => null,
      };
  @override
  set premium(PremiumRecord? value) => _write(
        'premium',
        value == null ? null : '${value.plan.name} ${value.seen.toUtc().toIso8601String()} ${value.age.inSeconds}',
      );
}

/// Given its store in `main`, once it has loaded.
final settingsProvider = ChangeNotifierProvider<SettingsStore>((_) => throw UnimplementedError('settingsProvider'));

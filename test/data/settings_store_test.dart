import 'package:flutter_test/flutter_test.dart';
import 'package:postmark/core/theme/pm_colors.dart';
import 'package:postmark/data/settings_store.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

void main() {
  setUp(() => SharedPreferencesAsyncPlatform.instance = InMemorySharedPreferencesAsync.empty());

  List<Object?> all(SettingsStore s) => [
        s.accent, s.editorDark, s.haptics, s.exportFormat, s.autoSaveDrafts, s.localeCode, //
        s.autoBackup, s.backupFrequency, s.lastBackup, s.onboardingDone, s.favouriteTemplates,
      ];

  test('defaults: coral, dark editor, haptics on, PNG, auto-save on, backup off, Weekly', () async {
    expect(all(await PrefsSettingsStore.open()), [
      PmAccent.coral, true, true, ExportFormat.png, true, null, //
      false, BackupFrequency.weekly, null, false, <String>{},
    ]);
  });

  test('every setting survives a new store instance', () async {
    final time = DateTime(2026, 12, 30, 9, 41, 7);
    final store = await PrefsSettingsStore.open();
    var told = 0;
    store
      ..addListener(() => told++)
      ..accent = PmAccent.teal
      ..editorDark = false
      ..haptics = false
      ..exportFormat = ExportFormat.jpeg
      ..autoSaveDrafts = false
      ..localeCode = 'zh_Hant'
      ..autoBackup = true
      ..backupFrequency = BackupFrequency.daily
      ..lastBackup = time
      ..onboardingDone = true
      ..favouriteTemplates = {'keepsake', 'atelier'};
    final expected = [
      PmAccent.teal, false, false, ExportFormat.jpeg, false, 'zh_Hant', //
      true, BackupFrequency.daily, time, true, {'keepsake', 'atelier'},
    ];
    expect(told, 11);
    expect(all(store), expected);
    await pumpEventQueue();
    final next = await PrefsSettingsStore.open();
    expect(all(next), expected);
    next
      ..localeCode = null
      ..lastBackup = null;
    await pumpEventQueue();
    final last = await PrefsSettingsStore.open();
    expect((last.localeCode, last.lastBackup), (null, null));
  });

  test('a stored value this version does not know gives the default', () async {
    final prefs = InMemorySharedPreferencesAsync.withData({'accent': 'neon', 'exportFormat': 'webp', 'lastBackup': 'soon'});
    SharedPreferencesAsyncPlatform.instance = prefs;
    final store = await PrefsSettingsStore.open();
    expect((store.accent, store.exportFormat, store.lastBackup), (PmAccent.coral, ExportFormat.png, null));
  });
}

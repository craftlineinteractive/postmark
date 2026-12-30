import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show ProviderListenable;
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:postmark/core/theme/pm_colors.dart';
import 'package:postmark/core/widgets/pm_controls.dart';
import 'package:postmark/core/widgets/pm_logo.dart';
import 'package:postmark/core/widgets/pm_nav_bar.dart';
import 'package:postmark/core/widgets/pm_pressable.dart';
import 'package:postmark/features/links/links.dart';
import 'package:postmark/data/settings_store.dart';
import 'package:postmark/features/editor/editor_palette.dart';

import '../support/harness.dart';
import '../support/sample_links.dart';

void main() {
  Future<(GoRouter, SettingsStore)> open(
    WidgetTester t, {
    Size size = const Size(390, 884),
    double scale = 1,
  }) async {
    final router = await pumpApp(t, initial: '/settings', size: size, textScale: scale);
    await t.pumpAndSettle();
    final scope = ProviderScope.containerOf(t.element(find.byType(PmNavBar)), listen: false);
    return (router, scope.read(settingsProvider));
  }

  T read<T>(WidgetTester t, ProviderListenable<T> provider) =>
      ProviderScope.containerOf(t.element(find.byType(PmNavBar)), listen: false).read(provider);

  Future<void> tap(WidgetTester t, Finder f) async {
    await t.ensureVisible(f);
    await t.pumpAndSettle();
    // Clear of the navigation bar, which covers the end of the list.
    if (t.getCenter(f).dy > 780) {
      await t.drag(find.byType(Scrollable).first, const Offset(0, -200));
      await t.pumpAndSettle();
    }
    await t.tap(f);
    await t.pumpAndSettle();
  }

  testWidgets('choosing Teal recolours the nav bar and the logo at once', (t) async {
    final (_, settings) = await open(t);
    expect(find.text('Warm Coral'), findsOneWidget);
    await tap(t, find.bySemanticsLabel('Teal'));
    expect(settings.accent, PmAccent.teal);
    expect(find.text('Teal'), findsOneWidget);
    expect(find.text('Teal theme applied'), findsOneWidget);
    for (final part in [find.byType(PmNavBar), find.byType(PmLogo)]) {
      expect(t.element(part).pm.primary, PmAccent.teal.primary);
    }
    final label = t.widget<Text>(find.descendant(of: find.byType(PmNavBar), matching: find.text('Settings')));
    expect(label.style!.color, PmAccent.teal.primary);
  });

  testWidgets('Editor Appearance is the editor\'s own switch', (t) async {
    final (_, settings) = await open(t);
    expect(read(t, editorDarkProvider), isTrue);
    await tap(t, find.text('Light'));
    expect(settings.editorDark, isFalse);
    expect(read(t, editorDarkProvider), isFalse);
    expect(find.text('Editor set to light mode'), findsOneWidget);
  });

  testWidgets('Haptic Feedback turns the taps\' feedback off', (t) async {
    await open(t);
    expect(read(t, hapticsProvider), isTrue);
    await tap(t, find.byType(PmSwitch).first);
    expect(read(t, hapticsProvider), isFalse);
    expect(find.text('Haptic feedback disabled'), findsOneWidget);
  });

  testWidgets('export format and auto-save are kept', (t) async {
    final (_, settings) = await open(t);
    expect((settings.exportFormat, settings.autoSaveDrafts), (ExportFormat.png, true));
    await tap(t, find.text('JPEG'));
    expect(find.text('Default export: JPEG'), findsOneWidget);
    await tap(t, find.byType(PmSwitch).last);
    expect(find.text('Auto-save drafts disabled'), findsOneWidget);
    expect((settings.exportFormat, settings.autoSaveDrafts), (ExportFormat.jpeg, false));
  });

  testWidgets('App Language follows the phone until one is chosen', (t) async {
    final (_, settings) = await open(t);
    expect(settings.localeCode, isNull);
    expect(find.text('English'), findsOneWidget);
    await tap(t, find.text('App Language'));
    const names = [
      'English', 'Français', 'Español', 'Deutsch', 'Italiano', 'Português (Brasil)', 'Nederlands', 'Polski', //
      'Русский', 'Türkçe', 'العربية', 'हिन्दी', 'বাংলা', 'Bahasa Indonesia', 'Tiếng Việt', 'ไทย', '简体中文',
      '繁體中文', '日本語', '한국어',
    ];
    final tops = [for (final name in names) t.getTopLeft(find.text(name).last).dy];
    expect(tops, [...tops]..sort());
    await t.tap(find.text('Français'));
    await t.pumpAndSettle();
    expect(settings.localeCode, 'fr');
    expect(find.text('Français'), findsOneWidget);
    expect(find.text('Langue : Français'), findsOneWidget);
    expect(find.text('Langue de l’appli'), findsOneWidget);
  });

  testWidgets('the last language can be reached, and changes the text at once', (t) async {
    final (_, settings) = await open(t, size: const Size(360, 640));
    await tap(t, find.text('App Language'));
    await t.ensureVisible(find.text('繁體中文'));
    await t.pumpAndSettle();
    await t.tap(find.text('繁體中文'));
    await t.pumpAndSettle();
    expect(settings.localeCode, 'zh_Hant');
    expect(find.text('繁體中文'), findsOneWidget);
    expect(find.text('應用程式語言'), findsOneWidget);
    expect(t.takeException(), isNull);
  });

  testWidgets('Local Storage shows what is used', (t) async {
    await open(t);
    expect(find.text('0 B used'), findsOneWidget);
    await tap(t, find.text('Local Storage'));
    expect(find.text('Local storage usage refreshed'), findsOneWidget);
  });

  testWidgets('Backup & Restore and Premium open their screens', (t) async {
    final (router, _) = await open(t);
    for (final (row, path) in [('Backup & Restore', '/backup'), ('Manage Premium', '/premium')]) {
      await tap(t, find.text(row));
      expect(router.state.uri.path, path);
      router.pop();
      await t.pumpAndSettle();
    }
    await t.tap(find.bySemanticsLabel('POSTMARK Premium').first);
    await t.pumpAndSettle();
    expect(router.state.uri.path, '/premium');
  });

  testWidgets('POSTMARK Premium stays on one line, as in the mockup', (t) async {
    await open(t);
    expect(t.getSize(find.text('POSTMARK Premium')).height, 22);
  });

  testWidgets('App Version is the version of the installed app', (t) async {
    await open(t);
    expect(find.text('v4.5.6'), findsOneWidget);
  });

  group('links', () {
    const links = AppLinks(privacy: 'https://example.test/privacy', terms: 'https://example.test/terms', support: 'help@example.test');

    Future<SampleLinks> start(WidgetTester t, {AppLinks to = links, String at = '/settings'}) async {
      await pumpApp(t, initial: at, overrides: [appLinksProvider.overrideWithValue(to)]);
      await t.pumpAndSettle();
      return ProviderScope.containerOf(t.element(find.byType(Scaffold).first), listen: false).read(testLinksProvider);
    }

    testWidgets('open the pages and a mail to support', (t) async {
      final opener = await start(t);
      for (final row in ['Privacy Policy', 'Terms of Service', 'Contact Support']) {
        await tap(t, find.text(row));
      }
      expect(opener.opened.map((u) => '$u'), [links.privacy, links.terms, 'mailto:help@example.test?subject=POSTMARK%204.5.6']);
      await tap(t, find.text('Rate POSTMARK'));
      expect(opener.rated, 1);
    });

    testWidgets('that are not set up yet say so, and open nothing', (t) async {
      final opener = await start(t, to: const AppLinks(privacy: '', terms: '', support: ''));
      for (final row in ['Privacy Policy', 'Terms of Service', 'Contact Support']) {
        await tap(t, find.text(row));
        expect(find.text("This isn't available in this version yet."), findsOneWidget, reason: row);
        await t.pump(const Duration(seconds: 5));
        await t.pumpAndSettle();
      }
      expect(opener.opened, isEmpty);
    });

    testWidgets('that do not open say so', (t) async {
      (await start(t)).works = false;
      for (final row in ['Privacy Policy', 'Rate POSTMARK']) {
        await tap(t, find.text(row));
        expect(find.text('This page could not be opened. Try again.'), findsOneWidget, reason: row);
        await t.pump(const Duration(seconds: 5));
        await t.pumpAndSettle();
      }
    });

    testWidgets('without a mail app, the address can be copied', (t) async {
      final copied = <Object?>[];
      t.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
        if (call.method == 'Clipboard.setData') copied.add((call.arguments as Map)['text']);
        return null;
      });
      addTearDown(() => t.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.platform, null));
      (await start(t)).works = false;
      await tap(t, find.text('Contact Support'));
      expect(find.text('Write to us at help@example.test'), findsOneWidget);
      await t.tap(find.text('Copy'));
      await t.pumpAndSettle();
      expect(copied, ['help@example.test']);
      expect(find.text('Write to us at help@example.test'), findsNothing);
    });

    testWidgets('Premium opens the same pages', (t) async {
      final opener = await start(t, at: '/premium');
      for (final link in ['Terms', 'Privacy Policy']) {
        await t.ensureVisible(find.text(link));
        await t.pumpAndSettle();
        await t.tap(find.text(link));
        await t.pumpAndSettle();
      }
      expect(opener.opened.map((u) => '$u'), [links.terms, links.privacy]);
    });
  });

  testWidgets('settings fits a small phone with large text', (t) async {
    await open(t, size: const Size(360, 640), scale: 1.3);
    await t.drag(find.byType(Scrollable).first, const Offset(0, -900));
    await t.pumpAndSettle();
    expect(t.takeException(), isNull);
    expect(t.getRect(find.text('App Version')).bottom, lessThan(t.getRect(find.byType(PmNavBar)).top));
  });
}

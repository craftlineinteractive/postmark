import 'dart:convert';
import 'dart:io';
import 'dart:ui' show Locale;

import 'package:flutter/widgets.dart' show Icon, RichText, Size, TextSpan;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:postmark/core/format.dart';
import 'package:postmark/core/theme/pm_text.dart';
import 'package:postmark/features/explore/template_words.dart';
import 'package:postmark/l10n/l10n.dart';
import 'package:postmark/stamp/template_catalog.dart';

import 'support/harness.dart';

const _codes = [
  'fr', 'es', 'de', 'it', 'pt', 'nl', 'pl', 'ru', 'tr', 'ar', 'hi', 'bn', 'id', 'vi', 'th', 'zh', 'zh_Hant', 'ja', 'ko', //
];

Locale _locale(String code) => code == 'zh_Hant'
    ? const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant')
    : Locale(code);

AppLocalizations _strings(String code) => lookupAppLocalizations(_locale(code));

Map<String, String> _arb(String code) => {
      for (final MapEntry(:key, :value)
          in (jsonDecode(File('lib/l10n/app_$code.arb').readAsStringSync()) as Map<String, dynamic>).entries)
        if (!key.startsWith('@')) key: value as String,
    };

/// The plural forms a language needs, besides `other`.
const _forms = {
  'pl': ['one', 'few', 'many'],
  'ru': ['one', 'few', 'many'],
  'ar': ['zero', 'one', 'two', 'few', 'many'],
};

void main() {
  final english = _arb('en');
  final name = RegExp(r'\{(\w+)[,}]');
  Set<String> placeholders(String text) => {for (final m in name.allMatches(text)) m[1]!};

  for (final code in _codes) {
    test('$code has every string, placeholder and plural form', () {
      final arb = _arb(code);
      expect(arb.keys.toSet(), english.keys.toSet());
      for (final MapEntry(:key, :value) in english.entries) {
        final text = arb[key]!;
        expect(text.trim(), isNotEmpty, reason: key);
        // Words inside a plural form are not placeholders: {1 album}.
        final wanted = placeholders(value.replaceAll(RegExp(r'\{(?=\d|\w+ )'), ''));
        expect(placeholders(text).intersection(wanted), wanted, reason: key);
        expect('{'.allMatches(text).length, '}'.allMatches(text).length, reason: key);
        expect(text.contains(', plural,'), value.contains(', plural,'), reason: key);
        if (value.contains(', plural,')) {
          expect(text, contains('other{'), reason: key);
          for (final form in _forms[code] ?? const <String>[]) {
            expect(text, contains('$form{'), reason: '$key needs $form');
          }
        }
        expect('\n'.allMatches(text).length, '\n'.allMatches(value).length, reason: '$key: lines');
      }
    });

    test('$code is really translated', () {
      final arb = _arb(code);
      final same = [
        for (final MapEntry(:key, :value) in english.entries)
          if (value.replaceAll(RegExp(r'\{\w+\}'), '').length > 14 && arb[key] == value) key,
      ];
      // Names stay as they are.
      expect(same.toSet().difference({'postmarkPremium', 'fontSerif', 'fontItalic', 'instagramStory', 'instagramPost', 'postmarkStudio', 'styleCount'}), isEmpty);
    });
  }

  for (final (code, spacing) in [('fr', 1.4), ('th', 0.0), ('hi', 0.0), ('bn', 0.0), ('ar', 0.0)]) {
    testWidgets('letters in $code are spaced by $spacing, so marks stay on their letters', (t) async {
      await pumpApp(t, initial: '/home', language: code);
      await t.pumpAndSettle();
      final text = t.widget<RichText>(find.descendant(
        of: find.text(_strings(code).upper(_strings(code).yourMemoryStudio)),
        matching: find.byType(RichText),
      ));
      expect((text.text as TextSpan).children?.firstOrNull?.style?.letterSpacing ?? text.text.style!.letterSpacing, spacing);
    });
  }

  test('a caption in a script with marks is not spaced either', () {
    expect(letterSpacingFor('AMALFI Été Лето 旅', .6), .6);
    for (final text in ['สตูดิโอ', 'यादें', 'স্মৃতি', 'ذكريات', 'Goa यादें']) {
      expect(letterSpacingFor(text, .6), 0, reason: text);
    }
    expect(letterSpacingFor('यादें', null), isNull);
  });

  testWidgets('Arabic reads from the right', (t) async {
    await pumpApp(t, initial: '/backup', language: 'ar');
    await t.pumpAndSettle();
    final arrow = find.byWidgetPredicate((w) => w is Icon && w.icon == Symbols.arrow_back);
    expect(t.getCenter(arrow).dx, greaterThan(300));
  });

  for (final (phone, shown) in [
    (const Locale('zh', 'TW'), 'zh_Hant'),
    (const Locale('zh', 'HK'), 'zh_Hant'),
    (const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant', countryCode: 'TW'), 'zh_Hant'),
    (const Locale('zh', 'CN'), 'zh'),
    (const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans', countryCode: 'CN'), 'zh'),
    (const Locale('pt', 'PT'), 'pt'),
    (const Locale('sv', 'SE'), 'en'),
  ]) {
    testWidgets('a $phone phone shows $shown', (t) async {
      t.platformDispatcher.localesTestValue = [phone];
      t.platformDispatcher.localeTestValue = phone;
      addTearDown(t.platformDispatcher.clearLocalesTestValue);
      addTearDown(t.platformDispatcher.clearLocaleTestValue);
      await pumpApp(t, initial: '/settings');
      await t.pumpAndSettle();
      expect(find.text(_strings(shown).appLanguage), findsOneWidget);
    });
  }

  test('plurals follow the language', () {
    List<String> stamps(String code) => [for (final n in [1, 2, 5, 21]) _strings(code).stampCount(n)];
    expect(stamps('ru'), ['1 марка', '2 марки', '5 марок', '21 марка']);
    expect(stamps('pl'), ['1 znaczek', '2 znaczki', '5 znaczków', '21 znaczków']);
    expect(stamps('ar'), ['طابع واحد', 'طابعان', '5 طوابع', '21 طابعًا']);
  });

  test('Turkish capitals keep their dots', () {
    expect(_strings('tr').upper('Kişisel ışık'), 'KİŞİSEL IŞIK');
    expect(_strings('en').upper('Design'), 'DESIGN');
  });

  testWidgets('dates follow the language', (t) async {
    await pumpApp(t, initial: '/settings');
    final day = DateTime(2026, 12, 5);
    String long(String code) => formatLongDate(_strings(code), day);
    expect(long('en'), '5 December 2026');
    expect(long('fr'), '5 décembre 2026');
    expect(long('ja'), '2026年12月5日');
    expect(long('ko'), '2026년 12월 5일');
    expect(formatShortDate(_strings('en'), day), '05 Dec 2026');
    expect(formatShortDate(_strings('zh_Hant'), day), '2026年12月5日');
  });

  for (final code in _codes) {
    test('$code translates what the templates say', () {
      final (l, en) = (_strings(code), _strings('en'));
      for (final x in templateCatalog) {
        expect(templateDescription(en, x), x.description);
        expect(templateDescription(l, x), isNot(x.description), reason: x.id);
        final s = x.specs;
        for (final word in [
          x.category, x.style, x.format, ...x.features, //
          s.format, s.orientation, s.shape, s.layout, s.style, s.border,
        ]) {
          expect(templateWord(en, word), word);
          expect(templateWord(l, word), isNotEmpty);
        }
        for (final feature in x.features) {
          expect(templateWord(l, feature), isNot(feature), reason: feature);
        }
      }
    });
  }

  test('search finds a template by its translated words, and still by the English ones', () {
    final l = _strings('de');
    List<String> found(String text) => [
          for (final x in TemplateQuery(text: text).apply(templateCatalog, word: (w) => templateWord(l, w))) x.id,
        ];
    expect(found(l.styleTravel), containsAll(['somewhere-beautiful']));
    expect(found('travel'), contains('somewhere-beautiful'));
    expect(found('Sunday'), contains('sunday-memories'));
  });

  testWidgets('filters work in another language', (t) async {
    await pumpApp(t, initial: '/explore', size: const Size(390, 6000), language: 'fr');
    await t.pumpAndSettle();
    final l = _strings('fr');
    await t.tap(find.text(l.styleTravel).first);
    await t.pumpAndSettle();
    expect(find.text('Somewhere Beautiful'), findsWidgets);
    final other = templateCatalog.firstWhere((t) => !t.fresh && !t.tags.contains('travel') && t.category != 'Travel');
    expect(find.text(other.name), findsNothing);
  });
}

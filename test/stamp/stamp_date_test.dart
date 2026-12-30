import 'package:flutter/widgets.dart' show Locale;
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:postmark/l10n/l10n.dart';
import 'package:postmark/stamp/stamp_date.dart';
import 'package:postmark/stamp/stamp_design.dart';
import 'package:postmark/stamp/template_catalog.dart';

void main() {
  // The app's localizations do this.
  setUpAll(initializeDateFormatting);

  AppLocalizations strings(String code) => lookupAppLocalizations(Locale(code));
  final english = strings('en');
  String mark(String template, DateTime day, [String code = 'en']) =>
      templateById(template).design.dated(day, strings(code)).dateMark;

  test('every template shows the stamp\'s month and year, and keeps its own word', () {
    for (final t in templateCatalog) {
      final word = t.design.dateMark.split(' • ').last;
      expect(t.design.dated(DateTime(2019, 3, 8), english).dateMark, 'MAR 2019 • $word', reason: t.id);
    }
  });

  test('months are written as the templates write them', () {
    expect([for (var m = 1; m <= 12; m++) mark('sunday-memories', DateTime(2025, m)).split(' ').first], [
      'JAN', 'FEB', 'MAR', 'APR', 'MAY', 'JUNE', 'JULY', 'AUG', 'SEPT', 'OCT', 'NOV', 'DEC', //
    ]);
  });

  test('the date is in the app\'s language', () {
    final day = DateTime(2025, 12, 30);
    expect(mark('sunday-memories', day, 'es'), 'DIC 2025 • ARCHIVE');
    expect(mark('sunday-memories', day, 'ja'), '2025年12月 • ARCHIVE');
    expect(mark('sunday-memories', DateTime(2025, 4), 'tr'), 'NİS 2025 • ARCHIVE');
  });

  test('any text that is not a template\'s own stays as it is', () {
    for (final text in ['', 'OUR FIRST TRIP', 'AUG 2026', 'aug 2026 • postmark']) {
      final design = StampDesign(dateMark: text);
      expect(design.dated(DateTime(2019, 3), english), design);
    }
  });
}

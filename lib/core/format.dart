import 'package:intl/intl.dart';

import '../l10n/app_localizations.dart';

/// "512 B", "1.4 KB", "3.0 MB".
String formatBytes(AppLocalizations l, int bytes) {
  if (bytes < 1024) return l.sizeBytes('$bytes');
  final number = NumberFormat('0.0', l.localeName);
  var size = bytes / 1024;
  if (size < 1024) return l.sizeKilobytes(number.format(size));
  size /= 1024;
  return size < 1024 ? l.sizeMegabytes(number.format(size)) : l.sizeGigabytes(number.format(size / 1024));
}

/// "Dec 30, 2026 · 3:50 PM".
String formatDateTime(AppLocalizations l, DateTime time) =>
    l.dateAndTime(DateFormat.yMMMd(l.localeName).format(time), DateFormat.jm(l.localeName).format(time));

/// "40%".
String formatPercent(AppLocalizations l, double part) => NumberFormat.percentPattern(l.localeName).format(part);

/// "5 December 2026", or in the language's own order.
String formatLongDate(AppLocalizations l, DateTime day) =>
    (l.localeName == 'en' ? DateFormat('d MMMM yyyy', 'en') : DateFormat.yMMMMd(l.localeName)).format(day);

/// "05 Dec 2026", or in the language's own order.
String formatShortDate(AppLocalizations l, DateTime day) =>
    (l.localeName == 'en' ? DateFormat('dd MMM yyyy', 'en') : DateFormat.yMMMd(l.localeName)).format(day);

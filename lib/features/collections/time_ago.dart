import '../../l10n/app_localizations.dart';

/// "2d ago", as on album cards.
String timeAgo(AppLocalizations l, DateTime time, {DateTime? now}) {
  final past = (now ?? DateTime.now()).difference(time);
  final days = past.inDays;
  if (days >= 365) return l.yearsAgo(days ~/ 365);
  if (days >= 30) return l.monthsAgo(days ~/ 30);
  if (days >= 7) return l.weeksAgo(days ~/ 7);
  if (days >= 1) return l.daysAgo(days);
  if (past.inHours >= 1) return l.hoursAgo(past.inHours);
  if (past.inMinutes >= 1) return l.minutesAgo(past.inMinutes);
  return l.justNow;
}

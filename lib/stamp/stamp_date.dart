import 'package:intl/intl.dart';

import '../l10n/l10n.dart';
import 'stamp_design.dart';
import 'template_catalog.dart';

/// The date marks the templates come with, such as "AUG 2026 • SEASIDE".
final _samples = {for (final t in templateCatalog) t.design.dateMark};

extension StampDate on StampDesign {
  /// As it is drawn for a stamp from [day]: a template's sample month becomes
  /// the stamp's own, in the app's language. Any other text stays. Stored
  /// designs keep the sample, so the date always follows the stamp.
  StampDesign dated(DateTime day, AppLocalizations l) {
    if (!_samples.contains(dateMark)) return this;
    // The templates write these three with four letters.
    final pattern = l.localeName == 'en' && const {6, 7, 9}.contains(day.month)
        ? DateFormat(day.month == 9 ? "'Sept' yyyy" : 'MMMM yyyy', 'en')
        : DateFormat.yMMM(l.localeName);
    return copyWith(dateMark: '${l.upper(pattern.format(day))}${dateMark.substring(dateMark.indexOf(' • '))}');
  }
}

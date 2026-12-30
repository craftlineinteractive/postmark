import 'package:flutter/widgets.dart';

import 'app_localizations.dart';

export 'app_localizations.dart';

extension L10nContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}

extension Capitals on AppLocalizations {
  /// Capitals for a heading. Turkish has its own: i becomes İ.
  String upper(String text) => (localeName == 'tr' ? text.replaceAll('i', 'İ') : text).toUpperCase();
}

import '../../l10n/app_localizations.dart';
import '../../stamp/stamp_design.dart';

String shapeName(AppLocalizations l, StampShape shape) => switch (shape) {
      StampShape.portrait => l.shapePortrait,
      StampShape.landscape => l.shapeLandscape,
      StampShape.square => l.shapeSquare,
      StampShape.circle => l.shapeCircle,
    };

String sizeName(AppLocalizations l, StampSize size) => switch (size) {
      StampSize.small => l.sizeSmall,
      StampSize.medium => l.sizeMedium,
      StampSize.large => l.sizeLarge,
    };

/// "45", or "45.5" when it is not whole.
String shortNumber(double n) => n.toStringAsFixed(n == n.roundToDouble() ? 0 : 1);

/// "36×48 mm".
String sizeInMm(AppLocalizations l, StampDesign design) =>
    l.sizeInMm(shortNumber(design.sizeMm.w), shortNumber(design.sizeMm.h));

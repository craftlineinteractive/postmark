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

/// "Medium", or "45×60 mm" for a custom size.
String sizeLabel(AppLocalizations l, StampDesign design) =>
    design.customSize == null ? sizeName(l, design.size) : sizeInMm(l, design);

/// "3 : 4".
String ratioLabel(StampDesign design) {
  final aspect = design.photoAspect;
  for (final (w, h) in const [(1, 1), (3, 4), (4, 3), (2, 3), (3, 2), (1, 2), (2, 1), (1, 3), (3, 1)]) {
    if ((aspect - w / h).abs() < .005) return '$w : $h';
  }
  return aspect < 1 ? '1 : ${(1 / aspect).toStringAsFixed(2)}' : '${aspect.toStringAsFixed(2)} : 1';
}

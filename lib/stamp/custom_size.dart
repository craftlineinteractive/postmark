enum SizeUnit {
  mm('mm', 1),
  cm('cm', 10),
  inch('in', 25.4);

  const SizeUnit(this.label, this.inMm);

  final String label;
  final double inMm;
}

double toMm(double value, SizeUnit unit) => value * unit.inMm;
double fromMm(double mm, SizeUnit unit) => mm / unit.inMm;

/// The smallest and largest a custom stamp may be, in millimetres.
const customWidthRange = (min: 20.0, max: 120.0);
const customHeightRange = (min: 20.0, max: 150.0);

/// The side that is out of range.
enum CustomSizeError { width, height }

CustomSizeError? customSizeError(double widthMm, double heightMm) {
  bool outside(double v, ({double min, double max}) range) => !(v >= range.min && v <= range.max);
  if (outside(widthMm, customWidthRange)) return CustomSizeError.width;
  if (outside(heightMm, customHeightRange)) return CustomSizeError.height;
  return null;
}

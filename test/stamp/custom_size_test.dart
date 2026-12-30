import 'package:flutter_test/flutter_test.dart';
import 'package:postmark/stamp/custom_size.dart';

void main() {
  test('unit change converts: 45 mm → 4.5 cm → 1.8 in (one decimal)', () {
    expect(fromMm(45, SizeUnit.cm).toStringAsFixed(1), '4.5');
    expect(fromMm(45, SizeUnit.inch).toStringAsFixed(1), '1.8');
    for (final unit in SizeUnit.values) {
      expect(toMm(fromMm(45, unit), unit), closeTo(45, 1e-9));
    }
  });

  test('limits: 20–120 wide, 20–150 high', () {
    expect(customSizeError(19.9, 60), CustomSizeError.width);
    expect(customSizeError(120.1, 60), CustomSizeError.width);
    expect(customSizeError(45, 19.9), CustomSizeError.height);
    expect(customSizeError(45, 150.1), CustomSizeError.height);
    expect(customSizeError(20, 20), isNull);
    expect(customSizeError(120, 150), isNull);
  });
}

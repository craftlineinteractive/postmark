import 'stamp_design.dart';

/// The CSS filters `brightness contrast saturate sepia`, applied in that order,
/// as one matrix for `ColorFilter.matrix`.
List<double> photoColorMatrix(PhotoAdjustments a) {
  final b = a.brightness / 100, c = a.contrast / 100, s = a.saturation / 100, w = a.warmth / 100;
  final shift = 127.5 * (1 - c);

  final contrast = [
    [c * b, 0.0, 0.0, shift],
    [0.0, c * b, 0.0, shift],
    [0.0, 0.0, c * b, shift],
  ];
  final saturate = [
    [.213 + .787 * s, .715 - .715 * s, .072 - .072 * s],
    [.213 - .213 * s, .715 + .285 * s, .072 - .072 * s],
    [.213 - .213 * s, .715 - .715 * s, .072 + .928 * s],
  ];
  final sepia = [
    [1 - w + .393 * w, .769 * w, .189 * w],
    [.349 * w, 1 - w + .686 * w, .168 * w],
    [.272 * w, .534 * w, 1 - w + .131 * w],
  ];

  final m = _apply(sepia, _apply(saturate, contrast));
  return [
    for (final row in m) ...[row[0], row[1], row[2], 0, row[3]],
    0, 0, 0, 1, 0, //
  ];
}

/// Colour matrix [m] applied after [first], whose fourth column is an offset.
List<List<double>> _apply(List<List<double>> m, List<List<double>> first) => [
      for (final row in m)
        [
          for (var col = 0; col < 4; col++)
            row[0] * first[0][col] + row[1] * first[1][col] + row[2] * first[2][col],
        ],
    ];

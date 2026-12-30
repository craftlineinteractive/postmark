import 'stamp_design.dart';

/// The CSS filters `brightness contrast saturate sepia`, applied in that order,
/// then the [tint], as one matrix for `ColorFilter.matrix`.
List<double> photoColorMatrix(PhotoAdjustments a, [PhotoTint tint = PhotoTint.none]) {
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
  final (red, green, blue) = tint.gain;
  final (dr, dg, db) = tint.offset;
  return [
    for (final (row, gain, offset) in [(m[0], red, dr), (m[1], green, dg), (m[2], blue, db)]) ...[
      row[0] * gain,
      row[1] * gain,
      row[2] * gain,
      0,
      row[3] * gain + offset,
    ],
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

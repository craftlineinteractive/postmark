import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:postmark/stamp/photo_color_matrix.dart';
import 'package:postmark/stamp/stamp_design.dart';

import 'filter_matrices.dart';

void main() {
  const added = ['vivid', 'cinema', 'coolMist', 'rose', 'sepia', 'dusk'];
  const photo = StampDesign(photoHash: 'abc', quarterTurns: 1, photoScale: 2, photoOffset: Offset(.2, 0), caption: 'Hi');

  test('the five of the mockup come first, unchanged, then the six new ones', () {
    expect(PhotoEffect.values.map((e) => e.name), ['natural', 'warm', 'vintage', 'matte', 'bw', ...added]);
    expect([for (final e in PhotoEffect.values.take(5)) (e.adjustments, e.tint)], const [
      (PhotoAdjustments(), PhotoTint.none),
      (PhotoAdjustments(brightness: 104, contrast: 105, saturation: 112, warmth: 18), PhotoTint.none),
      (PhotoAdjustments(brightness: 98, contrast: 92, saturation: 85, warmth: 32), PhotoTint.none),
      (PhotoAdjustments(brightness: 105, contrast: 88, saturation: 92, warmth: 6), PhotoTint.none),
      (PhotoAdjustments(brightness: 102, contrast: 115, saturation: 0), PhotoTint.none),
    ]);
    expect([for (final e in PhotoEffect.values) if (e.premium) e.name], ['bw', 'cinema', 'sepia', 'dusk']);
  });

  for (final name in added) {
    test('exact matrix: $name', () {
      final e = PhotoEffect.values.byName(name);
      final m = photoColorMatrix(e.adjustments, e.tint);
      final expected = filterMatrices[name]!;
      for (var row = 0; row < 3; row++) {
        for (final (i, col) in [0, 1, 2, 4].indexed) {
          expect(m[row * 5 + col], closeTo(expected[row * 4 + i], 1e-5), reason: 'row $row, column $col');
        }
        expect(m[row * 5 + 3], 0);
      }
      expect(m.sublist(15), [0, 0, 0, 1, 0]);
    });
  }

  test('all 11 are clearly different', () {
    // What each makes of a warm, a green, a blue and a grey tone.
    List<double> look(PhotoEffect e) {
      final m = photoColorMatrix(e.adjustments, e.tint);
      return [
        for (final c in const [[210.0, 150.0, 110.0], [70.0, 130.0, 60.0], [60.0, 110.0, 190.0], [128.0, 128.0, 128.0]])
          for (var row = 0; row < 3; row++)
            (m[row * 5] * c[0] + m[row * 5 + 1] * c[1] + m[row * 5 + 2] * c[2] + m[row * 5 + 4]).clamp(0, 255),
      ];
    }

    for (final a in PhotoEffect.values) {
      for (final b in PhotoEffect.values.skip(a.index + 1)) {
        final x = look(a), y = look(b);
        final most = [for (var i = 0; i < x.length; i++) (x[i] - y[i]).abs()].reduce((p, q) => p > q ? p : q);
        expect(most, greaterThan(10), reason: '${a.name} and ${b.name}');
      }
    }
  });

  test('a filter survives saving and reopening', () {
    for (final e in PhotoEffect.values) {
      final design = photo.withEffect(e);
      final read = StampDesign.fromJson(jsonDecode(jsonEncode(design.toJson())) as Map<String, dynamic>);
      expect((read, read.tint, read.effect), (design, e.tint, e));
    }
  });

  test('a design from before the filters, or with a broken tint, has none', () {
    final old = photo.toJson()..remove('tint');
    expect(StampDesign.fromJson(old).tint, PhotoTint.none);
    for (final bad in [null, 'x', [1, 2], [1, 1, 1, 0, 0, 'x']]) {
      expect(StampDesign.fromJson({...photo.toJson(), 'tint': bad}), photo);
    }
  });

  test('filters replace each other; other photo edits and the stamp stay', () {
    final direct = photo.withEffect(PhotoEffect.rose);
    expect(photo.withEffect(PhotoEffect.cinema).withEffect(PhotoEffect.warm).withEffect(PhotoEffect.rose), direct);
    expect(direct.withEffect(PhotoEffect.natural), photo);
    expect((direct.quarterTurns, direct.photoScale, direct.caption), (1, 2, 'Hi'));
  });

  test('sliders keep the tint, and then no filter is the chosen one', () {
    final dusk = photo.withEffect(PhotoEffect.dusk);
    final slid = dusk.copyWith(adjustments: dusk.adjustments.copyWith(brightness: 120));
    expect((slid.tint, slid.effect), (PhotoEffect.dusk.tint, null));
    // The same four values without the tint are not that filter either.
    expect(photo.copyWith(adjustments: PhotoEffect.dusk.adjustments).effect, isNull);
  });

  test('Reset clears it; another template keeps it', () {
    final sepia = photo.withEffect(PhotoEffect.sepia);
    expect(sepia.withoutPhotoEdits().tint, PhotoTint.none);
    expect(sepia.withStyleOf(const StampDesign(templateId: 'golden-hour')).effect, PhotoEffect.sepia);
  });
}

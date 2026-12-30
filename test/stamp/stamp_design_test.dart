import 'dart:convert';
import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:postmark/stamp/stamp_design.dart';

const full = StampDesign(
  templateId: 'golden-hour',
  shape: StampShape.landscape,
  size: StampSize.large,
  customSize: CustomSize(40, 80),
  framing: PhotoFraming.fit,
  photoHash: 'abc',
  quarterTurns: 3,
  flipH: true,
  flipV: true,
  photoScale: 2.5,
  photoOffset: Offset(-.5, .25),
  adjustments: PhotoAdjustments(brightness: 104, contrast: 105, saturation: 112, warmth: 18),
  tint: PhotoTint(gain: (1.02, .95, .98), offset: (9, 2, 6)),
  frame: FrameStyle.ornate,
  edge: EdgeStyle.scalloped,
  paper: Color(0xFFF0D995),
  rule: Color(0xB3A8B99D),
  dot: Color(0xFFC2503D),
  captionFont: CaptionFont.italic,
  layout: StampLayout.editorial,
  topLeft: 'ATELIER',
  topRight: '42¢',
  caption: 'GOLDEN HOUR',
  dateMark: 'JULY 2026 • STUDIO',
  showPostmark: false,
  showBadge: true,
  showBotanical: true,
  badgeText: 'AMALFI',
  hiddenLayers: {StampLayer.title, StampLayer.frame},
);

StampDesign design(StampShape shape, StampSize size) => StampDesign(shape: shape, size: size);

void main() {
  test('json round trip keeps every field', () {
    expect(StampDesign.fromJson(jsonDecode(jsonEncode(full.toJson())) as Map<String, dynamic>), full);
    const plain = StampDesign();
    expect(StampDesign.fromJson(jsonDecode(jsonEncode(plain.toJson())) as Map<String, dynamic>), plain);
  });

  test('every field takes part in equality', () {
    // Dropping any one key gives a different design, so none is ignored.
    for (final key in full.toJson().keys) {
      expect(StampDesign.fromJson(full.toJson()..remove(key)), isNot(full), reason: key);
    }
  });

  test('unknown enum or missing key falls back to the default', () {
    final d = StampDesign.fromJson(const {'templateId': 'vintage-air', 'frame': 'from-the-future', 'photoScale': 'x'});
    expect(d.templateId, 'vintage-air');
    expect(d.frame, FrameStyle.classic);
    expect(d.photoScale, 1);
  });

  test('sizes in mm', () {
    expect(design(StampShape.portrait, StampSize.medium).sizeMm, (w: 36.0, h: 48.0));
    expect(design(StampShape.landscape, StampSize.large).sizeMm, (w: 60.0, h: 46.0));
    expect(design(StampShape.square, StampSize.medium).sizeMm, (w: 36.0, h: 36.0));
    expect(design(StampShape.circle, StampSize.small).sizeMm, (w: 28.0, h: 28.0));
    expect(full.sizeMm, (w: 40.0, h: 80.0));
  });

  test('photo aspect follows the shape or the custom size', () {
    expect(design(StampShape.portrait, StampSize.large).photoAspect, 3 / 4);
    expect(design(StampShape.landscape, StampSize.small).photoAspect, 4 / 3);
    expect(design(StampShape.square, StampSize.small).photoAspect, 1);
    expect(design(StampShape.circle, StampSize.small).photoAspect, 1);
    expect(full.photoAspect, .5);
  });

  test('copyWith can clear nullable fields', () {
    final d = full.copyWith(customSize: () => null, photoHash: () => null, topRight: () => null);
    expect((d.customSize, d.photoHash, d.topRight), (null, null, null));
    expect(d.caption, full.caption);
  });

  test('effects set the four spec values', () {
    expect(PhotoEffect.vintage.adjustments,
        const PhotoAdjustments(brightness: 98, contrast: 92, saturation: 85, warmth: 32));
    expect(PhotoEffect.natural.adjustments, const PhotoAdjustments());
  });
}

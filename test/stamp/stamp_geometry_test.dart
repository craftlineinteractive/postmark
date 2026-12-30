import 'dart:math';
import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:postmark/stamp/stamp_design.dart';
import 'package:postmark/stamp/stamp_geometry.dart';

StampGeometry of(StampShape shape, {StampLayout layout = StampLayout.classic, EdgeStyle edge = EdgeStyle.classicPerf}) =>
    StampGeometry.of(StampDesign(shape: shape, layout: layout, edge: edge));

const ratios = [CustomSize(40, 80), CustomSize(20, 150), CustomSize(120, 20), CustomSize(33, 47)];

void main() {
  test('portrait matches the editor mockup: 208 wide, photo 168×224, 322 high', () {
    final g = of(StampShape.portrait);
    expect(g.size, const Size(208, 322));
    expect(g.photo, const Rect.fromLTWH(20, 40, 168, 224));
    expect(g.topRow, const Rect.fromLTWH(20, 20, 168, 12));
    expect(g.caption, const Rect.fromLTWH(20, 272, 168, 30));
    expect(g.frame, const Rect.fromLTWH(10, 10, 188, 302));
  });

  test('photo window follows the shape or custom size', () {
    expect(of(StampShape.landscape).size.width, 300);
    expect(of(StampShape.square).size.width, 231);
    expect(of(StampShape.circle).size, const Size(254, 254));
    for (final design in [
      for (final shape in StampShape.values) StampDesign(shape: shape),
      for (final custom in ratios) StampDesign(customSize: custom),
    ]) {
      expect(StampGeometry.of(design).photo.size.aspectRatio, closeTo(design.photoAspect, .001));
    }
  });

  test('a circle outline is round, a rectangle fills its corners', () {
    final round = of(StampShape.circle, edge: EdgeStyle.straight).outline;
    expect(round.contains(const Offset(10, 10)), isFalse);
    expect(round.contains(const Offset(127, 2)), isTrue);
    expect(of(StampShape.square, edge: EdgeStyle.straight).outline.contains(const Offset(1, 1)), isTrue);
  });

  test('full layout removes the top row and hands its height to nothing else', () {
    final classic = of(StampShape.portrait), full = of(StampShape.portrait, layout: StampLayout.full);
    expect(full.topRow, isNull);
    expect(full.photo.size, classic.photo.size);
    expect(full.caption.size, classic.caption.size);
    expect(full.size.height, classic.size.height - 20);
  });

  test('editorial layout leads with the caption', () {
    final g = of(StampShape.portrait, layout: StampLayout.editorial);
    expect(g.caption.bottom, lessThan(g.photo.top));
    expect(g.topRow!.top, greaterThan(g.photo.bottom));
    expect(g.size, const Size(208, 322));
  });

  test('perforations are evenly spaced and never cut a corner', () {
    for (final edge in [EdgeStyle.classicPerf, EdgeStyle.finePerf, EdgeStyle.scalloped]) {
      for (final design in [
        for (final shape in StampShape.values) StampDesign(shape: shape, edge: edge),
        for (final custom in ratios) StampDesign(customSize: custom, edge: edge),
      ]) {
        final g = StampGeometry.of(design);
        final (radius, pitch) = StampGeometry.perforation(edge)!;
        for (final side in g.perforations) {
          final step = (side[1] - side[0]).distance;
          expect(step, closeTo(pitch, pitch * .1));
          for (var i = 1; i < side.length; i++) {
            expect((side[i] - side[i - 1]).distance, closeTo(step, .001));
          }
        }
        if (!g.round) {
          final corner = g.edge.topLeft;
          final nearest = g.perforations.expand((s) => s).map((p) => (p - corner).distance).reduce(min);
          expect(nearest, greaterThanOrEqualTo(radius - .4), reason: '$edge ${design.sizeMm}');
        }
      }
    }
    expect(StampGeometry.perforation(EdgeStyle.straight), isNull);
  });

  test('notches are holes: what is behind shows through', () {
    final g = of(StampShape.portrait);
    expect(g.outline.contains(g.perforations.first.first + const Offset(0, 2)), isFalse);
    expect(g.outline.contains(const Offset(104, 100)), isTrue);
  });

  test('a filled window never shows a gap, however the photo is moved', () {
    const window = Rect.fromLTWH(20, 40, 168, 224);
    for (final image in const [Size(400, 300), Size(300, 400), Size(4000, 500)]) {
      for (final turns in [0, 1, 2, 3]) {
        for (final scale in [1.0, 2.5, 4.0]) {
          for (final offset in const [Offset(-1, -1), Offset(1, 1), Offset(5, -5), Offset.zero]) {
            final photo = placePhoto(
              StampDesign(quarterTurns: turns, photoScale: scale, photoOffset: offset),
              window,
              image,
            );
            expect(photo.rect.left, lessThanOrEqualTo(window.left + .001));
            expect(photo.rect.top, lessThanOrEqualTo(window.top + .001));
            expect(photo.rect.right, greaterThanOrEqualTo(window.right - .001));
            expect(photo.rect.bottom, greaterThanOrEqualTo(window.bottom - .001));
          }
        }
      }
    }
  });

  test('fit shows the whole photo', () {
    const window = Rect.fromLTWH(20, 40, 168, 224);
    final photo = placePhoto(const StampDesign(framing: PhotoFraming.fit), window, const Size(400, 300));
    expect(photo.rect.size, const Size(168, 126));
    expect(photo.rect.center, window.center);
  });

  test('dragging moves the photo by the finger and stops at its edge', () {
    const window = Rect.fromLTWH(20, 40, 168, 224);
    const image = Size(400, 300); // drawn 298.7 × 224: 65.3 spare each side
    final moved = panPhoto(const StampDesign(), window, image, const Offset(20, 20));
    final rect = placePhoto(StampDesign(photoOffset: moved), window, image).rect;
    expect(rect.center.dx - window.center.dx, closeTo(20, .001));
    expect(rect.center.dy, window.center.dy);
    expect(panPhoto(const StampDesign(), window, image, const Offset(500, 0)), const Offset(1, 0));
  });
}

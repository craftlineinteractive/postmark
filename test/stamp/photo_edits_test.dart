import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:postmark/stamp/stamp_design.dart';
import 'package:postmark/stamp/stamp_geometry.dart';
import 'package:postmark/stamp/stamp_painter.dart';

const _scale = 2;

Future<ui.Image> _draw(Size size, void Function(Canvas canvas) paint) {
  final recorder = ui.PictureRecorder();
  paint(Canvas(recorder));
  return recorder.endRecording().toImage(size.width.round(), size.height.round());
}

Future<Uint8List> _pixels(StampDesign design, ui.Image photo) async {
  final size = StampGeometry.of(design).size * _scale.toDouble();
  final image = await _draw(
    size,
    (canvas) => StampPainter(design: design, number: 24, photo: photo).paint(canvas, size),
  );
  return (await image.toByteData())!.buffer.asUint8List();
}

/// Four different quarters, so a turn or flip always shows.
Future<ui.Image> _quarters() => _draw(const Size(120, 120), (canvas) {
      for (final (i, color) in const [Color(0xFFE06020), Color(0xFF2060E0), Color(0xFF20A040), Color(0xFFE0D020)].indexed) {
        canvas.drawRect(Rect.fromLTWH(i % 2 * 60, i ~/ 2 * 60, 60, 60), Paint()..color = color);
      }
    });

Future<ui.Image> _plain(Color color) =>
    _draw(const Size(120, 120), (canvas) => canvas.drawRect(const Rect.fromLTWH(0, 0, 120, 120), Paint()..color = color));

void main() {
  for (final (shape, effect) in [
    for (final shape in StampShape.values) (shape, PhotoEffect.bw),
    for (final shape in StampShape.values) (shape, PhotoEffect.cinema),
  ]) {
    // The filter, a quarter turn and a flip.
    StampDesign edited(StampDesign d) => d.withEffect(effect).copyWith(quarterTurns: 1, flipH: true);
    final design = StampDesign(
      shape: shape,
      caption: 'Amalfi Steps',
      dateMark: 'OCT 2026 • POSTMARK',
      showPostmark: true,
      showBadge: true,
      showBotanical: true,
      badgeText: 'Amalfi',
    );

    testWidgets('photo edits change only pixels inside the photo window (${shape.name}, ${effect.name})', (t) async {
      await t.runAsync(() async {
        final photo = await _quarters();
        final before = await _pixels(design, photo);
        final after = await _pixels(edited(design), photo);
        final g = StampGeometry.of(design);
        final width = (g.size.width * _scale).round();
        // The window's own edge pixels are blended with the paper.
        final window = g.photo.inflate(1);
        var outside = 0, inside = 0;
        for (var i = 0; i < before.length; i += 4) {
          final same = [0, 1, 2, 3].every((c) => before[i + c] == after[i + c]);
          if (same) continue;
          final at = Offset(i ~/ 4 % width / _scale, i ~/ 4 ~/ width / _scale);
          window.contains(at) ? inside++ : outside++;
        }
        expect(inside, greaterThan(10000), reason: 'the photo itself changes');
        expect(outside, 0);
      });
    });

    testWidgets('the seal, badge and sprigs over the photo are not edited (${shape.name}, ${effect.name})', (t) async {
      await t.runAsync(() async {
        const orange = Color(0xFFE06020);
        // The photo's colour once edited, read from a stamp with nothing on it.
        final bare = design.copyWith(showPostmark: false, showBadge: false, showBotanical: false);
        final g = StampGeometry.of(design);
        final width = (g.size.width * _scale).round();
        final p = g.photo.center * _scale.toDouble();
        final plain = await _pixels(edited(bare), await _plain(orange));
        final i = (p.dy.round() * width + p.dx.round()) * 4;
        final turned = Color.fromARGB(255, plain[i], plain[i + 1], plain[i + 2]);
        expect(turned, isNot(orange));

        // So editing the photo must equal starting from a photo of that colour.
        final after = await _pixels(edited(design), await _plain(orange));
        final expected = await _pixels(design, await _plain(turned));
        var different = 0;
        for (var i = 0; i < after.length; i++) {
          if ((after[i] - expected[i]).abs() > 2) different++;
        }
        expect(different, 0);
      });
    });
  }
}

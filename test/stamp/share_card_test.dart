import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:postmark/stamp/stamp_design.dart';
import 'package:postmark/stamp/stamp_exporter.dart';

import '../support/harness.dart';

const _label = StampLabel('Made with POSTMARK');

void main() {
  const paper = Color(0xFFF0D995);
  const design = StampDesign(caption: 'COASTAL MEMORIES', dateMark: 'AUG 2026 • POSTMARK', paper: paper);
  final exporter = StampExporter((_) => const AssetImage('assets/samples/amalfi_steps.jpg'));

  Future<img.Image> card(WidgetTester t, ShareCard card, {StampDesign d = design, StampLabel? label = _label}) async =>
      (await t.runAsync(() async {
        await loadAppFonts();
        // Soft shadows, as on a phone.
        debugDisableShadows = false;
        final bytes = await exporter.renderCard(d, number: 24, card: card, label: label);
        debugDisableShadows = true;
        expect(bytes.sublist(0, 2), [0xFF, 0xD8], reason: 'a JPEG');
        return img.decodeImage(bytes);
      }))!;

  bool isPaper(img.Pixel p, {int off = 7}) =>
      (p.r - 0xF0).abs() < off && (p.g - 0xD9).abs() < off && (p.b - 0x95).abs() < off;

  /// First and last row where the label's white plate crosses the middle.
  (int, int)? plate(img.Image i) {
    // Its padding, left of the logo: white, never ink.
    final rows = <int>[];
    for (var y = i.height - 1; y > i.height ~/ 2; y--) {
      final p = i.getPixel(i.width ~/ 2 - 170, y);
      if (p.r > 247 && p.g > 247 && p.b > 243) rows.add(y);
      if (rows.isNotEmpty && y < rows.last - 1) break;
    }
    return rows.length < 20 ? null : (rows.last, rows.first);
  }

  testWidgets('card sizes: story 1080×1920, post 1080×1350, on the paper colour', (t) async {
    for (final (kind, height) in [(ShareCard.story, 1920), (ShareCard.post, 1350)]) {
      final i = await card(t, kind);
      expect((i.width, i.height), (1080, height));
      for (final (x, y) in [(0, 0), (1079, 0), (0, height - 1), (1079, height - 1)]) {
        expect(isPaper(i.getPixel(x, y)), isTrue);
      }
    }
  });

  testWidgets('label present when free, absent when premium', (t) async {
    for (final kind in ShareCard.values) {
      expect(plate(await card(t, kind)), isNotNull);
      expect(plate(await card(t, kind, label: null)), isNull);
    }
  });

  testWidgets('story label sits above the bottom 250 px', (t) async {
    final (_, bottom) = plate(await card(t, ShareCard.story))!;
    expect(bottom, inInclusiveRange(1920 - 250 - 60, 1920 - 250));
  });

  testWidgets('every shape and a 1:2 custom size stay clear of the label and the edges', (t) async {
    for (final kind in ShareCard.values) {
      for (final d in [
        for (final shape in StampShape.values) design.copyWith(shape: shape),
        design.copyWith(customSize: () => const CustomSize(40, 80)),
        design.copyWith(customSize: () => const CustomSize(80, 40)),
      ]) {
        final i = await card(t, kind, d: d);
        final (top, _) = plate(i)!;
        // Nothing but paper, and the end of a shadow, above the label and at the sides.
        for (var x = 0; x < i.width; x += 9) {
          expect(isPaper(i.getPixel(x, top - 12), off: 28), isTrue, reason: '$kind ${d.shape} ${d.customSize} x $x');
        }
        for (var y = 0; y < i.height; y += 9) {
          expect(isPaper(i.getPixel(20, y)) && isPaper(i.getPixel(1059, y)), isTrue, reason: '$kind ${d.shape}');
        }
        // And the stamp is there, large.
        final middle = ((kind == ShareCard.story ? 250 : 0) + top) ~/ 2;
        expect(isPaper(i.getPixel(540, middle)), isFalse);
      }
    }
  });

  testWidgets('goldens: story and post', (t) async {
    for (final kind in ShareCard.values) {
      final picture = (await t.runAsync(() async {
        await loadAppFonts();
        debugDisableShadows = false;
        final bytes = await exporter.renderCard(
          design.copyWith(paper: const Color(0xFFFFF0EB)),
          number: 24,
          card: kind,
          label: _label,
        );
        debugDisableShadows = true;
        return (await (await ui.instantiateImageCodec(bytes)).getNextFrame()).image;
      }))!;
      await pumpScreen(t, RepaintBoundary(child: RawImage(image: picture)), size: kind.size / 2);
      await expectLater(find.byType(RepaintBoundary).last, matchesGoldenFile('goldens/card_${kind.name}.png'));
    }
  });
}

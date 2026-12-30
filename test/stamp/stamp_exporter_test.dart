import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:postmark/data/settings_store.dart';
import 'package:postmark/stamp/stamp_design.dart';
import 'package:postmark/stamp/stamp_exporter.dart';
import 'package:postmark/stamp/stamp_view.dart';

import '../support/harness.dart';

const _photo = AssetImage('assets/samples/amalfi_steps.jpg');
const _label = StampLabel('Made with POSTMARK');

void main() {
  const design = StampDesign(caption: 'COASTAL MEMORIES', dateMark: 'AUG 2026 • POSTMARK');
  final exporter = StampExporter((_) => _photo);

  Future<img.Image> render(
    WidgetTester t,
    StampDesign d, {
    ExportFormat format = ExportFormat.png,
    bool hiRes = false,
    StampLabel? label,
  }) async =>
      (await t.runAsync(() async {
        await loadAppFonts();
        return img.decodeImage(await exporter.render(d, number: 24, format: format, hiRes: hiRes, label: label));
      }))!;

  testWidgets('free is 1080 and premium 3000 on the longest side', (t) async {
    final free = await render(t, design), premium = await render(t, design, hiRes: true);
    expect((free.height, premium.height), (1080, 3000));
    expect(premium.width / premium.height, closeTo(free.width / free.height, .002));
    final wide = await render(t, design.copyWith(shape: StampShape.landscape));
    expect(wide.width, 1080);
    expect(wide.height, lessThan(1080));
  });

  testWidgets('PNG notches are transparent; JPEG notches are white', (t) async {
    final png = await render(t, design), jpeg = await render(t, design, format: ExportFormat.jpeg);
    expect((jpeg.width, jpeg.height), (png.width, png.height));
    var notches = 0;
    for (var x = 0; x < png.width; x++) {
      if (png.getPixel(x, 0).a != 0) continue;
      notches++;
      final p = jpeg.getPixel(x, 0);
      // JPEG smears the paper's edge a little.
      expect([p.r, p.g, p.b], everyElement(greaterThan(225)));
    }
    expect(notches, greaterThan(20));
    expect(png.getPixel(png.width ~/ 2, png.height ~/ 2).a, 255);
  });

  testWidgets('export equals the on-screen painter scaled up', (t) async {
    final edited = design.withEffect(PhotoEffect.cinema).copyWith(photoScale: 1.5, photoOffset: const Offset(.4, -.3), quarterTurns: 1);
    final exported = await render(t, edited);
    await pumpScreen(
      t,
      Center(
        child: RepaintBoundary(
          child: StampView(design: edited, number: 24, width: exported.width.toDouble(), photo: _photo),
        ),
      ),
      size: const Size(1200, 1200),
    );
    await t.runAsync(() => precacheImage(_photo, t.element(find.byType(StampView))));
    await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 200)));
    await t.pumpAndSettle();
    final boundary = t.renderObject<RenderRepaintBoundary>(find.byType(RepaintBoundary).last);
    final (screen, across) = (await t.runAsync(() async {
      final image = await boundary.toImage();
      return ((await image.toByteData())!.buffer.asUint8List(), image.width);
    }))!;
    var different = 0;
    for (var i = 0; i < screen.length; i += 4) {
      final x = i ~/ 4 % across, y = i ~/ 4 ~/ across;
      // The screen rounds the size up to whole pixels.
      if (x >= exported.width || y >= exported.height) continue;
      final p = exported.getPixel(x, y);
      if ((p.r - screen[i]).abs() + (p.g - screen[i + 1]).abs() + (p.b - screen[i + 2]).abs() > 24 && p.a == 255) different++;
    }
    expect(different / (screen.length / 4), lessThan(.01));
  });

  testWidgets('the label is below the stamp, and the stamp above it is untouched', (t) async {
    for (final shape in StampShape.values) {
      final d = design.copyWith(shape: shape);
      final plain = await render(t, d), labelled = await render(t, d, label: _label);
      expect(labelled.height, greaterThan(plain.height + 40));
      final left = (labelled.width - plain.width) ~/ 2;
      var different = 0;
      for (var y = 0; y < plain.height; y++) {
        for (var x = 0; x < plain.width; x++) {
          final a = plain.getPixel(x, y), b = labelled.getPixel(x + left, y);
          // Seen on black: the colour of a clear pixel means nothing.
          if ((a.r * a.a - b.r * b.a).abs() / 255 + (a.g * a.a - b.g * b.a).abs() / 255 + (a.a - b.a).abs() > 24) {
            different++;
          }
        }
      }
      // A few soft pixels in the notches may round another way.
      expect(different / plain.width / plain.height, lessThan(.0005), reason: '$shape');
      var ink = 0;
      for (var y = plain.height; y < labelled.height; y++) {
        for (var x = 0; x < labelled.width; x++) {
          final p = labelled.getPixel(x, y);
          if (p.a == 255 && p.r < 120) ink++;
        }
      }
      expect(ink, greaterThan(300), reason: 'the words are there');
    }
  });

  testWidgets('a very narrow stamp is no reason to cut the label', (t) async {
    final wide = await render(t, design, label: _label);
    final narrow = await render(t, design.copyWith(customSize: () => const CustomSize(20, 80)), label: _label);
    int across(img.Image i) {
      var from = i.width, to = 0;
      final y = i.height - 30;
      for (var x = 0; x < i.width; x++) {
        if (i.getPixel(x, y).a == 0) continue;
        if (x < from) from = x;
        to = x;
      }
      return to - from;
    }

    expect(across(narrow), closeTo(across(wide), 2));
    expect(across(narrow), lessThan(narrow.width));
  });

  testWidgets('JPEG quality is higher with premium, and the picture is sharp', (t) async {
    final (free, premium) = (await t.runAsync(() async {
      Future<Uint8List> at(bool hiRes) =>
          exporter.render(design, number: 1, format: ExportFormat.jpeg, hiRes: hiRes);
      return (await at(false), await at(true));
    }))!;
    int quality(Uint8List jpeg) {
      // The first number of the brightness table: smaller is finer.
      for (var i = 2; i < jpeg.length; i++) {
        if (jpeg[i] == 0xFF && jpeg[i + 1] == 0xDB) return jpeg[i + 5];
      }
      return -1;
    }

    expect((quality(free), quality(premium)), (3, 2));
  });

  testWidgets('a photo that is gone is an error, not a stamp without a picture', (t) async {
    final broken = StampExporter((_) => MemoryImage(Uint8List.fromList([1, 2, 3])));
    final error = await t.runAsync(() async {
      try {
        await broken.render(design, number: 1, format: ExportFormat.png, hiRes: false);
      } catch (e) {
        return e;
      }
      return null;
    });
    expect(error, isA<StampPhotoMissing>());
  });

  testWidgets('golden: the label', (t) async {
    final bytes = (await t.runAsync(() async {
      await loadAppFonts();
      return exporter.render(design, number: 24, format: ExportFormat.png, hiRes: false, label: _label);
    }))!;
    final picture = (await t.runAsync(() async => (await (await ui.instantiateImageCodec(bytes)).getNextFrame()).image))!;
    await pumpScreen(
      t,
      RepaintBoundary(child: ColoredBox(color: const Color(0xFF7C8794), child: Center(child: RawImage(image: picture)))),
      size: const Size(1000, 1300),
    );
    await expectLater(find.byType(RepaintBoundary).last, matchesGoldenFile('goldens/label.png'));
  });
}

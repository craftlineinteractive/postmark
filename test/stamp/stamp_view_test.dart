import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:postmark/stamp/stamp_design.dart';
import 'package:postmark/stamp/stamp_geometry.dart';
import 'package:postmark/stamp/stamp_painter.dart';
import 'package:postmark/stamp/stamp_view.dart';

import '../support/harness.dart';

const base = StampDesign(
  templateId: 'somewhere-beautiful',
  caption: 'COASTAL MEMORIES',
  dateMark: 'AUG 2026 • POSTMARK',
);

void main() {
  late ui.Image photo;

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    final bytes = await rootBundle.load('assets/samples/amalfi_steps.jpg');
    photo = (await (await ui.instantiateImageCodec(bytes.buffer.asUint8List())).getNextFrame()).image;
  });

  Future<void> golden(WidgetTester t, String name, List<StampDesign> designs, {double width = 1000}) async {
    await pumpScreen(
      t,
      RepaintBoundary(
        child: Container(
          color: const Color(0xFFE6E2D9),
          alignment: Alignment.center,
          child: Wrap(
            spacing: 20,
            runSpacing: 20,
            children: [
              for (final d in designs)
                CustomPaint(
                  size: StampGeometry.of(d).size,
                  painter: StampPainter(design: d, number: 24, photo: photo, shadows: StampView.softShadow),
                ),
            ],
          ),
        ),
      ),
      size: Size(width, 380),
    );
    await expectLater(find.byType(RepaintBoundary).last, matchesGoldenFile('goldens/$name.png'));
  }

  testWidgets('golden: shapes', (t) => golden(t, 'shapes', [
        for (final s in StampShape.values) base.copyWith(shape: s),
      ], width: 1100));

  testWidgets('golden: edges', (t) => golden(t, 'edges', [
        for (final e in EdgeStyle.values) base.copyWith(edge: e),
      ]));

  testWidgets('golden: frames', (t) => golden(t, 'frames', [
        for (final f in FrameStyle.values) base.copyWith(frame: f),
      ]));

  testWidgets('golden: layouts and fonts', (t) => golden(t, 'layouts', [
        base.copyWith(layout: StampLayout.classic, captionFont: CaptionFont.sans),
        base.copyWith(layout: StampLayout.full, captionFont: CaptionFont.italic),
        base.copyWith(layout: StampLayout.editorial),
        base.copyWith(caption: 'A very long caption that cannot possibly fit on one stamp', topRight: () => '42¢'),
      ]));

  testWidgets('golden: effects', (t) => golden(t, 'effects', [
        for (final e in PhotoEffect.values.take(5)) base.withEffect(e),
      ], width: 1200));

  testWidgets('golden: added filters', (t) => golden(t, 'filters', [
        for (final e in PhotoEffect.values.skip(5)) base.withEffect(e),
      ], width: 1440));

  testWidgets('golden: photo, circle and decorations', (t) => golden(t, 'extras', [
        base.copyWith(framing: PhotoFraming.fit),
        base.copyWith(shape: StampShape.circle, framing: PhotoFraming.fit, edge: EdgeStyle.scalloped),
        base.copyWith(showBadge: true, badgeText: 'AMALFI', showBotanical: true, quarterTurns: 1, flipH: true),
        base.copyWith(hiddenLayers: StampLayer.values.toSet(), paper: const Color(0xFFF5C3A8)),
      ]));

  testWidgets('loads the photo and keeps the stamp ratio', (t) async {
    await pumpScreen(t, const Center(child: StampView(design: base, number: 24, width: 104)));
    expect(t.getSize(find.byType(StampView)), const Size(104, 161));
    StampPainter painter() => t
        .widget<CustomPaint>(find.descendant(of: find.byType(StampView), matching: find.byType(CustomPaint)))
        .painter! as StampPainter;
    for (var i = 0; i < 20 && painter().photo == null; i++) {
      await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 50)));
      await t.pump();
    }
    expect(painter().photo, isNotNull);
  });

  test('around a circle, joined scripts keep their words whole', () {
    expect(arcPieces('Été 24'), ['É', 't', 'é', ' ', '2', '4']);
    expect(arcPieces('मेरी यादें'), ['मेरी', ' ', 'यादें']);
    // Read from the right: the first word is the last one along the circle.
    expect(arcPieces('ذكريات الصيف'), ['الصيف', ' ', 'ذكريات']);
    // Thai has no spaces to split at, and its letters do not join.
    expect(arcPieces('จดจำ'), ['จ', 'ด', 'จำ']);
    expect(arcPieces(''), isEmpty);
  });
}

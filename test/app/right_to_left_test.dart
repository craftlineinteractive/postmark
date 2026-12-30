import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:postmark/core/widgets/pm_controls.dart';
import 'package:postmark/data/fixtures.dart';
import 'package:postmark/data/repositories.dart';
import 'package:postmark/features/explore/template_card.dart';
import 'package:postmark/stamp/stamp_design.dart';
import 'package:postmark/stamp/stamp_view.dart';
import 'package:postmark/stamp/template_catalog.dart';

import '../support/harness.dart';

void main() {
  const phone = Size(360, 640);

  /// Every screen, with an album and a stamp from the sample data.
  Future<List<String>> paths(WidgetTester t, MemoryData data) async {
    final album = (await t.runAsync(() => data.collections.watchAll().first))!.first.collection.id;
    final stamp = (await t.runAsync(() => data.stamps.watchIn(album).first))!.first.id;
    return [
      '/onboarding', '/home', '/explore', '/templates/golden-hour', //
      '/create/photo', '/create/camera', '/create/review', '/create/format', '/create/editor', '/create/save',
      '/collections', '/collections/new', '/collections/$album', '/collections/unsorted', '/stamps/$stamp',
      '/settings', '/backup', '/premium',
    ];
  }

  Future<void> open(WidgetTester t, String path, MemoryData data, {double scale = 1}) async {
    await pumpApp(
      t,
      initial: path,
      size: phone,
      textScale: scale,
      rightToLeft: true,
      overrides: [memoryDataProvider.overrideWithValue(data)],
    );
    for (var i = 0; i < 8; i++) {
      await t.pump(const Duration(milliseconds: 250));
    }
  }

  testWidgets('every screen fits a small phone right to left', (t) async {
    final data = MemoryData.sample();
    for (final path in await paths(t, data)) {
      for (final scale in [1.0, 1.3]) {
        await open(t, path, data, scale: scale);
        expect(t.takeException(), isNull, reason: '$path at $scale');
        await t.pumpWidget(const SizedBox());
      }
    }
  });

  testWidgets('the back arrow is on the right', (t) async {
    final data = MemoryData.sample();
    for (final path in ['/backup', '/collections/unsorted', '/templates/golden-hour', '/create/photo']) {
      await open(t, path, data);
      final arrow = find.byWidgetPredicate((w) => w is Icon && (w.icon == Symbols.arrow_back || w.icon == Symbols.close));
      expect(t.getCenter(arrow.first).dx, greaterThan(300), reason: path);
      await t.pumpWidget(const SizedBox());
    }
  });

  testWidgets('menus open inside the screen, under their button', (t) async {
    final data = MemoryData.sample();
    await open(t, (await paths(t, data)).firstWhere((p) => p.startsWith('/stamps/')), data);
    final button = t.getRect(find.byIcon(Symbols.more_vert));
    expect(button.center.dx, lessThan(60));
    await t.tap(find.byIcon(Symbols.more_vert));
    await t.pumpAndSettle();
    final row = t.getRect(find.byIcon(Symbols.drive_file_move));
    final text = t.getRect(find.text('Move to Collection'));
    expect(row.left, greaterThan(text.left));
    expect(text.left, greaterThan(0));
    expect(row.right, lessThan(button.left + 192 + 1));
  });

  testWidgets('buttons and icons placed by hand change sides too', (t) async {
    final data = MemoryData.sample();
    await open(t, '/collections/unsorted', data);
    expect(t.getRect(find.text('Add Stamp')).left, lessThan(60));
    final tile = t.getRect(find.byType(StampView).first);
    final options = t.getRect(find.byIcon(Symbols.more_vert).first);
    expect(options.center.dx, lessThan(tile.center.dx));
    await t.pumpWidget(const SizedBox());

    await open(t, '/collections', data);
    expect(t.getCenter(find.byIcon(Symbols.search)).dx, greaterThan(300));
    await t.pumpWidget(const SizedBox());

    await pumpScreen(
      t,
      Directionality(
        textDirection: TextDirection.rtl,
        child: Center(child: PmSwitch(value: true, onChanged: (_) {}, label: 'x')),
      ),
    );
    final thumb = t.widget<AnimatedAlign>(find.byType(AnimatedAlign));
    expect(thumb.alignment.resolve(TextDirection.rtl), Alignment.centerLeft);
  });

  testWidgets('a slider fills from the right', (t) async {
    Future<Color> leftEnd(TextDirection direction) async {
      final key = GlobalKey();
      await pumpScreen(
        t,
        Directionality(
          textDirection: direction,
          child: Center(
            child: RepaintBoundary(
              key: key,
              child: SizedBox(
                width: 200,
                child: PmSlider(
                  value: 25,
                  min: 0,
                  max: 100,
                  label: 'x',
                  activeColor: const Color(0xFFFF0000),
                  trackColor: const Color(0xFF0000FF),
                  onChanged: (_) {},
                ),
              ),
            ),
          ),
        ),
      );
      final pixels = await _pixels(t, key);
      final i = (16 * 200 + 5) * 4;
      return Color.fromARGB(255, pixels[i], pixels[i + 1], pixels[i + 2]);
    }

    expect(await leftEnd(TextDirection.ltr), const Color(0xFFFF0000));
    expect(await leftEnd(TextDirection.rtl), const Color(0xFF0000FF));
  });

  testWidgets('stamps are never mirrored', (t) async {
    Future<Uint8List> draw(TextDirection direction, Widget art) async {
      final key = GlobalKey();
      await pumpScreen(
        t,
        Directionality(
          textDirection: direction,
          child: Center(child: RepaintBoundary(key: key, child: SizedBox(width: 208, child: art))),
        ),
      );
      return _pixels(t, key);
    }

    StampView stamp(StampDesign design) => StampView(design: design, number: 24, width: 208);
    for (final art in [
      stamp(const StampDesign()),
      // A photo that cannot be read shows a message on the stamp instead.
      stamp(const StampDesign(photoHash: 'assets/samples/missing.jpg')),
      TemplateArt(templateCatalog.first),
    ]) {
      final expected = await draw(TextDirection.ltr, art);
      expect(await draw(TextDirection.rtl, art), expected);
    }
  });
}

Future<Uint8List> _pixels(WidgetTester t, GlobalKey key) async {
  await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 50)));
  await t.pump();
  final boundary = key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
  return (await t.runAsync(() async {
    final image = await boundary.toImage();
    final data = await image.toByteData(format: ui.ImageByteFormat.rawRgba);
    image.dispose();
    return data!.buffer.asUint8List();
  }))!;
}

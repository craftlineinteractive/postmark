import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:postmark/core/widgets/pm_controls.dart';
import 'package:postmark/features/create/stamp_draft.dart';
import 'package:postmark/stamp/stamp_design.dart';
import 'package:postmark/stamp/stamp_view.dart';

import '../support/harness.dart';

void main() {
  Future<GoRouter> open(WidgetTester t, {Size size = const Size(390, 884), double scale = 1}) async {
    final router = await pumpApp(t, initial: '/create/review', size: size, textScale: scale);
    await t.pumpAndSettle();
    return router;
  }

  StampDraft draft(WidgetTester t) =>
      ProviderScope.containerOf(t.element(find.text('Retake'))).read(stampDraftProvider);
  Future<void> press(WidgetTester t, String text) async {
    await t.ensureVisible(find.text(text).last);
    await t.tap(find.text(text).last);
    await t.pumpAndSettle();
  }

  testWidgets('review: Landscape + Large reads "Large · 60×46 mm"; Continue opens the editor', (t) async {
    final router = await open(t);
    expect(find.text('Medium · 36×48 mm'), findsOneWidget);
    await press(t, 'Landscape');
    await press(t, 'Large');
    expect(find.text('Large · 60×46 mm'), findsOneWidget);
    await press(t, 'Continue to Editor');
    expect(router.state.uri.path, '/create/editor');
  });

  testWidgets('a free style is applied and keeps the photo and shape', (t) async {
    await open(t);
    await press(t, 'Circle');
    final photo = draft(t).design.photoHash;
    await press(t, 'Coastal Post');
    expect(draft(t).design.templateId, 'coastal-post');
    expect(draft(t).design.caption, 'COASTAL POST');
    expect(draft(t).design.shape, StampShape.circle);
    expect(draft(t).design.photoHash, photo);
  });

  testWidgets('a premium style opens Premium and changes nothing', (t) async {
    final router = await open(t);
    final before = draft(t).design;
    await press(t, 'Atelier');
    expect(router.state.uri.path, '/premium');
    router.pop();
    await t.pumpAndSettle();
    expect(draft(t).design, before);
  });

  testWidgets('Edit Photo turns, flips and adjusts; Reset undoes it all', (t) async {
    await open(t);
    await press(t, 'Edit Photo');
    await press(t, 'Rotate');
    await press(t, 'Flip');
    await press(t, 'Crop');
    final brightness = find.byType(PmSlider).first;
    expect(t.widget<PmSlider>(brightness).min, 60);
    expect(t.widget<PmSlider>(brightness).max, 140);
    expect(t.widget<PmSlider>(find.byType(PmSlider).last).min, 40);
    expect(t.widget<PmSlider>(find.byType(PmSlider).last).max, 160);
    await t.tapAt(t.getTopRight(brightness) + const Offset(-1, 16));
    await t.pumpAndSettle();
    final edited = draft(t).design;
    expect(edited.quarterTurns, 1);
    expect(edited.flipH || edited.flipV, isTrue);
    expect(edited.photoScale, greaterThan(1));
    expect(edited.adjustments.brightness, 140);
    await press(t, 'Reset');
    final reset = draft(t).design;
    expect(reset.quarterTurns, 0);
    expect(reset.flipH || reset.flipV, isFalse);
    expect(reset.photoScale, 1);
    expect(reset.adjustments, const PhotoAdjustments());
  });

  testWidgets('after Crop the photo can be dragged and pinched in the preview', (t) async {
    await open(t);
    final photo = find.byType(StampView);
    Future<void> drag() async {
      await t.timedDrag(photo, const Offset(25, 25), const Duration(milliseconds: 200));
      await t.pumpAndSettle();
    }

    await drag();
    expect(draft(t).design.photoOffset, Offset.zero, reason: 'not before Crop');
    await press(t, 'Edit Photo');
    await press(t, 'Crop');
    await t.tapAt(const Offset(195, 20));
    await t.pumpAndSettle();
    expect(find.text('Drag or pinch the photo to position it'), findsOneWidget);
    await t.pump(const Duration(seconds: 4));
    await drag();
    expect(draft(t).design.photoOffset.dx, greaterThan(0));
    final a = await t.startGesture(t.getCenter(photo) - const Offset(20, 0));
    final b = await t.startGesture(t.getCenter(photo) + const Offset(20, 0));
    await b.moveBy(const Offset(40, 0));
    await b.moveBy(const Offset(40, 0));
    await a.up();
    await b.up();
    await t.pumpAndSettle();
    expect(draft(t).design.photoScale, greaterThan(1.5));
    // Crop again puts the whole photo back and lets the page scroll.
    await press(t, 'Edit Photo');
    await press(t, 'Crop');
    await t.tapAt(const Offset(195, 20));
    await t.pumpAndSettle();
    final whole = draft(t).design;
    expect((whole.photoScale, whole.photoOffset), (1, Offset.zero));
    await drag();
    expect(draft(t).design, whole);
  });

  testWidgets('Replace offers the gallery and the camera', (t) async {
    await open(t);
    await press(t, 'Replace');
    expect(find.text('Take a New Photo'), findsOneWidget);
    await press(t, 'Choose from Gallery');
    expect(draft(t).design.photoHash, 'assets/samples/friends_pier.jpg');
    expect(find.text('Replace Photo'), findsNothing);
  });

  for (final (size, scale) in [(const Size(390, 884), 1.0), (const Size(360, 640), 1.3)]) {
    testWidgets('fits at $size with text ×$scale', (t) async {
      await open(t, size: size, scale: scale);
      for (final shape in ['Landscape', 'Square', 'Circle']) {
        await press(t, shape);
        expect(t.takeException(), isNull);
      }
      await press(t, 'Edit Photo');
      expect(t.takeException(), isNull);
    });
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:postmark/core/widgets/pm_controls.dart';
import 'package:postmark/features/create/stamp_draft.dart';
import 'package:postmark/features/editor/editor_palette.dart';
import 'package:postmark/premium/plans.dart';
import 'package:postmark/stamp/stamp_design.dart';
import 'package:postmark/stamp/stamp_view.dart';

import '../support/harness.dart';

void main() {
  Future<GoRouter> open(
    WidgetTester t, {
    bool premium = false,
    Size size = const Size(390, 884),
    double scale = 1,
  }) async {
    final router = await pumpApp(
      t,
      initial: '/create/editor',
      size: size,
      textScale: scale,
      overrides: [isPremiumProvider.overrideWithValue(premium)],
    );
    await t.pumpAndSettle();
    return router;
  }

  ProviderContainer container(WidgetTester t) => ProviderScope.containerOf(t.element(find.text('Done')));
  StampDesign design(WidgetTester t) => container(t).read(stampDraftProvider).design;
  Future<void> press(WidgetTester t, String text) async {
    await t.ensureVisible(find.text(text).last);
    await t.pumpAndSettle();
    await t.tap(find.text(text).last);
    await t.pumpAndSettle();
  }

  Future<void> pressIcon(WidgetTester t, String label) async {
    await t.tap(find.bySemanticsLabel(label));
    await t.pumpAndSettle();
  }

  const panels = {
    'Photo': 'PHOTO ADJUSTMENTS',
    'Frame': 'STAMP FRAME',
    'Border': 'PERFORATED BORDER',
    'Background': 'STAMP PAPER COLOUR',
    'Text': 'TYPOGRAPHY & CAPTIONS',
    'Elements': 'POSTAL DETAILS & STICKERS',
    'Effects': 'PHOTO EFFECTS',
    'Layout': 'COMPOSITION LAYOUT',
  };

  testWidgets('each of the 8 tools shows its own panel', (t) async {
    await open(t);
    for (final MapEntry(key: tool, value: title) in panels.entries) {
      await press(t, tool);
      for (final other in panels.values) {
        expect(find.text(other), other == title ? findsOneWidget : findsNothing);
      }
    }
  });

  testWidgets('light workspace changes surroundings, not the stamp', (t) async {
    await open(t);
    Color background() => t.widget<Scaffold>(find.byType(Scaffold).last).backgroundColor!;
    final stamp = t.widget<StampView>(find.byType(StampView)).design;
    expect(background(), EditorPalette.dark.workspace);
    await pressIcon(t, 'Light editor workspace');
    expect(background(), EditorPalette.light.workspace);
    expect(t.widget<StampView>(find.byType(StampView)).design, stamp);
    await pressIcon(t, 'Dark editor workspace');
    expect(background(), EditorPalette.dark.workspace);
  });

  testWidgets('B&W (saturation 0) with the 50–150 slider: thumb rests at 50, value stays 0, no crash', (t) async {
    await open(t, premium: true);
    await press(t, 'Effects');
    await press(t, 'B&W');
    await press(t, 'Photo');
    await press(t, 'Saturation');
    expect(find.text('0%'), findsOneWidget);
    expect(t.widget<Slider>(find.byType(Slider)).value, 50);
    expect(design(t).adjustments.saturation, 0);
    expect(t.takeException(), isNull);
  });

  testWidgets('zoom stops at 75 and 130; Fit returns to 100', (t) async {
    await open(t);
    final wide = t.getSize(find.byType(StampView)).width;
    for (var i = 0; i < 5; i++) {
      await pressIcon(t, 'Zoom in');
    }
    expect(find.text('130%'), findsOneWidget);
    expect(t.getSize(find.byType(StampView)).width, closeTo(wide * 1.3, .1));
    for (var i = 0; i < 8; i++) {
      await pressIcon(t, 'Zoom out');
    }
    expect(find.text('75%'), findsOneWidget);
    await press(t, 'Fit');
    expect(find.text('100%'), findsWidgets);
    expect(t.getSize(find.byType(StampView)).width, wide);
  });

  const locked = [
    ('Frame', 'Ornate'),
    ('Border', 'Scalloped'),
    ('Effects', 'B&W'),
    ('Elements', 'Botanical Pack'),
    ('Layout', 'Editorial'),
  ];

  testWidgets('Ornate, Scalloped, B&W, Botanical Pack and Editorial call onLocked when free', (t) async {
    final router = await open(t);
    final before = design(t);
    for (final (tool, item) in locked) {
      await press(t, tool);
      await press(t, item);
      expect(router.state.uri.path, '/premium', reason: item);
      router.pop();
      await t.pumpAndSettle();
      expect(design(t), before);
    }
  });

  testWidgets('the same five apply with premium', (t) async {
    final router = await open(t, premium: true);
    for (final (tool, item) in locked) {
      await press(t, tool);
      await press(t, item);
      expect(router.state.uri.path, '/create/editor');
    }
    final d = design(t);
    expect(d.frame, FrameStyle.ornate);
    expect(d.edge, EdgeStyle.scalloped);
    expect(d.adjustments, PhotoEffect.bw.adjustments);
    expect(d.showBotanical, isTrue);
    expect(d.layout, StampLayout.editorial);
  });

  testWidgets('photo tools change the photo and Restore original undoes them', (t) async {
    await open(t);
    await press(t, 'Rotate');
    await press(t, 'Flip H');
    // On its side, the photo's own vertical flip is what mirrors it.
    expect((design(t).quarterTurns, design(t).flipH, design(t).flipV), (1, false, true));
    await press(t, 'Warmth');
    expect((t.widget<PmSlider>(find.byType(PmSlider)).min, t.widget<PmSlider>(find.byType(PmSlider)).max), (0, 80));
    await t.tapAt(t.getCenter(find.byType(Slider)));
    await t.pumpAndSettle();
    expect(design(t).adjustments.warmth, 40);
    await press(t, 'Restore original');
    expect(design(t), design(t).withoutPhotoEdits());
    expect(find.text('Photo restored'), findsOneWidget);
    await t.pump(const Duration(seconds: 3));
  });

  testWidgets('dragging the photo on the canvas moves it', (t) async {
    await open(t);
    await t.timedDrag(
      find.bySemanticsLabel('Select photograph layer'),
      const Offset(60, 60),
      const Duration(milliseconds: 200),
    );
    await t.pumpAndSettle();
    expect(design(t).photoOffset, isNot(Offset.zero));
  });

  testWidgets('tapping the caption opens its text and shows the Text tool', (t) async {
    await open(t);
    await pressIcon(t, 'Edit caption text');
    await t.enterText(find.byType(TextField), 'LAKE DAYS');
    await press(t, 'Save');
    expect(design(t).caption, 'LAKE DAYS');
    expect(find.text('TYPOGRAPHY & CAPTIONS'), findsOneWidget);
  });

  testWidgets('layers hide and show; the paper is locked', (t) async {
    await open(t);
    await press(t, 'Layers');
    await pressIcon(t, 'Hide Main Photo');
    await pressIcon(t, 'Hide Title & Date');
    expect(design(t).hiddenLayers, {StampLayer.photo, StampLayer.title});
    await pressIcon(t, 'Show Main Photo');
    expect(design(t).hiddenLayers, {StampLayer.title});
    expect(find.bySemanticsLabel('Hide Paper Background'), findsNothing);
  });

  testWidgets('more menu: guides, and Reset design keeps the photo, shape and size', (t) async {
    await open(t);
    final drafts = container(t).read(stampDraftProvider.notifier);
    drafts.start(photo: 'assets/samples/friends_pier.jpg', takenAt: DateTime(2026), templateId: 'coastal-post');
    drafts.edit((d) => d.copyWith(shape: StampShape.square));
    final before = design(t);
    drafts.edit((d) => d.copyWith(
          paper: const Color(0xFFA8B99D),
          caption: 'X',
          quarterTurns: 2,
          frame: FrameStyle.minimal,
        ));
    await t.pumpAndSettle();
    await pressIcon(t, 'More editor options');
    await press(t, 'Show guides');
    await pressIcon(t, 'More editor options');
    expect(find.text('Hide guides'), findsOneWidget);
    await press(t, 'Reset design');
    expect(design(t), before);
  });

  testWidgets('Done opens Save Stamp', (t) async {
    final router = await open(t);
    await press(t, 'Done');
    expect(router.state.uri.path, '/create/save');
  });

  for (final (size, scale) in [(const Size(390, 884), 1.0), (const Size(360, 640), 1.3)]) {
    testWidgets('fits at $size with text ×$scale', (t) async {
      await open(t, size: size, scale: scale);
      for (final shape in StampShape.values) {
        container(t).read(stampDraftProvider.notifier).edit((d) => d.copyWith(shape: shape));
        await t.pumpAndSettle();
        expect(t.takeException(), isNull);
      }
      for (final tool in panels.keys) {
        await press(t, tool);
        expect(t.takeException(), isNull);
      }
      await press(t, 'Layers');
      expect(t.takeException(), isNull);
    });
  }
}

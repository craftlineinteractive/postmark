import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:postmark/core/widgets/pm_buttons.dart';
import 'package:postmark/core/widgets/pm_controls.dart';
import 'package:postmark/data/settings_store.dart';
import 'package:postmark/features/create/stamp_draft.dart';
import 'package:postmark/features/editor/editor_palette.dart';
import 'package:postmark/features/editor/panel_parts.dart';
import 'package:postmark/premium/premium_controller.dart';
import 'package:postmark/stamp/stamp_design.dart';
import 'package:postmark/stamp/stamp_view.dart';

import '../support/harness.dart';
import '../support/memory_drafts.dart';

void main() {
  Future<GoRouter> open(
    WidgetTester t, {
    bool premium = false,
    Size size = const Size(390, 884),
    double scale = 1,
    List<Override> more = const [],
  }) async {
    final router = await pumpApp(
      t,
      initial: '/create/editor',
      size: size,
      textScale: scale,
      overrides: [isPremiumProvider.overrideWithValue(premium), ...more],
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

  testWidgets('the effects row has all 11; four are locked and a filter marks its tile', (t) async {
    const names = ['Natural', 'Warm Film', 'Soft Vintage', 'Matte', 'B&W', 'Vivid', 'Cinema', 'Cool Mist', 'Rose', 'Sepia', 'Dusk'];
    final router = await open(t);
    await press(t, 'Effects');
    List<String> chosen() => [
          for (final o in t.widgetList<PanelOption>(find.byType(PanelOption))) if (o.selected) o.label,
        ];
    expect([for (final o in t.widgetList<PanelOption>(find.byType(PanelOption))) o.label], names);
    for (final (i, name) in names.indexed) {
      final effect = PhotoEffect.values[i];
      final before = design(t);
      await press(t, name);
      if (effect.premium) {
        expect(router.state.uri.path, '/premium', reason: name);
        router.pop();
        await t.pumpAndSettle();
        expect(design(t), before);
      } else {
        expect(design(t).effect, effect);
        expect(chosen(), [name]);
      }
    }
    // A slider keeps the tint, but the photo is then no longer the plain filter.
    await press(t, 'Rose');
    await press(t, 'Photo');
    await t.tapAt(t.getCenter(find.byType(Slider)));
    await t.pumpAndSettle();
    expect(design(t).tint, PhotoEffect.rose.tint);
    await press(t, 'Effects');
    expect(chosen(), isEmpty);
    await press(t, 'Photo');
    await press(t, 'Restore original');
    expect(design(t).tint, PhotoTint.none);
    await t.pump(const Duration(seconds: 3));
  });

  testWidgets('Cinema, Sepia and Dusk apply with premium', (t) async {
    await open(t, premium: true);
    await press(t, 'Effects');
    for (final (name, effect) in [('Cinema', PhotoEffect.cinema), ('Sepia', PhotoEffect.sepia), ('Dusk', PhotoEffect.dusk)]) {
      await press(t, name);
      expect(design(t).effect, effect);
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

  testWidgets('undo and redo: off until there is something, a slider drag is one step', (t) async {
    await open(t);
    PmIconButton button(String label) =>
        t.widget(find.byWidgetPredicate((w) => w is PmIconButton && w.label == label));
    expect((button('Undo last edit').onTap, button('Redo edit').onTap), (null, null));
    final before = design(t);
    await t.timedDrag(find.byType(Slider), const Offset(60, 0), const Duration(milliseconds: 300));
    await t.pumpAndSettle();
    final slid = design(t);
    expect(slid.adjustments.brightness, greaterThan(100));
    await press(t, 'Rotate');
    await pressIcon(t, 'Undo last edit');
    expect(design(t), slid);
    await pressIcon(t, 'Undo last edit');
    expect(design(t), before);
    expect(button('Undo last edit').onTap, isNull);
    await pressIcon(t, 'Redo edit');
    expect(design(t), slid);
  });

  testWidgets('dragging the photo, a layer and the caption are each one step', (t) async {
    await open(t);
    final start = design(t);
    await t.timedDrag(
      find.bySemanticsLabel('Select photograph layer'),
      const Offset(60, 60),
      const Duration(milliseconds: 200),
    );
    await t.pumpAndSettle();
    final moved = design(t);
    expect(moved, isNot(start));
    await press(t, 'Layers');
    await pressIcon(t, 'Hide Main Photo');
    await t.tapAt(const Offset(195, 60));
    await t.pumpAndSettle();
    await pressIcon(t, 'Edit caption text');
    await t.enterText(find.byType(TextField), 'x' * 50);
    await press(t, 'Save');
    expect(design(t).caption, 'x' * 40);
    await pressIcon(t, 'Undo last edit');
    expect((design(t).caption, design(t).shows(StampLayer.photo)), (start.caption, false));
    await pressIcon(t, 'Undo last edit');
    expect(design(t), moved);
    await pressIcon(t, 'Undo last edit');
    expect(design(t), start);
  });

  group('closing with changes', () {
    Future<GoRouter> edited(WidgetTester t, {required bool autoSave, MemoryDrafts? drafts}) async {
      final router = await open(t, more: [
        if (drafts != null) testDraftsProvider.overrideWithValue(drafts),
      ]);
      container(t).read(settingsProvider).autoSaveDrafts = autoSave;
      container(t).read(stampDraftProvider.notifier).start(photo: 'assets/samples/friends_pier.jpg', takenAt: DateTime(2026));
      await container(t).read(stampDraftProvider.notifier).save();
      await t.pumpAndSettle();
      await press(t, 'Rotate');
      return router;
    }

    testWidgets('auto-save on: closes without asking and the draft is on the phone', (t) async {
      final drafts = MemoryDrafts();
      final router = await edited(t, autoSave: true, drafts: drafts);
      await pressIcon(t, 'Close editor');
      expect(router.state.uri.path, '/create/format');
      expect(drafts.saved!.design.quarterTurns, 1);
    });

    testWidgets('auto-save off: asks; outside the dialog stays, Discard undoes the changes', (t) async {
      final drafts = MemoryDrafts();
      final router = await edited(t, autoSave: false, drafts: drafts);
      await pressIcon(t, 'Close editor');
      expect(find.text('Save your changes?'), findsOneWidget);
      await t.tapAt(const Offset(5, 5));
      await t.pumpAndSettle();
      expect((router.state.uri.path, design(t).quarterTurns), ('/create/editor', 1));
      final app = container(t);
      await t.binding.handlePopRoute();
      await t.pumpAndSettle();
      await press(t, 'Discard');
      expect(router.state.uri.path, '/create/format');
      expect((app.read(stampDraftProvider).design.quarterTurns, drafts.saved!.design.quarterTurns), (0, 0));
    });

    testWidgets('auto-save off: Save Draft keeps the changes and closes', (t) async {
      final drafts = MemoryDrafts();
      final router = await edited(t, autoSave: false, drafts: drafts);
      await pressIcon(t, 'Close editor');
      await press(t, 'Save Draft');
      expect(router.state.uri.path, '/create/format');
      expect(drafts.saved!.design.quarterTurns, 1);
    });

    testWidgets('a full phone: auto-save could not keep them, so it asks', (t) async {
      final drafts = MemoryDrafts();
      final router = await edited(t, autoSave: true, drafts: drafts);
      drafts.fails = true;
      await press(t, 'Rotate');
      await pressIcon(t, 'Close editor');
      expect(find.text('Save your changes?'), findsOneWidget);
      await press(t, 'Save Draft');
      expect(find.text('Save your changes?'), findsNothing);
      expect(router.state.uri.path, '/create/editor', reason: 'still not saved, so nothing is lost');
      await t.pump(const Duration(seconds: 4));
    });

    testWidgets('nothing changed: closes at once', (t) async {
      final router = await open(t);
      container(t).read(settingsProvider).autoSaveDrafts = false;
      await pressIcon(t, 'Close editor');
      expect(router.state.uri.path, '/create/format');
    });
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

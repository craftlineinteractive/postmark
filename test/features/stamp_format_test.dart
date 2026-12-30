import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:postmark/core/widgets/pm_buttons.dart';
import 'package:postmark/features/create/stamp_draft.dart';
import 'package:postmark/premium/premium_controller.dart';
import 'package:postmark/stamp/stamp_design.dart';
import 'package:postmark/stamp/stamp_view.dart';

import '../support/harness.dart';

void main() {
  Future<GoRouter> open(
    WidgetTester t, {
    bool premium = true,
    Size size = const Size(390, 884),
    double scale = 1,
  }) async {
    final router = await pumpApp(
      t,
      initial: '/create/format',
      size: size,
      textScale: scale,
      overrides: [isPremiumProvider.overrideWithValue(premium)],
    );
    await t.pumpAndSettle();
    return router;
  }

  StampDraftController drafts(WidgetTester t) =>
      ProviderScope.containerOf(t.element(find.text('Stamp Setup'))).read(stampDraftProvider.notifier);
  StampDesign design(WidgetTester t) =>
      ProviderScope.containerOf(t.element(find.text('Stamp Setup'))).read(stampDraftProvider).design;
  Future<void> press(WidgetTester t, String text) async {
    await t.ensureVisible(find.text(text).last);
    await t.pumpAndSettle();
    await t.tap(find.text(text).last);
    await t.pumpAndSettle();
  }

  Finder width() => find.byType(TextField).first;
  Finder height() => find.byType(TextField).last;
  String text(WidgetTester t, Finder field) => t.widget<TextField>(field).controller!.text;
  bool canApply(WidgetTester t) =>
      t.widget<PmPrimaryButton>(find.widgetWithText(PmPrimaryButton, 'Apply Size')).onPressed != null;

  testWidgets('locked ratio: width 60 sets height 80', (t) async {
    await open(t);
    await press(t, 'Custom size');
    await t.enterText(width(), '60');
    await t.pump();
    expect(text(t, height()), '80');
    await t.enterText(height(), '60');
    await t.pump();
    expect(text(t, width()), '45');

    await press(t, 'Lock ratio');
    await t.enterText(width(), '50');
    await t.pump();
    expect(text(t, height()), '60');
    await press(t, 'Apply Size');
    expect(design(t).customSize, const CustomSize(50, 60));
    expect(find.text('50×60 mm · Portrait'), findsOneWidget);
  });

  testWidgets('changing the unit converts, and going back loses nothing', (t) async {
    await open(t);
    await press(t, 'Custom size');
    expect((text(t, width()), text(t, height())), ('45', '60'));
    await press(t, 'cm');
    expect((text(t, width()), text(t, height())), ('4.5', '6.0'));
    await press(t, 'in');
    expect((text(t, width()), text(t, height())), ('1.8', '2.4'));
    await press(t, 'mm');
    expect((text(t, width()), text(t, height())), ('45', '60'));
  });

  testWidgets('empty or "." input disables Apply and does not crash', (t) async {
    await open(t);
    await press(t, 'Custom size');
    expect(canApply(t), isTrue);
    for (final bad in ['', '.', '..', '5', '121']) {
      await t.enterText(width(), bad);
      await t.pump();
      expect(canApply(t), isFalse, reason: '"$bad"');
      await press(t, 'cm');
      await press(t, 'mm');
      expect(t.takeException(), isNull);
    }
    await t.enterText(width(), '45,5');
    await t.pump();
    expect(canApply(t), isTrue);
  });

  testWidgets('Custom size without premium opens Premium', (t) async {
    final router = await open(t, premium: false);
    await press(t, 'Custom size');
    expect(router.state.uri.path, '/premium');
  });

  testWidgets('Reset restores the template defaults', (t) async {
    await open(t);
    final before = design(t);
    await press(t, 'Landscape');
    await press(t, 'Large');
    await press(t, 'Fit Photo');
    expect(design(t).framing, PhotoFraming.fit);
    expect(find.text('Large · Landscape'), findsOneWidget);
    expect(find.text('Landscape · Large'), findsOneWidget);
    expect(find.text('4 : 3'), findsOneWidget);
    await press(t, 'Reset');
    expect(design(t), before);
    expect(find.text('Restored template defaults'), findsOneWidget);
    await t.pump(const Duration(seconds: 3));
  });

  testWidgets('choosing a shape or size ends a custom size', (t) async {
    await open(t);
    drafts(t).edit((d) => d.copyWith(customSize: () => const CustomSize(30, 90)));
    await t.pumpAndSettle();
    expect(find.text('1 : 3'), findsOneWidget);
    await press(t, 'Medium');
    expect(design(t).customSize, isNull);
    drafts(t).edit((d) => d.copyWith(customSize: () => const CustomSize(30, 90)));
    await press(t, 'Square');
    expect(design(t).customSize, isNull);
  });

  testWidgets('Adjust photo lets a drag or pinch move the photo; without it the page scrolls', (t) async {
    await open(t, size: const Size(360, 640));
    await t.drag(find.byType(StampView), const Offset(0, -30));
    await t.pumpAndSettle();
    expect(design(t).photoOffset, Offset.zero);

    await press(t, 'Adjust photo');
    final centre = t.getCenter(find.byType(StampView));
    final a = await t.startGesture(centre - const Offset(20, 0));
    final b = await t.startGesture(centre + const Offset(20, 0));
    await a.moveBy(const Offset(-20, 0));
    await b.moveBy(const Offset(20, 0));
    await a.up();
    await b.up();
    await t.pumpAndSettle();
    expect(design(t).photoScale, closeTo(2, .3));
    await t.drag(find.byType(StampView), const Offset(0, 40));
    await t.pumpAndSettle();
    expect(design(t).photoOffset.dy, greaterThan(0));
    await t.drag(find.byType(StampView), const Offset(0, 2000));
    await t.pumpAndSettle();
    expect(design(t).photoOffset.dy, 1);
  });

  testWidgets('Continue opens the editor', (t) async {
    final router = await open(t);
    await press(t, 'Continue to Editor');
    expect(router.state.uri.path, '/create/editor');
  });

  for (final (size, scale) in [(const Size(390, 884), 1.0), (const Size(360, 640), 1.3)]) {
    testWidgets('fits at $size with text ×$scale', (t) async {
      await open(t, size: size, scale: scale);
      for (final shape in ['Landscape', 'Square', 'Circle', 'Large']) {
        await press(t, shape);
        expect(t.takeException(), isNull);
      }
      await press(t, 'Custom size');
      expect(t.takeException(), isNull);
      for (final (w, h) in [('20', '150'), ('120', '20')]) {
        if (find.text('Apply Size').evaluate().isEmpty) await press(t, 'Custom size');
        await press(t, 'Lock ratio');
        await t.enterText(width(), w);
        await t.enterText(height(), h);
        await press(t, 'Apply Size');
        expect(t.takeException(), isNull);
      }
    });
  }
}

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:postmark/features/create/stamp_draft.dart';
import 'package:postmark/stamp/stamp_view.dart';
import 'package:postmark/stamp/template_catalog.dart';

import '../support/fixtures.dart';
import '../support/harness.dart';
import '../support/sample_share.dart';

/// The date printed on a stamp is the stamp's own on every screen.
void main() {
  const photo = 'assets/samples/cafe_table.jpg';
  String printed(WidgetTester t) => t.widget<StampView>(find.byType(StampView).last).design.dateMark;

  testWidgets('a new stamp shows the photo\'s month, and the new one once the date is changed', (t) async {
    final router = await pumpApp(t, initial: '/home', overrides: [memoryDataProvider.overrideWithValue(MemoryData.empty())]);
    ProviderScope.containerOf(t.element(find.byType(Scaffold).first))
        .read(stampDraftProvider.notifier)
        .start(photo: photo, takenAt: DateTime(2024, 5, 9), templateId: 'somewhere-beautiful');
    for (final step in ['format', 'editor', 'save']) {
      unawaited(router.push('/create/$step'));
      await t.pumpAndSettle();
      expect(printed(t), 'MAY 2024 • POSTMARK', reason: step);
    }
    await t.tap(find.text('5/9/2024'));
    await t.pumpAndSettle();
    await t.tap(find.byTooltip('Previous month'));
    await t.pumpAndSettle();
    await t.tap(find.text('17'));
    await t.tap(find.text('OK'));
    await t.pumpAndSettle();
    expect(printed(t), 'APR 2024 • POSTMARK');
    await t.pump(const Duration(seconds: 1));
  });

  testWidgets('a stamp saved with the sample text shows its own date in its album, alone and in the picture', (t) async {
    final data = MemoryData.empty();
    final phone = SampleShare();
    final design = templateById('somewhere-beautiful').design.copyWith(photoHash: () => photo);
    final stamp = (await t.runAsync(() => data.stamps.create(name: 'Steps', date: DateTime(2019, 3, 8), design: design)))!;
    for (final (language, mark) in [('en', 'MAR 2019 • POSTMARK'), ('es', 'MAR 2019 • POSTMARK'), ('it', 'MAR 2019 • POSTMARK'), ('ja', '2019年3月 • POSTMARK')]) {
      final router = await pumpApp(t, initial: '/collections/unsorted', language: language, overrides: [
        memoryDataProvider.overrideWithValue(data),
        testShareProvider.overrideWithValue(phone),
      ]);
      await t.pumpAndSettle();
      expect(printed(t), mark);
      unawaited(router.push('/stamps/${stamp.id}'));
      await t.pumpAndSettle();
      expect(printed(t), mark);
      if (language == 'en') {
        await t.tap(find.text('Save'));
        await t.pumpAndSettle();
        expect(phone.rendered.single.design.dateMark, mark);
        await t.pump(const Duration(seconds: 3));
      }
    }
    // What is stored was not touched.
    expect((await t.runAsync(() => data.stamps.watch(stamp.id).first))!.design, design);
  });
}

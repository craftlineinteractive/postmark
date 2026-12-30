import 'package:flutter/widgets.dart' show Size, SizedBox;
import 'package:flutter_test/flutter_test.dart';

import 'fixtures.dart';
import 'harness.dart';

/// Opens every screen on a small phone in each of [languages].
/// The languages are spread over a few test files, which run side by side.
void fitsEveryScreen(List<String> languages) {
  for (final code in languages) {
    testWidgets('$code fits every screen of a small phone', (t) async {
      final data = MemoryData.sample();
      final album = (await t.runAsync(() => data.collections.watchAll().first))!.first.collection.id;
      final stamp = (await t.runAsync(() => data.stamps.watchIn(album).first))!.first.id;
      for (final path in [
        '/onboarding', '/home', '/explore', '/templates/golden-hour', '/create/photo', '/create/camera', //
        '/create/review', '/create/format', '/create/editor', '/create/save', '/collections', '/collections/new',
        '/collections/$album', '/collections/unsorted', '/stamps/$stamp', '/settings', '/backup', '/premium',
      ]) {
        await pumpApp(
          t,
          initial: path,
          size: const Size(360, 640),
          language: code,
          overrides: [memoryDataProvider.overrideWithValue(data)],
        );
        for (var i = 0; i < 6; i++) {
          await t.pump(const Duration(milliseconds: 250));
        }
        expect(t.takeException(), isNull, reason: path);
        await t.pumpWidget(const SizedBox());
      }
    });
  }
}

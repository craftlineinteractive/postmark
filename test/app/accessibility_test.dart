import 'package:flutter/widgets.dart' show Size, SizedBox;
import 'package:flutter_test/flutter_test.dart';

import '../support/fixtures.dart';
import '../support/harness.dart';

/// Drawn smaller in the mockups, and with no room to grow: halves of a joined
/// switch, the onboarding dots (Continue and a swipe do the same) and text fields.
const _small = [
  'Book view', 'Grid view', 'List view', 'Light editor workspace', 'Dark editor workspace', //
  'Slide 1 of 3', 'Slide 2 of 3', 'Slide 3 of 3', 'Search collections', 'Stamp name', 'Collection name', 'Location', 'Date',
  'Edit caption text',
];

void main() {
  for (final path in [
    '/onboarding', '/home', '/explore', '/templates/golden-hour', '/create/photo', '/create/camera', //
    '/create/review', '/create/format', '/create/editor', '/create/save', '/collections', '/collections/new',
    '/collections/album', '/collections/unsorted', '/stamps/stamp', '/settings', '/backup', '/premium',
  ]) {
    testWidgets('$path: everything to tap has a label and is 48 dp large', (t) async {
      final semantics = t.ensureSemantics();
      final data = MemoryData.sample();
      final album = (await t.runAsync(() => data.collections.watchAll().first))!.first.collection.id;
      final stamp = (await t.runAsync(() => data.stamps.watchIn(album).first))!.first.id;
      await pumpApp(
        t,
        initial: path.replaceFirst('/album', '/$album').replaceFirst(RegExp(r'/stamp$'), '/$stamp'),
        // Tall, so that the whole screen is laid out.
        size: const Size(390, 3000),
        overrides: [memoryDataProvider.overrideWithValue(data)],
      );
      for (var i = 0; i < 6; i++) {
        await t.pump(const Duration(milliseconds: 250));
      }
      final label = await labeledTapTargetGuideline.evaluate(t);
      final size = await androidTapTargetGuideline.evaluate(t);
      final tooSmall = (size.reason ?? '').split(RegExp(r'\n(?=SemanticsNode)')).where(
            (node) => !_small.any((name) => node.contains('label: "$name')),
          );
      expect('${label.reason ?? ''}${tooSmall.join('\n')}'.trim(), '');
      await t.pumpWidget(const SizedBox());
      semantics.dispose();
    });
  }
}

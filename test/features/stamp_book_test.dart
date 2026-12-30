import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:postmark/stamp/stamp_design.dart';
import 'package:postmark/stamp/stamp_view.dart';

import '../support/fixtures.dart';
import '../support/harness.dart';

void main() {
  late MemoryData data;
  late String album;

  /// An album with stamps "S1" (newest) to "S[count]", a week apart.
  Future<void> fill(int count, {String description = '', DateTime? newest}) async {
    data = MemoryData.empty();
    album = (await data.collections.create(name: 'Lake', description: description)).id;
    final last = newest ?? DateTime(2026, 12, 20);
    for (var i = count; i > 0; i--) {
      await data.stamps.create(
        name: 'S$i',
        date: last.subtract(Duration(days: 7 * (i - 1))),
        collectionId: album,
        design: const StampDesign(),
      );
    }
  }

  Future<GoRouter> open(
    WidgetTester t, {
    String? at,
    Size size = const Size(390, 884),
    double scale = 1,
    bool rightToLeft = false,
  }) async {
    final router = await pumpApp(
      t,
      initial: at ?? '/collections/$album',
      size: size,
      textScale: scale,
      rightToLeft: rightToLeft,
      overrides: [memoryDataProvider.overrideWithValue(data)],
    );
    await t.pumpAndSettle();
    return router;
  }

  Finder label(String text) => find.bySemanticsLabel(text);
  final book = find.byKey(const Key('book'));

  Future<void> tap(WidgetTester t, Finder f) async {
    await t.tap(f);
    await t.pumpAndSettle();
  }

  Future<void> next(WidgetTester t) => tap(t, label('Next page'));
  Future<void> previous(WidgetTester t) => tap(t, label('Previous page'));

  List<String> shown(WidgetTester t) => [
        for (final text in t.widgetList<Text>(find.descendant(of: book, matching: find.byType(Text))))
          if (RegExp(r'^S\d+$').hasMatch(text.data ?? '')) text.data!,
      ]..sort((a, b) => int.parse(a.substring(1)) - int.parse(b.substring(1)));

  /// Drags by [share] of the book's width, slowly, and lets go.
  Future<void> drag(WidgetTester t, double share) async {
    final area = t.getRect(book);
    final finger = await t.startGesture(area.center + Offset(-area.width * share / 2, 0));
    for (var i = 0; i < 20; i++) {
      await finger.moveBy(Offset(area.width * share / 20, 0));
      await t.pump(const Duration(milliseconds: 50));
    }
    // A pause, so that it is not a flick.
    await t.pump(const Duration(milliseconds: 300));
    await finger.up();
    await t.pumpAndSettle();
  }

  group('openings', () {
    for (final (stamps, openings) in [(1, 1), (2, 1), (3, 2), (6, 2), (7, 3), (200, 51)]) {
      testWidgets('$stamps stamps make $openings', (t) async {
        await fill(stamps);
        await open(t);
        expect(find.text('1 / $openings'), findsOneWidget);
        expect(shown(t), [for (var i = 1; i <= stamps && i <= 2; i++) 'S$i']);
        for (var i = 1; i < openings && i < 4; i++) {
          await next(t);
          expect(find.text('${i + 1} / $openings'), findsOneWidget);
          final first = 4 * i - 1;
          expect(shown(t), [for (var n = first; n <= stamps && n < first + 4; n++) 'S$n']);
        }
        expect(t.takeException(), isNull);
      });
    }

    testWidgets('none: the empty state, and no pages to turn', (t) async {
      await fill(0);
      await open(t);
      expect(find.text('Nothing collected yet.'), findsOneWidget);
      expect(book, findsNothing);
      expect(label('Next page'), findsNothing);
    });

    testWidgets('only the current one and its neighbours are built', (t) async {
      await fill(200);
      await open(t);
      for (var i = 0; i < 5; i++) {
        await next(t);
      }
      final built = find.descendant(of: book, matching: find.byType(StampView, skipOffstage: false), skipOffstage: false);
      expect(built, findsNWidgets(12));
      expect(shown(t), ['S19', 'S20', 'S21', 'S22']);
    });
  });

  testWidgets('the title page: name, description, stamps and years', (t) async {
    await fill(6, description: 'Ripples and reeds');
    await open(t);
    Finder page(String text) => find.descendant(of: book, matching: find.text(text));
    expect(page('Lake'), findsOneWidget);
    expect(page('Ripples and reeds'), findsOneWidget);
    expect(page('6 STAMPS · 2026'), findsOneWidget);
    expect(t.getCenter(page('Lake')).dx, lessThan(195));
    expect(t.getCenter(page('S1')).dx, greaterThan(195));
    expect(t.getCenter(page('S1')).dy, lessThan(t.getCenter(page('S2')).dy));
    expect(page('20 Dec 2026'), findsOneWidget);
  });

  testWidgets('a range of years', (t) async {
    await fill(3, newest: DateTime(2026, 1, 9));
    await open(t);
    expect(find.text('3 STAMPS · 2025–2026'), findsOneWidget);
  });

  group('turning', () {
    testWidgets('a swipe follows the finger and turns; a short one falls back', (t) async {
      await fill(7);
      await open(t);
      await drag(t, -.7);
      expect(find.text('2 / 3'), findsOneWidget);
      await drag(t, -.15);
      expect(find.text('2 / 3'), findsOneWidget);
      expect(shown(t), ['S3', 'S4', 'S5', 'S6']);
      await drag(t, .7);
      expect(find.text('1 / 3'), findsOneWidget);
    });

    testWidgets('half way, the leaf stands over the fold', (t) async {
      await fill(7);
      await open(t);
      final area = t.getRect(book);
      final finger = await t.startGesture(area.center + Offset(area.width * .3, 0));
      await finger.moveBy(const Offset(-30, 0));
      await finger.moveBy(Offset(-area.width * .2, 0));
      await t.pump();
      // The title page still lies on the left; the next stamps show on the right.
      expect(find.text('7 STAMPS · 2026'), findsOneWidget);
      expect(shown(t), ['S1', 'S2', 'S5', 'S6']);
      final leaf = t.renderObject<RenderBox>(find.text('S1')).getTransformTo(null);
      expect(leaf.entry(0, 0), inExclusiveRange(0, .98));
      await finger.up();
      await t.pumpAndSettle();
      expect(t.takeException(), isNull);
    });

    testWidgets('a quick flick is enough', (t) async {
      await fill(7);
      await open(t);
      await t.fling(book, const Offset(-90, 0), 1200);
      await t.pumpAndSettle();
      expect(find.text('2 / 3'), findsOneWidget);
    });

    testWidgets('it stops at both ends', (t) async {
      await fill(7);
      await open(t);
      await drag(t, .7);
      await previous(t);
      expect(find.text('1 / 3'), findsOneWidget);
      for (var i = 0; i < 4; i++) {
        await next(t);
      }
      expect(find.text('3 / 3'), findsOneWidget);
      await drag(t, -.7);
      expect(find.text('3 / 3'), findsOneWidget);
      expect(shown(t), ['S7']);
      await previous(t);
      expect(find.text('2 / 3'), findsOneWidget);
    });

    testWidgets('quick taps each count', (t) async {
      await fill(20);
      await open(t);
      for (var i = 0; i < 3; i++) {
        await t.tap(label('Next page'));
        await t.pump(const Duration(milliseconds: 60));
      }
      await t.pumpAndSettle();
      expect(find.text('4 / 6'), findsOneWidget);
    });

    testWidgets('with animations off the page changes at once', (t) async {
      t.platformDispatcher.accessibilityFeaturesTestValue = const FakeAccessibilityFeatures(disableAnimations: true);
      addTearDown(t.platformDispatcher.clearAccessibilityFeaturesTestValue);
      await fill(7);
      await open(t);
      await t.tap(label('Next page'));
      await t.pump();
      expect(find.text('2 / 3'), findsOneWidget);
      expect(shown(t), ['S3', 'S4', 'S5', 'S6']);
      await drag(t, -.5);
      expect(find.text('3 / 3'), findsOneWidget);
    });
  });

  group('changes', () {
    testWidgets('sorting shows the new order', (t) async {
      await fill(6);
      await open(t);
      await next(t);
      await tap(t, find.text('Newest'));
      await tap(t, find.text('Oldest'));
      expect(find.text('2 / 2'), findsOneWidget);
      expect(shown(t), ['S1', 'S2', 'S3', 'S4']);
      await previous(t);
      expect(shown(t), ['S5', 'S6']);
    });

    testWidgets('adding makes a page; deleting its only stamp goes back to one that exists', (t) async {
      await fill(6);
      await open(t);
      final added = await data.stamps.create(
        name: 'S99',
        date: DateTime(2020),
        collectionId: album,
        design: const StampDesign(),
      );
      await t.pumpAndSettle();
      await next(t);
      await next(t);
      expect(find.text('3 / 3'), findsOneWidget);
      expect(shown(t), ['S99']);
      await data.stamps.delete(added.id);
      await t.pumpAndSettle();
      expect(find.text('2 / 2'), findsOneWidget);
      expect(shown(t), ['S3', 'S4', 'S5', 'S6']);
    });

    testWidgets('a tap opens the stamp, and Back returns to the same opening', (t) async {
      await fill(7);
      final router = await open(t);
      await next(t);
      await tap(t, find.text('S4'));
      expect(router.state.uri.path, startsWith('/stamps/'));
      router.pop();
      await t.pumpAndSettle();
      expect(find.text('2 / 3'), findsOneWidget);
    });

    testWidgets('the options menu works in the book', (t) async {
      await fill(3);
      await open(t);
      await next(t);
      await tap(t, label('Options for S3'));
      await tap(t, find.text('Remove from collection'));
      expect(find.text('1 / 1'), findsOneWidget);
      await t.pump(const Duration(seconds: 3));
    });
  });

  testWidgets('Book comes first; Grid and List are as before', (t) async {
    await fill(3);
    await open(t);
    expect(book, findsOneWidget);
    await tap(t, label('Grid view'));
    expect(book, findsNothing);
    expect(find.text('S3'), findsOneWidget);
    await tap(t, label('List view'));
    expect(find.text('S3'), findsOneWidget);
    await tap(t, label('Book view'));
    expect(book, findsOneWidget);
  });

  testWidgets('Unsorted is a book too', (t) async {
    data = MemoryData.sample();
    await open(t, at: '/collections/unsorted');
    expect(find.descendant(of: book, matching: find.text('Unsorted')), findsOneWidget);
    expect(find.text('1 / 2'), findsOneWidget);
  });

  testWidgets('right to left: the title page is on the right and pages turn the other way', (t) async {
    await fill(7);
    await open(t, rightToLeft: true);
    final area = t.getRect(book);
    expect(t.getCenter(find.text('7 STAMPS · 2026')).dx, greaterThan(area.center.dx));
    expect(t.getCenter(find.text('S1')).dx, lessThan(area.center.dx));
    await drag(t, .7);
    expect(find.text('2 / 3'), findsOneWidget);
    for (final stamp in t.renderObjectList<RenderBox>(find.descendant(of: book, matching: find.byType(StampView)))) {
      expect(stamp.getTransformTo(null).entry(0, 0), greaterThan(0));
    }
    await drag(t, -.7);
    expect(find.text('1 / 3'), findsOneWidget);
  });

  for (final (size, scale) in [
    (const Size(390, 884), 1.0),
    (const Size(360, 640), 1.3),
    (const Size(320, 568), 1.0),
    (const Size(320, 640), 1.3),
  ]) {
    for (final rightToLeft in [false, true]) {
      testWidgets('fits $size ×$scale${rightToLeft ? ' right to left' : ''}; Add Stamp covers no button', (t) async {
        await fill(7, description: List.filled(24, 'dune').join(' '));
        final c = (await t.runAsync(() => data.collections.watch(album).first))!.collection;
        await data.collections.update(c.copyWith(name: 'WWWWWWW Wanderings and wonders'));
        await open(t, size: size, scale: scale, rightToLeft: rightToLeft);
        final add = t.getRect(find.ancestor(of: find.text('Add Stamp'), matching: find.byType(Container)).first);
        // At every point of the scroll, not only at its end.
        final finger = await t.startGesture(t.getCenter(find.byType(CustomScrollView)));
        for (var i = 0; i < 60; i++) {
          for (final button in [label('Previous page'), label('Next page')]) {
            if (button.evaluate().isNotEmpty) expect(t.getRect(button).overlaps(add), isFalse);
          }
          await finger.moveBy(const Offset(0, -8));
          await t.pump();
        }
        await finger.up();
        await t.pumpAndSettle();
        await next(t);
        expect(find.text('2 / 3'), findsOneWidget);
        // Large enough to recognise.
        for (final stamp in t.renderObjectList<RenderBox>(find.descendant(of: book, matching: find.byType(StampView)))) {
          expect(stamp.size.width * stamp.getTransformTo(null).entry(0, 0), greaterThan(70));
        }
        expect(t.takeException(), isNull);
      });
    }
  }

  group('closed books', () {
    testWidgets('each album has a spine at its start, and list view has none', (t) async {
      for (final rightToLeft in [false, true]) {
        data = MemoryData.sample();
        await open(t, at: '/collections', rightToLeft: rightToLeft);
        final cover = t.getRect(find.byKey(const Key('book-cover')).first);
        final spine = t.getRect(find.byKey(const Key('book-spine')).first);
        expect(spine.width, 15);
        expect(rightToLeft ? spine.right : spine.left, rightToLeft ? cover.right : cover.left);
        expect(find.text('14 stamps · 2d ago'), findsOneWidget);
        await tap(t, label('List view'));
        expect(find.byKey(const Key('book-cover')), findsNothing);
        await t.pumpWidget(const SizedBox());
      }
    });

    testWidgets('golden: the books', (t) async {
      data = MemoryData.sample();
      await open(t, at: '/collections');
      final context = t.element(find.byType(MaterialApp));
      await t.runAsync(() async {
        for (final image in t.widgetList<Image>(find.byType(Image))) {
          await precacheImage(image.image, context);
        }
      });
      await t.pumpAndSettle();
      await expectLater(find.byType(MaterialApp), matchesGoldenFile('goldens/books.png'));
    });
  });
}

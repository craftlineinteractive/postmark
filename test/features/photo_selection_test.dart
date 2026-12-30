import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:postmark/core/widgets/pm_buttons.dart';
import 'package:postmark/data/photo_library.dart';
import 'package:postmark/features/create/stamp_draft.dart';
import 'package:postmark/features/explore/template_query.dart';

import '../support/harness.dart';

class _Library extends SamplePhotoLibrary {
  _Library({this.access = LibraryAccess.full, this.total = 9});

  final LibraryAccess access;
  final int total;
  final pages = <int>[];
  int managed = 0;

  @override
  Future<LibraryAccess> requestAccess() async => access;

  @override
  Future<void> manageLimited() async => managed++;

  @override
  Future<List<LibraryPhoto>> photos({
    required String albumId,
    PhotoFilter filter = PhotoFilter.all,
    required int page,
  }) async {
    if (total == 9) return super.photos(albumId: albumId, filter: filter, page: page);
    pages.add(page);
    final from = page * photoPageSize;
    return [
      for (var i = from; i < total && i < from + photoPageSize; i++)
        LibraryPhoto(
          id: '$i',
          width: 10,
          height: 10,
          format: 'JPG',
          takenAt: DateTime(2026),
          thumbnail: const AssetImage('assets/samples/cafe_table.jpg'),
        ),
    ];
  }
}

void main() {
  Future<GoRouter> open(
    WidgetTester t, {
    PhotoLibrary? library,
    Size size = const Size(390, 884),
    double scale = 1,
  }) async {
    final router = await pumpApp(
      t,
      initial: '/home',
      size: size,
      textScale: scale,
      overrides: [photoLibraryProvider.overrideWithValue(library ?? _Library())],
    );
    router.push('/create/photo');
    await t.pumpAndSettle();
    return router;
  }

  Finder third() => find.bySemanticsLabel('Photo 3');
  bool canContinue(WidgetTester t) =>
      t.widget<PmPrimaryButton>(find.widgetWithText(PmPrimaryButton, 'Continue')).onPressed != null;
  String path(GoRouter r) => r.state.uri.path;

  testWidgets('Continue enables on selection and disables on a second tap', (t) async {
    await open(t);
    expect(canContinue(t), isFalse);
    await t.tap(third());
    await t.pumpAndSettle();
    expect(canContinue(t), isTrue);
    await t.tap(third());
    await t.pumpAndSettle();
    expect(canContinue(t), isFalse);
  });

  testWidgets('selected bar shows "3024 × 4032 · JPG"; its close button clears', (t) async {
    await open(t);
    await t.tap(third());
    await t.pumpAndSettle();
    expect(find.text('3024 × 4032 · JPG'), findsOneWidget);
    await t.tap(find.bySemanticsLabel('Remove selected photo'));
    await t.pumpAndSettle();
    expect(find.text('Selected photo'), findsNothing);
    expect(canContinue(t), isFalse);
  });

  testWidgets('denied access shows "No photos yet." and both buttons still work', (t) async {
    final router = await open(t, library: _Library(access: LibraryAccess.denied));
    expect(find.text('No photos yet.'), findsOneWidget);
    await t.tap(find.text('Choose from Gallery').first);
    await t.pumpAndSettle();
    expect(canContinue(t), isTrue);
    await t.tap(find.text('Take a Photo').first);
    await t.pumpAndSettle();
    expect(path(router), '/create/camera');
  });

  testWidgets('Take a Photo opens the camera; Continue opens stamp setup', (t) async {
    final router = await open(t);
    final container = ProviderScope.containerOf(t.element(find.text('Choose your photo.')));
    container.read(selectedTemplateProvider.notifier).select('golden-hour');
    await t.pumpAndSettle();
    expect(find.text('Golden Hour'), findsOneWidget);
    await t.tap(find.text('Take a Photo'));
    await t.pumpAndSettle();
    expect(path(router), '/create/camera');
    router.pop();
    await t.pumpAndSettle();
    await t.tap(third());
    await t.pumpAndSettle();
    await t.tap(find.text('Continue'));
    await t.pumpAndSettle();
    expect(path(router), '/create/format');
    final draft = container.read(stampDraftProvider)!;
    expect(draft.design.templateId, 'golden-hour');
    expect(draft.design.photoHash, 'assets/samples/pastel_street.jpg');
  });

  testWidgets('without a choice the first free template is used', (t) async {
    await open(t);
    expect(find.text('Sunday Memories'), findsOneWidget);
  });

  testWidgets('albums and filters change the grid', (t) async {
    await open(t);
    await t.tap(find.text('Albums'));
    await t.pumpAndSettle();
    expect(find.text('Choose more photos'), findsNothing);
    expect(find.text('5 photos'), findsOneWidget);
    await t.tap(find.text('Camera'));
    await t.pumpAndSettle();
    expect(find.text('Camera'), findsNWidgets(2));
    expect(find.bySemanticsLabel(RegExp(r'^Photo \d+$')), findsNWidgets(5));
    await t.tap(find.text('Screenshots'));
    await t.pumpAndSettle();
    expect(find.text('No photos yet.'), findsOneWidget);
  });

  testWidgets('limited access offers "Choose more photos"', (t) async {
    final library = _Library(access: LibraryAccess.limited);
    await open(t, library: library);
    await t.tap(find.text('Albums'));
    await t.pumpAndSettle();
    await t.tap(find.text('Choose more photos'));
    await t.pumpAndSettle();
    expect(library.managed, 1);
  });

  testWidgets('scrolling loads each page once', (t) async {
    final library = _Library(total: 130);
    await open(t, library: library);
    for (var i = 0; i < 14; i++) {
      await t.drag(find.byType(CustomScrollView), const Offset(0, -600));
      await t.pumpAndSettle();
    }
    expect(library.pages, [0, 1, 2]);
    expect(find.bySemanticsLabel('Photo 130'), findsOneWidget);
  });

  testWidgets('Cancel returns to the tab it was opened from; Change opens Explore', (t) async {
    final router = await open(t);
    await t.tap(find.text('Cancel'));
    await t.pumpAndSettle();
    expect(path(router), '/home');
    router.push('/create/photo');
    await t.pumpAndSettle();
    await t.tap(find.text('Change'));
    await t.pumpAndSettle();
    expect(path(router), '/explore');
  });

  for (final (size, scale) in [(const Size(390, 884), 1.0), (const Size(360, 640), 1.3)]) {
    testWidgets('fits at $size with text ×$scale', (t) async {
      await open(t, size: size, scale: scale);
      expect(t.takeException(), isNull);
      await open(t, size: size, scale: scale, library: _Library(access: LibraryAccess.denied));
      expect(t.takeException(), isNull);
      await t.drag(find.byType(CustomScrollView), const Offset(0, -500));
      await t.pumpAndSettle();
      expect(t.takeException(), isNull);
    });
  }
}

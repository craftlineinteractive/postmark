import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:postmark/core/widgets/pm_buttons.dart';
import 'package:postmark/data/media_store.dart';
import 'package:postmark/data/photo_library.dart';
import 'package:postmark/features/create/stamp_draft.dart';
import 'package:postmark/features/explore/template_query.dart';

import '../support/harness.dart';
import '../support/sample_library.dart';

class _Library extends SamplePhotoLibrary {
  _Library({this.access = LibraryAccess.full, this.total = 9});

  final LibraryAccess access;
  final int total;
  final pages = <int>[];
  int managed = 0, requests = 0;

  /// Photos taken while the app was in the background.
  final added = <LibraryPhoto>[];

  @override
  Future<LibraryAccess> requestAccess() async {
    requests++;
    return access;
  }

  @override
  Future<LibraryAccess> currentAccess() async => access;

  @override
  Future<void> manageLimited() async => managed++;

  @override
  Future<List<LibraryPhoto>> photos({
    required String albumId,
    PhotoFilter filter = PhotoFilter.all,
    required int page,
  }) async {
    if (total == 9) return [...added, ...await super.photos(albumId: albumId, filter: filter, page: page)];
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
    Future<String> Function(LibraryPhoto)? import,
  }) async {
    final router = await pumpApp(
      t,
      initial: '/home',
      size: size,
      textScale: scale,
      overrides: [
        testLibraryProvider.overrideWithValue(library ?? _Library()),
        if (import != null) testImportProvider.overrideWithValue(import),
      ],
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
    final draft = container.read(stampDraftProvider);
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
    // Asking again would open Android's question a second time.
    expect(library.requests, 1);
  });

  testWidgets('a photo that cannot be opened keeps you here with a message', (t) async {
    for (final (error, message) in [
      (const PhotoImportException('broken'), "This photo can't be opened. Try another one."),
      (const FileSystemException('full'), 'There is no room for this photo. Free some space and try again.'),
    ]) {
      final router = await open(t, import: (_) => Future.error(error));
      await t.tap(third());
      await t.pumpAndSettle();
      await t.tap(find.text('Continue'));
      await t.pump(const Duration(milliseconds: 300));
      expect(find.text(message), findsOneWidget);
      expect(path(router), '/create/photo');
      await t.pumpAndSettle();
      expect(canContinue(t), isTrue);
    }
  });

  testWidgets('a second tap on Continue while the photo is copied does nothing', (t) async {
    final copied = Completer<String>();
    var imports = 0;
    final router = await open(t, import: (_) {
      imports++;
      return copied.future;
    });
    await t.tap(third());
    await t.pumpAndSettle();
    await t.tap(find.text('Continue'));
    await t.pump(const Duration(milliseconds: 100));
    await t.tap(find.byType(PmPrimaryButton).last);
    await t.pump(const Duration(milliseconds: 100));
    copied.complete('assets/samples/pastel_street.jpg');
    await t.pumpAndSettle();
    expect((imports, path(router)), (1, '/create/format'));
    router.pop();
    await t.pumpAndSettle();
    expect(path(router), '/create/photo');
  });

  testWidgets('a photo taken meanwhile appears when the app comes back', (t) async {
    final library = _Library();
    await open(t, library: library);
    await t.tap(third());
    await t.pumpAndSettle();
    library.added.add(LibraryPhoto(
      id: 'assets/samples/splash_front.jpg',
      width: 10,
      height: 10,
      format: 'JPG',
      takenAt: DateTime(2026, 12, 30),
      thumbnail: const AssetImage('assets/samples/splash_front.jpg'),
    ));
    for (final state in [
      AppLifecycleState.inactive,
      AppLifecycleState.hidden,
      AppLifecycleState.paused,
      AppLifecycleState.hidden,
      AppLifecycleState.inactive,
      AppLifecycleState.resumed,
    ]) {
      t.binding.handleAppLifecycleStateChanged(state);
    }
    await t.pumpAndSettle();
    await t.drag(find.byType(CustomScrollView), const Offset(0, -600));
    await t.pumpAndSettle();
    expect(find.bySemanticsLabel('Photo 10'), findsOneWidget);
    // The choice stays, and nothing is asked again.
    expect(find.text('3024 × 4032 · JPG'), findsOneWidget);
    expect(library.requests, 1);
  });

  testWidgets('a photo without a picture shows a plain tile', (t) async {
    final library = _Library();
    library.added.add(LibraryPhoto(
      id: 'broken',
      width: 10,
      height: 10,
      format: 'JPG',
      takenAt: DateTime(2026, 12, 30),
      thumbnail: MemoryImage(Uint8List.fromList([1, 2, 3])),
    ));
    await open(t, library: library);
    await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 100)));
    await t.pumpAndSettle();
    expect(find.byIcon(Symbols.broken_image), findsOneWidget);
    expect(find.bySemanticsLabel('Photo 1'), findsOneWidget);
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

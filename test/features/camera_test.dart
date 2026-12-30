import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:postmark/data/photo_library.dart';
import 'package:postmark/features/camera/camera_gateway.dart';
import 'package:postmark/features/create/stamp_draft.dart';

import '../support/harness.dart';
import '../support/sample_camera.dart';
import '../support/sample_library.dart';

class _Camera extends SampleCamera {
  _Camera({this.allowed = true, this.fails = false});

  bool allowed, fails;
  int taken = 0, opened = 0, closed = 0;
  final asked = <bool>[];
  final flashes = <CameraFlash>[];
  final zooms = <double>[];

  @override
  Future<bool> open({bool ask = true}) async {
    opened++;
    asked.add(ask);
    return allowed;
  }

  @override
  Future<void> close() async => closed++;

  @override
  Future<void> setFlash(CameraFlash flash) async => flashes.add(flash);

  @override
  Future<void> setZoom(double zoom) async {
    zooms.add(zoom);
    await super.setZoom(zoom);
  }

  @override
  Future<String> takePicture() async {
    if (fails) throw StateError('no picture');
    taken++;
    return super.takePicture();
  }
}

class _NoPhotos extends SamplePhotoLibrary {
  @override
  Future<LibraryAccess> currentAccess() async => LibraryAccess.denied;
}

void main() {
  Future<(GoRouter, _Camera)> open(
    WidgetTester t, {
    _Camera? camera,
    Size size = const Size(390, 884),
    double scale = 1,
    Future<String> Function(String, double?)? import,
  }) async {
    final fake = camera ?? _Camera();
    final router = await pumpApp(
      t,
      initial: '/home',
      size: size,
      textScale: scale,
      overrides: [
        testCameraProvider.overrideWithValue(fake),
        if (import != null) testCaptureProvider.overrideWithValue(import),
      ],
    );
    router.push('/create/photo');
    await t.pumpAndSettle();
    router.push('/create/camera');
    await t.pumpAndSettle();
    return (router, fake);
  }

  Finder button(String label) => find.bySemanticsLabel(label);
  String path(GoRouter r) => r.state.uri.path;
  Future<void> press(WidgetTester t, String label) async {
    await t.tap(button(label));
    await t.pumpAndSettle();
  }

  testWidgets('flash cycles Auto → On → Off; settings sheet and top bar stay in step', (t) async {
    final (_, camera) = await open(t);
    await press(t, 'Flash: Auto');
    await press(t, 'Flash: On');
    expect(button('Flash: Off'), findsOneWidget);
    await press(t, 'Flash: Off');
    expect(camera.flashes, [CameraFlash.on, CameraFlash.off, CameraFlash.auto]);

    await press(t, 'More camera options');
    await t.tap(find.text('On').first);
    await t.tap(find.text('3s'));
    await t.pumpAndSettle();
    await press(t, 'Close');
    expect(button('Flash: On'), findsOneWidget);
    expect(button('Timer: 3s'), findsOneWidget);
  });

  testWidgets('3 s timer counts 3-2-1 then captures once, even if the shutter is tapped again', (t) async {
    final (router, camera) = await open(t);
    await press(t, 'Timer: Off');
    await t.tap(button('Capture photo'));
    await t.pump();
    for (final n in ['3', '2', '1']) {
      expect(find.text(n), findsOneWidget);
      await t.tap(button('Capture photo'));
      expect(camera.taken, 0);
      await t.pump(const Duration(seconds: 1));
    }
    await t.pumpAndSettle();
    expect(camera.taken, 1);
    expect(path(router), '/create/review');
  });

  testWidgets('leaving during the countdown cancels the capture', (t) async {
    final (router, camera) = await open(t);
    await press(t, 'Timer: Off');
    await t.tap(button('Capture photo'));
    await t.pump(const Duration(seconds: 1));
    await press(t, 'Close camera');
    await t.pump(const Duration(seconds: 5));
    expect(camera.taken, 0);
    expect(camera.closed, 1);
    expect(path(router), '/create/photo');
  });

  testWidgets('no permission shows "Camera access needed" with Try Again and Use Gallery', (t) async {
    final camera = _Camera(allowed: false);
    final (router, _) = await open(t, camera: camera);
    expect(find.text('Camera access needed'), findsOneWidget);
    camera.allowed = true;
    await t.tap(find.text('Try Again'));
    await t.pumpAndSettle();
    expect(find.text('Camera access needed'), findsNothing);
    expect(camera.opened, 2);

    router.pop();
    camera.allowed = false;
    await t.pumpAndSettle();
    router.push('/create/camera');
    await t.pumpAndSettle();
    await t.tap(find.text('Use Gallery'));
    await t.pumpAndSettle();
    expect(path(router), '/create/photo');
  });

  testWidgets('a failed capture says so and the shutter works again', (t) async {
    final camera = _Camera(fails: true);
    final (router, _) = await open(t, camera: camera);
    await t.tap(button('Capture photo'));
    await t.pump(const Duration(milliseconds: 400));
    expect(find.text('The photo could not be taken. Try again.'), findsOneWidget);
    camera.fails = false;
    await t.tap(button('Capture photo'));
    await t.pumpAndSettle(const Duration(seconds: 1));
    expect(path(router), '/create/review');
  });

  testWidgets('leaving the app releases the camera; coming back reopens it as it was', (t) async {
    final (_, camera) = await open(t);
    await press(t, 'Flash: Auto');
    await t.tap(find.text('2×'));
    await t.pumpAndSettle();
    leaveApp(t);
    await t.pump();
    expect((camera.opened, camera.closed), (1, 1));
    returnToApp(t);
    await t.pumpAndSettle();
    expect((camera.opened, camera.closed), (2, 1));
    expect((camera.flashes.last, camera.zooms.last), (CameraFlash.on, 2.0));
    expect((camera.flashes.length, camera.zooms.length), (2, 2));
  });

  testWidgets('leaving the app stops the countdown', (t) async {
    final (_, camera) = await open(t);
    await press(t, 'Timer: Off');
    await t.tap(button('Capture photo'));
    await t.pump(const Duration(seconds: 1));
    leaveApp(t);
    await t.pump(const Duration(seconds: 5));
    returnToApp(t);
    await t.pumpAndSettle();
    expect(camera.taken, 0);
    expect(find.text('2'), findsNothing);
    await press(t, 'Timer: 3s');
    await press(t, 'Timer: 10s');
    await t.tap(button('Capture photo'));
    await t.pumpAndSettle();
    expect(camera.taken, 1);
  });

  testWidgets('without permission, coming back does not ask again but notices a yes', (t) async {
    final camera = _Camera(allowed: false);
    await open(t, camera: camera);
    leaveApp(t);
    returnToApp(t);
    await t.pumpAndSettle();
    expect(camera.asked, [true, false]);
    expect(find.text('Camera access needed'), findsOneWidget);
    camera.allowed = true;
    leaveApp(t);
    returnToApp(t);
    await t.pumpAndSettle();
    expect(find.text('Camera access needed'), findsNothing);
  });

  testWidgets('the camera is released on the next screen and reopened by Retake', (t) async {
    final (_, camera) = await open(t);
    await t.tap(button('Capture photo'));
    await t.pumpAndSettle();
    await t.pump(const Duration(seconds: 1));
    expect((camera.opened, camera.closed), (1, 1));
    await t.tap(find.text('Retake'));
    await t.pumpAndSettle();
    expect((camera.opened, camera.closed), (2, 1));
  });

  testWidgets('a lens without a flash has no flash button or setting', (t) async {
    final (_, camera) = await open(t);
    camera.lens.value = const CameraLens(hasFlash: false);
    await t.pumpAndSettle();
    expect(button('Flash: Auto'), findsNothing);
    await press(t, 'More camera options');
    expect(find.text('Flash'), findsNothing);
    expect(find.text('Grid'), findsOneWidget);
  });

  testWidgets('zoom stops at what the lens can do', (t) async {
    final (_, camera) = await open(t);
    camera.lens.value = const CameraLens(maxZoom: 1.5);
    await t.tap(find.text('2×'));
    await t.pumpAndSettle();
    expect(camera.zooms, [1.5]);
  });

  testWidgets('the chosen ratio is passed on to the saved photo', (t) async {
    final ratios = <double?>[];
    final (router, _) = await open(t, import: (path, aspect) async {
      ratios.add(aspect);
      return path;
    });
    for (final ratio in ['Original', '1:1', '4:3', '16:9']) {
      await press(t, 'More camera options');
      await t.tap(find.text(ratio));
      await t.pumpAndSettle();
      await press(t, 'Close');
      await t.tap(button('Capture photo'));
      await t.pumpAndSettle();
      router.pop();
      await t.pumpAndSettle();
    }
    expect(ratios, [null, 1, 3 / 4, 9 / 16]);
  });

  testWidgets('a full phone says there is no room', (t) async {
    final (router, _) = await open(t, import: (_, _) => Future.error(const FileSystemException('full')));
    await t.tap(button('Capture photo'));
    await t.pump(const Duration(milliseconds: 400));
    expect(find.text('There is no room for this photo. Free some space and try again.'), findsOneWidget);
    expect(path(router), '/create/camera');
    await t.pumpAndSettle();
  });

  testWidgets('the gallery button shows the newest photo', (t) async {
    await open(t);
    expect(find.image(const AssetImage('assets/samples/mountain_lake.jpg')), findsOneWidget);
    expect(find.byIcon(Symbols.photo_library), findsNothing);
  });

  testWidgets('without access to the photos the gallery button shows an icon', (t) async {
    await pumpApp(t, initial: '/create/camera', overrides: [testLibraryProvider.overrideWithValue(_NoPhotos())]);
    await t.pumpAndSettle();
    expect(find.byIcon(Symbols.photo_library), findsOneWidget);
  });

  testWidgets('Portrait starts at 1.4× and Photo returns to 1×', (t) async {
    final (_, camera) = await open(t);
    await t.tap(find.text('PORTRAIT'));
    await t.pumpAndSettle();
    await t.tap(find.text('PHOTO'));
    await t.pumpAndSettle();
    await t.tap(find.text('2×'));
    await t.pumpAndSettle();
    expect(camera.zooms, [1.4, 1, 2]);
  });

  testWidgets('status bar icons are white on the camera and dark on the next screen', (t) async {
    await open(t);
    expect(SystemChrome.latestStyle?.statusBarIconBrightness, Brightness.light);
    await t.tap(button('Capture photo'));
    await t.pumpAndSettle();
    expect(SystemChrome.latestStyle?.statusBarIconBrightness, Brightness.dark);
  });

  testWidgets('taking another photo keeps the shape but drops the old photo\'s edits', (t) async {
    final (router, _) = await open(t);
    await t.tap(button('Capture photo'));
    await t.pumpAndSettle();
    final container = ProviderScope.containerOf(t.element(find.text('Retake')));
    await t.tap(find.text('Square'));
    await t.pumpAndSettle();
    final draft = container.read(stampDraftProvider.notifier);
    draft.update(container.read(stampDraftProvider).design.copyWith(quarterTurns: 1));
    await t.tap(find.text('Retake'));
    await t.pumpAndSettle();
    expect(path(router), '/create/camera');
    await t.tap(button('Capture photo'));
    await t.pumpAndSettle();
    final design = container.read(stampDraftProvider).design;
    expect(design.shape.name, 'square');
    expect(design.quarterTurns, 0);
  });

  for (final (size, scale) in [(const Size(390, 884), 1.0), (const Size(360, 640), 1.3)]) {
    testWidgets('fits at $size with text ×$scale', (t) async {
      await open(t, size: size, scale: scale);
      expect(t.takeException(), isNull);
      await press(t, 'More camera options');
      expect(t.takeException(), isNull);
      for (final ratio in ['1:1', '4:3', '16:9']) {
        await t.tap(find.text(ratio));
        await t.pumpAndSettle();
        expect(t.takeException(), isNull);
      }
    });
  }
}

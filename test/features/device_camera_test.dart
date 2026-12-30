import 'dart:async';

import 'package:camera_platform_interface/camera_platform_interface.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:postmark/features/camera/camera_gateway.dart';
import 'package:postmark/features/camera/device_camera.dart';

/// Stands in for the camera package's Android side.
class _Phone extends CameraPlatform {
  final log = <String>[];
  final open = <int>{};
  int _next = 0;

  /// Holds the next camera back while it opens.
  Completer<void>? slow;
  bool rearOnly = false;

  @override
  Future<List<CameraDescription>> availableCameras() async => [
        const CameraDescription(name: 'rear', lensDirection: CameraLensDirection.back, sensorOrientation: 90),
        if (!rearOnly)
          const CameraDescription(name: 'front', lensDirection: CameraLensDirection.front, sensorOrientation: 270),
      ];

  @override
  Future<int> createCameraWithSettings(CameraDescription camera, MediaSettings settings) async {
    log.add('${camera.name}${settings.enableAudio ? ' with sound' : ''}');
    open.add(++_next);
    return _next;
  }

  @override
  Stream<CameraInitializedEvent> onCameraInitialized(int id) =>
      Stream.value(CameraInitializedEvent(id, 1280, 960, ExposureMode.auto, true, FocusMode.auto, true));
  @override
  Stream<CameraErrorEvent> onCameraError(int id) => StreamController<CameraErrorEvent>().stream;
  @override
  Stream<DeviceOrientationChangedEvent> onDeviceOrientationChanged() => const Stream.empty();
  @override
  Future<void> initializeCamera(int id, {ImageFormatGroup imageFormatGroup = ImageFormatGroup.unknown}) async =>
      await slow?.future;
  @override
  Future<void> setFlashMode(int id, FlashMode mode) async => log.add(mode.name);

  @override
  Future<void> dispose(int id) async => open.remove(id);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final messenger = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  late _Phone phone;
  late DeviceCamera camera;
  late bool granted, says, asksAgain;
  late int questions, settingsOpened;

  setUp(() {
    CameraPlatform.instance = phone = _Phone();
    camera = DeviceCamera();
    (granted, says, asksAgain, questions, settingsOpened) = (true, false, false, 0, 0);
    messenger.setMockMethodCallHandler(const MethodChannel('postmark/camera'), (call) async {
      switch (call.method) {
        case 'granted':
          return granted;
        case 'asksAgain':
          return asksAgain;
        case 'request':
          questions++;
          return granted = says;
        case 'lens':
          return {'flash': call.arguments == false, 'zoom': call.arguments == true ? 4.0 : 8.0};
      }
      return null;
    });
    messenger.setMockMethodCallHandler(const MethodChannel('com.fluttercandies/photo_manager'), (call) async {
      if (call.method == 'openSetting') settingsOpened++;
      return null;
    });
  });

  test('knows the zoom and flash of each lens, and never asks for sound', () async {
    expect(await camera.open(), isTrue);
    expect((camera.lens.value.hasFlash, camera.lens.value.maxZoom), (true, 8));
    await camera.switchCamera();
    expect((camera.lens.value.hasFlash, camera.lens.value.maxZoom), (false, 4));
    expect(phone.log, ['rear', 'auto', 'front']);
    expect(phone.open.length, 1);
  });

  test('reopens on the lens that was in use, with its flash', () async {
    await camera.open();
    await camera.setFlash(CameraFlash.off);
    await camera.switchCamera();
    await camera.close();
    expect(phone.open, isEmpty);
    phone.log.clear();
    await camera.open(ask: false);
    expect(phone.log, ['front']);
    await camera.switchCamera();
    expect(phone.log, ['front', 'rear', 'off']);
  });

  test('closing while the camera is still opening leaves it closed', () async {
    phone.slow = Completer();
    final opening = camera.open();
    await Future<void>.delayed(Duration.zero);
    final closing = camera.close();
    phone.slow!.complete();
    await opening;
    await closing;
    expect(phone.log, isNotEmpty);
    expect(phone.open, isEmpty);
  });

  test('a phone with one lens stays on it', () async {
    phone.rearOnly = true;
    await camera.open();
    await camera.switchCamera();
    expect(phone.log, ['rear', 'auto']);
  });

  test('without permission: asks only when told to, and opens the settings when Android no longer asks', () async {
    granted = false;
    expect(await camera.open(ask: false), isFalse);
    expect(questions, 0);
    asksAgain = false;
    expect(await camera.open(), isFalse);
    expect((questions, settingsOpened), (1, 0));
    asksAgain = true;
    expect(await camera.open(), isFalse);
    expect((questions, settingsOpened), (2, 0));
    asksAgain = false;
    expect(await camera.open(), isFalse);
    expect(settingsOpened, 1);
    says = true;
    expect(await camera.open(), isTrue);
  });

  test('a tap is placed on the whole picture, of which the sides are hidden', () {
    // A 3:4 picture filling a 1:2 view shows only its middle two thirds.
    const view = Size(300, 600), picture = Size(300, 400);
    Offset at(double x, double y) => pointOnPicture(Offset(x, y), view: view, picture: picture);
    expect(at(.5, .5), const Offset(.5, .5));
    expect(at(0, 0).dx, closeTo(1 / 6, .001));
    expect(at(1, 1).dx, closeTo(5 / 6, .001));
    expect((at(0, 0).dy, at(1, 1).dy), (0, 1));
  });

  test('a square view hides the top and bottom', () {
    const view = Size(300, 300), picture = Size(300, 400);
    expect(pointOnPicture(Offset.zero, view: view, picture: picture).dy, closeTo(.125, .001));
  });
}

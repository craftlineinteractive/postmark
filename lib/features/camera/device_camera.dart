import 'dart:async';
import 'dart:math';

import 'package:camera/camera.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:photo_manager/photo_manager.dart' show PhotoManager;

import 'camera_gateway.dart';

/// Where a [point] on a [view] lies on a [picture] that covers it. Points run
/// from 0,0 at the top left to 1,1.
Offset pointOnPicture(Offset point, {required Size view, required Size picture}) {
  final scale = max(view.width / picture.width, view.height / picture.height);
  double along(double p, double seen, double full) => .5 + (p - .5) * seen / (full * scale);
  return Offset(
    along(point.dx, view.width, picture.width),
    along(point.dy, view.height, picture.height),
  );
}

/// The phone's camera.
class DeviceCamera implements CameraGateway {
  /// What the camera package cannot tell. See MainActivity.kt.
  static const _phone = MethodChannel('postmark/camera');

  @override
  final ValueNotifier<CameraLens> lens = ValueNotifier(const CameraLens());

  final _controller = ValueNotifier<CameraController?>(null);
  CameraFlash _flash = CameraFlash.auto;

  /// The lens in use, or used last.
  CameraDescription? _chosen;
  Size? _view;

  /// True once the person has said no, or closed the question.
  bool _refused = false;

  /// Opening, closing and switching wait for each other: a camera closed
  /// while it is still opening would stay on.
  Future<void> _last = Future.value();

  Future<T> _inTurn<T>(Future<T> Function() work) {
    final result = _last.then((_) => work());
    _last = result.then((_) {}, onError: (_) {});
    return result;
  }

  @override
  Future<bool> open({bool ask = true}) => _inTurn(() async {
        if (!await _granted() && (!ask || !await _request())) return false;
        _refused = false;
        await _start(_chosen ?? await _find(CameraLensDirection.back));
        return true;
      });

  Future<bool> _granted() async => await _phone.invokeMethod<bool>('granted') ?? false;

  /// Android stops showing its question after two refusals. "Try Again" then
  /// opens the app's page in the phone's settings.
  Future<bool> _request() async {
    final asksAgain = await _phone.invokeMethod<bool>('asksAgain') ?? false;
    final granted = await _phone.invokeMethod<bool>('request') ?? false;
    if (granted) return true;
    if (_refused && !asksAgain && !(await _phone.invokeMethod<bool>('asksAgain') ?? false)) {
      await PhotoManager.openSetting();
    }
    _refused = true;
    return false;
  }

  Future<CameraDescription> _find(CameraLensDirection side) async {
    final cameras = await availableCameras();
    return cameras.firstWhere((c) => c.lensDirection == side, orElse: () => cameras.first);
  }

  Future<void> _start(CameraDescription camera) async {
    await _stop();
    // The largest size, without sound: asking for the microphone would scare.
    final controller = CameraController(camera, ResolutionPreset.max, enableAudio: false);
    final CameraLens found;
    try {
      await controller.initialize();
      final front = camera.lensDirection == CameraLensDirection.front;
      final can = await _phone.invokeMapMethod<String, Object>('lens', front);
      found = CameraLens(hasFlash: can?['flash'] == true, maxZoom: (can?['zoom'] as num? ?? 1).toDouble());
      if (found.hasFlash) await controller.setFlashMode(_mode);
    } catch (_) {
      await controller.dispose();
      rethrow;
    }
    _chosen = camera;
    _controller.value = controller;
    lens.value = found;
  }

  Future<void> _stop() async {
    final old = _controller.value;
    _controller.value = null;
    await old?.dispose();
  }

  FlashMode get _mode => switch (_flash) {
        CameraFlash.auto => FlashMode.auto,
        CameraFlash.on => FlashMode.always,
        CameraFlash.off => FlashMode.off,
      };

  @override
  Future<void> close() => _inTurn(_stop);

  @override
  Future<void> setFlash(CameraFlash flash) async {
    _flash = flash;
    if (lens.value.hasFlash) await _try((camera) => camera.setFlashMode(_mode));
  }

  @override
  Future<void> setZoom(double zoom) => _try((camera) => camera.setZoomLevel(zoom));

  @override
  Future<void> switchCamera() => _inTurn(() async {
        final now = _controller.value?.description;
        if (now == null) return;
        final other = now.lensDirection == CameraLensDirection.back ? CameraLensDirection.front : CameraLensDirection.back;
        final next = await _find(other);
        if (next.name == now.name) return;
        try {
          await _start(next);
        } catch (_) {
          await _start(now);
        }
      });

  @override
  Future<void> focusAt(Offset point) async {
    final view = _view;
    await _try((camera) async {
      final size = camera.value.previewSize;
      if (view == null || size == null) return;
      final on = pointOnPicture(point, view: view, picture: size.flipped);
      await camera.setFocusPoint(on);
      await camera.setExposurePoint(on);
    });
  }

  /// Not every lens can focus or zoom. The picture is still worth taking.
  Future<void> _try(Future<void> Function(CameraController) work) async {
    final camera = _controller.value;
    if (camera == null) return;
    try {
      await work(camera);
    } on CameraException catch (e) {
      debugPrint('camera: ${e.code}');
    }
  }

  @override
  Future<String> takePicture() async {
    final camera = _controller.value;
    if (camera == null) throw CameraException('closed', 'The camera is not open.');
    return (await camera.takePicture()).path;
  }

  @override
  Widget preview() => ValueListenableBuilder(
        valueListenable: _controller,
        builder: (_, camera, _) => LayoutBuilder(builder: (_, box) {
          _view = box.biggest;
          final size = camera?.value.previewSize;
          if (camera == null || size == null) return const SizedBox.expand();
          return ClipRect(
            child: FittedBox(
              fit: BoxFit.cover,
              child: SizedBox(width: size.height, height: size.width, child: CameraPreview(camera)),
            ),
          );
        }),
      );
}

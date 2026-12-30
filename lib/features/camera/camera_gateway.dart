import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

enum CameraFlash { auto, on, off }

/// The device's camera.
abstract interface class CameraGateway {
  /// Returns false if the person has not allowed the camera.
  Future<bool> open();
  Future<void> close();
  Future<void> setFlash(CameraFlash flash);
  Future<void> setZoom(double zoom);
  Future<void> switchCamera();

  /// [point] runs from 0,0 at the top left to 1,1.
  Future<void> focusAt(Offset point);

  /// Returns where the photo is.
  Future<String> takePicture();

  /// The live picture. It fills its parent.
  Widget preview();
}

final cameraGatewayProvider = Provider<CameraGateway>((_) => SampleCamera());

/// Shows the mockup's two photos instead of a camera.
class SampleCamera implements CameraGateway {
  final _view = ValueNotifier((zoom: 1.0, front: false));

  String get _photo => 'assets/samples/${_view.value.front ? 'friends_pier' : 'amalfi_steps'}.jpg';

  @override
  Future<bool> open() async {
    _view.value = (zoom: 1, front: false);
    return true;
  }

  @override
  Future<void> close() async {}

  @override
  Future<void> setFlash(CameraFlash flash) async {}

  @override
  Future<void> setZoom(double zoom) async => _view.value = (zoom: zoom, front: _view.value.front);

  @override
  Future<void> switchCamera() async => _view.value = (zoom: _view.value.zoom, front: !_view.value.front);

  @override
  Future<void> focusAt(Offset point) async {}

  @override
  Future<String> takePicture() async => _photo;

  @override
  Widget preview() => ValueListenableBuilder(
        valueListenable: _view,
        builder: (_, view, _) => AnimatedScale(
          scale: view.zoom,
          duration: const Duration(milliseconds: 200),
          child: Transform.flip(
            flipX: view.front,
            child: SizedBox.expand(child: Image.asset(_photo, fit: BoxFit.cover, gaplessPlayback: true)),
          ),
        ),
      );
}

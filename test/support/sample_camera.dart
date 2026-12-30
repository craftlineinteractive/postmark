import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:postmark/features/camera/camera_gateway.dart';

/// The camera in a test. A test can put its own here.
final testCameraProvider = Provider<CameraGateway>((_) => SampleCamera());

/// Sample captures are used as they are, whatever the ratio.
final testCaptureProvider = Provider<Future<String> Function(String, double?)>((_) => (path, _) async => path);

/// Shows the mockup's two photos instead of a camera.
class SampleCamera implements CameraGateway {
  @override
  final ValueNotifier<CameraLens> lens = ValueNotifier(const CameraLens());
  final _view = ValueNotifier((zoom: 1.0, front: false));

  String get _photo => 'assets/samples/${_view.value.front ? 'friends_pier' : 'amalfi_steps'}.jpg';

  @override
  Future<bool> open({bool ask = true}) async {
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

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'device_camera.dart';

enum CameraFlash { auto, on, off }

/// What the lens in use can do.
@immutable
class CameraLens {
  const CameraLens({this.hasFlash = true, this.maxZoom = double.infinity});

  final bool hasFlash;
  final double maxZoom;
}

/// The device's camera.
abstract interface class CameraGateway {
  /// Changes when the camera opens and when the lens is switched.
  ValueListenable<CameraLens> get lens;

  /// Returns false if the person has not allowed the camera. With [ask] false
  /// they are not asked.
  Future<bool> open({bool ask = true});

  /// Lets other apps use the camera.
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

final cameraGatewayProvider = Provider<CameraGateway>((_) => DeviceCamera());

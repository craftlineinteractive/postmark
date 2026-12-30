import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/config.dart';

/// Opens Instagram with a picture in it. Both ways throw a
/// [PlatformException] if Instagram does not take it.
abstract interface class InstagramShare {
  Future<bool> isInstalled();
  Future<void> shareStory(File image);
  Future<void> sharePost(File image);
}

class DeviceInstagramShare implements InstagramShare {
  const DeviceInstagramShare(this._appId);

  final String _appId;

  static const _channel = MethodChannel('postmark/instagram');

  @override
  Future<bool> isInstalled() async => await _channel.invokeMethod<bool>('installed') ?? false;

  @override
  Future<void> shareStory(File image) => _channel.invokeMethod('story', {'path': image.path, 'appId': _appId});

  @override
  Future<void> sharePost(File image) => _channel.invokeMethod('post', {'path': image.path});
}

/// Instagram takes stories only from apps registered with Meta.
final metaAppIdProvider = Provider<String>((_) => metaAppId);

final instagramShareProvider =
    Provider<InstagramShare>((ref) => DeviceInstagramShare(ref.watch(metaAppIdProvider)));

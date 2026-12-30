import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

const _channel = MethodChannel('postmark/storage');

/// Bytes the app may still use on this phone, or null if it cannot tell.
Future<int?> freeSpace() async {
  try {
    return await _channel.invokeMethod<int>('free');
  } on PlatformException {
    return null;
  } on MissingPluginException {
    return null;
  }
}

final freeSpaceProvider = Provider<Future<int?> Function()>((_) => freeSpace);

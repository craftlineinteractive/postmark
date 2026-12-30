import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gal/gal.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import 'settings_store.dart';

enum GalleryProblem { refused, full, failed }

/// The phone's gallery did not take the picture.
class GalleryException implements Exception {
  const GalleryException(this.problem, [this.cause]);

  final GalleryProblem problem;
  final Object? cause;

  @override
  String toString() => 'GalleryException: ${problem.name} $cause';
}

/// A stamp's name as a file name that every phone accepts.
String imageFileName(String name, ExportFormat format) {
  final plain = name
      .replaceAll(RegExp(r'[\\/:*?"<>|\x00-\x1F\x7F]'), ' ')
      .replaceAll(RegExp(r'\s+'), ' ')
      .replaceFirst(RegExp(r'^[ .]+'), '')
      .trimRight();
  // 255 bytes are allowed; the gallery may add " (1)" and the like.
  final short = StringBuffer();
  var bytes = 0;
  for (final letter in plain.characters) {
    bytes += utf8.encode(letter).length;
    if (bytes > 180) break;
    short.write(letter);
  }
  final base = short.isEmpty ? 'POSTMARK' : '$short'.trimRight();
  return '$base.${switch (format) { ExportFormat.png => 'png', ExportFormat.jpeg => 'jpg' }}';
}

/// The ways a picture leaves the app.
abstract interface class ShareService {
  /// Puts a finished picture where other apps can be given it. The one before
  /// is deleted.
  Future<File> write(Uint8List image, String name);

  /// Opens the phone's share sheet.
  Future<void> share(File image);

  /// Adds the picture to the gallery's POSTMARK album, or throws a
  /// [GalleryException].
  Future<void> save(File image);
}

class DeviceShareService implements ShareService {
  const DeviceShareService([this._cache = getTemporaryDirectory]);

  final Future<Directory> Function() _cache;

  @override
  Future<File> write(Uint8List image, String name) async {
    final folder = Directory(p.join((await _cache()).path, 'share'));
    if (await folder.exists()) await folder.delete(recursive: true);
    await folder.create(recursive: true);
    return File(p.join(folder.path, name)).writeAsBytes(image, flush: true);
  }

  @override
  Future<void> share(File image) => SharePlus.instance.share(ShareParams(files: [XFile(image.path)]));

  @override
  Future<void> save(File image) async {
    try {
      // Only Android 10 and older ask anything here.
      if (!await Gal.requestPermission(toAlbum: true)) throw const GalleryException(GalleryProblem.refused);
      await Gal.putImage(image.path, album: 'POSTMARK');
    } on GalException catch (e) {
      throw GalleryException(
        switch (e.type) {
          GalExceptionType.permissionDenied => GalleryProblem.refused,
          GalExceptionType.notEnoughSpace => GalleryProblem.full,
          _ => GalleryProblem.failed,
        },
        e,
      );
    }
  }
}

final shareServiceProvider = Provider<ShareService>((_) => const DeviceShareService());

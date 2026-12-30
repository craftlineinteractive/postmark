import 'dart:io';
import 'dart:isolate';
import 'dart:math';
import 'dart:ui' as ui;

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image/image.dart' as img;
import 'package:path/path.dart' as p;

/// Longest side of a stored photo, enough for a sharp 3000 px stamp.
const maxPhotoSide = 4096;

@immutable
class StoredPhoto {
  const StoredPhoto({required this.hash, required this.width, required this.height, required this.bytes});

  /// Names the photo for good; the same picture always has the same one.
  final String hash;
  final int width, height, bytes;
}

/// The file is not a picture this phone can open.
class PhotoImportException implements Exception {
  const PhotoImportException(this.message);

  final String message;

  @override
  String toString() => 'PhotoImportException: $message';
}

/// The app's own copies of the user's photos: upright JPEGs named by content.
class MediaStore {
  MediaStore(this.root);

  final Directory root;

  /// Where a restore collects its photos. Beside [root], so that moving them in
  /// is only a new name.
  Directory get stagingFolder => Directory(p.join(root.parent.path, 'restore'));

  File fileFor(String hash) => File(p.join(root.path, '$hash.jpg'));

  /// Copies [source] in, keeping only its middle if [aspect] is given (width ÷
  /// height of an upright photo; a wide one is cropped the other way). Throws [PhotoImportException] if it cannot be read as
  /// a picture, and [FileSystemException] if there is no room for it.
  Future<StoredPhoto> import(File source, {double? aspect}) async {
    final (rgba, width, height) = await _decode(source);
    final crop = _middle(width, height, aspect);
    final (jpeg, hash) = await Isolate.run(() => _encode(rgba, width, crop));
    final file = fileFor(hash);
    if (await file.exists()) {
      // As good as new, so that the garbage collection leaves it alone.
      await file.setLastModified(DateTime.now());
    } else {
      await root.create(recursive: true);
      final part = File(p.join(root.path, '$hash.${DateTime.now().microsecondsSinceEpoch}.tmp'));
      try {
        await part.writeAsBytes(jpeg, flush: true);
        await part.rename(file.path);
      } catch (_) {
        if (await part.exists()) await part.delete();
        rethrow;
      }
    }
    return StoredPhoto(hash: hash, width: crop.width, height: crop.height, bytes: jpeg.length);
  }

  /// The platform's decoder turns the photo upright, knows HEIC, and shrinks a
  /// huge photo while reading it.
  Future<(Uint8List, int, int)> _decode(File source) async {
    ui.Codec? codec;
    ui.Image? image;
    try {
      final bytes = await source.readAsBytes();
      if (_isCutOff(bytes)) throw const PhotoImportException('the file ends too early');
      codec = await ui.instantiateImageCodecWithSize(
        await ui.ImmutableBuffer.fromUint8List(bytes),
        getTargetSize: (width, height) {
          final scale = min(1.0, maxPhotoSide / max(width, height));
          return ui.TargetImageSize(width: max(1, (width * scale).round()), height: max(1, (height * scale).round()));
        },
      );
      image = (await codec.getNextFrame()).image;
      final pixels = (await image.toByteData())!;
      return (pixels.buffer.asUint8List(), image.width, image.height);
    } on PhotoImportException {
      rethrow;
    } catch (e) {
      throw PhotoImportException('$e');
    } finally {
      image?.dispose();
      codec?.dispose();
    }
  }

  Future<List<File>> _files() async =>
      await root.exists() ? [await for (final f in root.list()) if (f is File) f] : const [];

  Future<int> bytesUsed() async {
    var total = 0;
    for (final file in await _files()) {
      total += await file.length();
    }
    return total;
  }

  /// Deletes the photos no longer [inUse] and returns how many. A photo from
  /// the last day may belong to a stamp that is still being made.
  Future<int> collectGarbage(Set<String> inUse) async {
    final limit = DateTime.now().subtract(const Duration(hours: 24));
    var deleted = 0;
    for (final file in await _files()) {
      final kept = p.extension(file.path) == '.jpg' && inUse.contains(p.basenameWithoutExtension(file.path));
      if (kept || (await file.lastModified()).isAfter(limit)) continue;
      await file.delete();
      deleted++;
    }
    await _dropOldStaging();
    return deleted;
  }

  /// Gives back the room of an interrupted restore that nobody went on with
  /// for a week.
  Future<void> _dropOldStaging() async {
    if (!await stagingFolder.exists()) return;
    final limit = DateTime.now().subtract(const Duration(days: 7));
    await for (final file in stagingFolder.list()) {
      if ((await file.stat()).modified.isAfter(limit)) return;
    }
    await stagingFolder.delete(recursive: true);
  }
}

/// Whether a JPEG stops before its end mark. Decoders accept such a file and
/// leave the rest of the picture grey.
bool _isCutOff(Uint8List b) {
  if (b.length < 4 || b[0] != 0xFF || b[1] != 0xD8) return false;
  // Skips the header, whose small preview picture has an end mark of its own.
  var i = 2;
  while (i + 3 < b.length && b[i] == 0xFF && b[i + 1] != 0xDA) {
    i += b[i + 1] == 0xFF ? 1 : 2 + (b[i + 2] << 8 | b[i + 3]);
  }
  for (; i + 1 < b.length; i++) {
    if (b[i] == 0xFF && b[i + 1] == 0xD9) return false;
  }
  return true;
}

typedef _Crop = ({int x, int y, int width, int height});

_Crop _middle(int width, int height, double? aspect) {
  if (aspect == null) return (x: 0, y: 0, width: width, height: height);
  final wanted = width > height ? 1 / aspect : aspect;
  final w = min(width, (height * wanted).round()), h = min(height, (width / wanted).round());
  return (x: (width - w) ~/ 2, y: (height - h) ~/ 2, width: w, height: h);
}

/// Encodes the [crop] of a picture that is [stride] pixels wide.
(Uint8List, String) _encode(Uint8List all, int stride, _Crop crop) {
  final (:x, :y, :width, :height) = crop;
  final Uint8List rgba;
  if (width * height * 4 == all.length) {
    rgba = all;
  } else {
    rgba = Uint8List(width * height * 4);
    for (var row = 0; row < height; row++) {
      rgba.setRange(row * width * 4, (row + 1) * width * 4, all, ((y + row) * stride + x) * 4);
    }
  }
  // JPEG has no transparency: what shows through is white.
  for (var i = 0; i < rgba.length; i += 4) {
    final alpha = rgba[i + 3];
    if (alpha == 255) continue;
    for (var j = i; j < i + 3; j++) {
      rgba[j] = min(255, rgba[j] + 255 - alpha);
    }
    rgba[i + 3] = 255;
  }
  final jpeg = img.encodeJpg(
    img.Image.fromBytes(width: width, height: height, bytes: rgba.buffer, numChannels: 4),
    quality: 92,
  );
  return (jpeg, sha256.convert(jpeg).toString());
}

/// Given its folder in `main`.
final mediaStoreProvider = Provider<MediaStore>((_) => throw UnimplementedError('mediaStoreProvider'));

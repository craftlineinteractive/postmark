import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';
import 'package:image/image.dart' as img;
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:path/path.dart' as p;
import 'package:photo_manager/photo_manager.dart';

import 'media_store.dart' show PhotoImportException;
import 'photo_library.dart';

const _permission = PermissionRequestOption(
  androidPermission: AndroidPermission(type: RequestType.image, mediaLocation: false),
);

LibraryAccess accessOf(PermissionState state) => switch (state) {
      PermissionState.authorized => LibraryAccess.full,
      PermissionState.limited => LibraryAccess.limited,
      _ => LibraryAccess.denied,
    };

/// The question to Android's media database for one album and filter.
String photosWhere(String albumId, PhotoFilter filter, {required int sdk}) {
  const folder = 'bucket_display_name';
  final parts = [
    ?switch (albumId) {
      'camera' => "$folder = 'Camera'",
      'downloads' => "$folder = 'Download'",
      'screenshots' => "$folder = 'Screenshots'",
      // Android 11 brought favourites.
      'favourites' => sdk >= 30 ? 'is_favorite = 1' : '1 = 0',
      _ => null,
    },
    ?switch (filter) {
      PhotoFilter.all => null,
      PhotoFilter.photos => "$folder IS NOT 'Screenshots'",
      PhotoFilter.screenshots => "$folder = 'Screenshots'",
    },
  ];
  return parts.isEmpty ? '1 = 1' : parts.join(' AND ');
}

/// "image/jpeg" as people know it: JPG.
String formatName(String? mimeType) => switch (mimeType?.split('/').last.toLowerCase()) {
      null || 'jpeg' || 'jpg' => 'JPG',
      'heif' || 'heic' => 'HEIC',
      final other => other.toUpperCase(),
    };

/// What a file from the system picker holds.
Future<LibraryPhoto> describeFile(File file) async {
  try {
    final bytes = await file.readAsBytes();
    final descriptor = await ui.ImageDescriptor.encoded(await ui.ImmutableBuffer.fromUint8List(bytes));
    final (width, height) = (descriptor.width, descriptor.height);
    descriptor.dispose();
    return LibraryPhoto(
      id: file.path,
      width: width,
      height: height,
      format: formatName('image/${p.extension(file.path).replaceFirst('.', '')}'),
      takenAt: await compute(_takenAt, bytes) ?? DateTime.now(),
      thumbnail: ResizeImage(FileImage(file), width: 256),
    );
  } catch (e) {
    throw PhotoImportException('$e');
  }
}

DateTime? _takenAt(Uint8List bytes) {
  try {
    final text = img.decodeJpgExif(bytes)?.exifIfd['DateTimeOriginal']?.toString().trim();
    return text == null ? null : DateFormat('yyyy:MM:dd HH:mm:ss').parseStrict(text);
  } catch (_) {
    // Not a JPEG, or a camera that never had its clock set.
    return null;
  }
}

/// The phone's photos, through Android's media database.
class DevicePhotoLibrary implements PhotoLibrary {
  Future<int>? _sdk;

  Future<CustomFilter> _filter(String albumId, PhotoFilter filter) async {
    final sdk = await (_sdk ??= PhotoManager.systemVersion().then((v) => int.tryParse(v) ?? 0));
    return CustomFilter.sql(
      where: photosWhere(albumId, filter, sdk: sdk),
      orderBy: [OrderByItem.desc('date_modified'), OrderByItem.desc('_id')],
    );
  }

  @override
  Future<LibraryAccess> currentAccess() async =>
      accessOf(await PhotoManager.getPermissionState(requestOption: _permission));

  @override
  Future<LibraryAccess> requestAccess() async {
    // With "Select photos" chosen, asking again would open that choice again.
    final now = await currentAccess();
    if (now != LibraryAccess.denied) return now;
    return accessOf(await PhotoManager.requestPermissionExtend(requestOption: _permission));
  }

  @override
  Future<void> manageLimited() => PhotoManager.presentLimited(type: RequestType.image);

  @override
  Future<List<LibraryAlbum>> albums() => Future.wait([
        for (final id in libraryAlbums)
          () async {
            final filter = await _filter(id, PhotoFilter.all);
            final count = await PhotoManager.getAssetCount(filterOption: filter, type: RequestType.image);
            final newest = count == 0
                ? const <AssetEntity>[]
                : await PhotoManager.getAssetListRange(
                    start: 0,
                    end: 1,
                    filterOption: filter,
                    type: RequestType.image,
                  );
            return LibraryAlbum(id: id, count: count, cover: newest.isEmpty ? null : _Thumbnail(newest.first));
          }(),
      ]);

  @override
  Future<List<LibraryPhoto>> photos({
    required String albumId,
    PhotoFilter filter = PhotoFilter.all,
    required int page,
  }) async {
    final found = await PhotoManager.getAssetListPaged(
      page: page,
      pageCount: photoPageSize,
      filterOption: await _filter(albumId, filter),
      type: RequestType.image,
    );
    return [
      for (final asset in found)
        LibraryPhoto(
          id: asset.id,
          width: asset.orientatedWidth,
          height: asset.orientatedHeight,
          format: formatName(asset.mimeType),
          takenAt: asset.createDateTime,
          thumbnail: _Thumbnail(asset),
        ),
    ];
  }

  @override
  Future<File> fileOf(LibraryPhoto photo) async {
    // A photo from the system picker is a file already.
    if (p.isAbsolute(photo.id)) return File(photo.id);
    final asset = await AssetEntity.fromId(photo.id);
    return await asset?.originFile ?? (throw const PhotoImportException('the photo is gone'));
  }

  @override
  Future<LibraryPhoto?> pickWithSystemPicker() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery, requestFullMetadata: false);
    return picked == null ? null : describeFile(File(picked.path));
  }
}

/// A small square picture from Android's own thumbnail cache.
@immutable
class _Thumbnail extends ImageProvider<_Thumbnail> {
  const _Thumbnail(this.asset);

  final AssetEntity asset;

  @override
  Future<_Thumbnail> obtainKey(ImageConfiguration configuration) => SynchronousFuture(this);

  @override
  ImageStreamCompleter loadImage(_Thumbnail key, ImageDecoderCallback decode) =>
      OneFrameImageStreamCompleter(() async {
        final bytes = await asset.thumbnailDataWithSize(const ThumbnailSize.square(320), quality: 85);
        if (bytes == null) throw StateError('no thumbnail for ${asset.id}');
        final codec = await decode(await ui.ImmutableBuffer.fromUint8List(bytes));
        final frame = await codec.getNextFrame();
        codec.dispose();
        return ImageInfo(image: frame.image);
      }());

  @override
  bool operator ==(Object other) =>
      other is _Thumbnail && other.asset.id == asset.id && other.asset.modifiedDateSecond == asset.modifiedDateSecond;

  @override
  int get hashCode => Object.hash(asset.id, asset.modifiedDateSecond);
}

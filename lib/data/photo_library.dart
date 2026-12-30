import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'device_photo_library.dart';
import 'media_store.dart' show PhotoImportException;

const photoPageSize = 60;

/// The albums offered, in the mockup's order. The first holds every photo.
const libraryAlbums = ['recent', 'camera', 'favourites', 'downloads', 'screenshots'];

/// `limited` is Android's "Select photos": only some photos can be seen.
enum LibraryAccess { full, limited, denied }

enum PhotoFilter { all, photos, screenshots }

@immutable
class LibraryPhoto {
  const LibraryPhoto({
    required this.id,
    required this.width,
    required this.height,
    required this.format,
    required this.takenAt,
    required this.thumbnail,
  });

  final String id;
  final int width, height;

  /// "JPG", "PNG" and so on.
  final String format;
  final DateTime takenAt;
  final ImageProvider thumbnail;
}

@immutable
class LibraryAlbum {
  const LibraryAlbum({required this.id, required this.count, this.cover});

  /// One of [libraryAlbums].
  final String id;
  final int count;
  final ImageProvider? cover;
}

/// The photos on this device.
abstract interface class PhotoLibrary {
  /// Asks the person if they have not answered yet.
  Future<LibraryAccess> requestAccess();

  /// Never asks.
  Future<LibraryAccess> currentAccess();

  /// Lets the person change which photos a `limited` app can see.
  Future<void> manageLimited();

  /// The first album holds every photo.
  Future<List<LibraryAlbum>> albums();

  /// Newest first, [photoPageSize] to a page.
  Future<List<LibraryPhoto>> photos({required String albumId, PhotoFilter filter, required int page});

  /// The photo itself. Throws [PhotoImportException] if it is gone.
  Future<File> fileOf(LibraryPhoto photo);

  /// Android's own picker, which needs no permission. Null if it was closed.
  /// Throws [PhotoImportException] if the file is not a picture.
  Future<LibraryPhoto?> pickWithSystemPicker();
}

final photoLibraryProvider = Provider<PhotoLibrary>((_) => DevicePhotoLibrary());

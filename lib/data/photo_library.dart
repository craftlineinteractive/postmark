import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

const photoPageSize = 60;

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
  const LibraryAlbum({required this.id, required this.name, required this.count, this.cover});

  final String id, name;
  final int count;
  final ImageProvider? cover;
}

/// The photos on this device.
abstract interface class PhotoLibrary {
  Future<LibraryAccess> requestAccess();

  /// Lets the person change which photos a `limited` app can see.
  Future<void> manageLimited();

  /// The first album holds every photo.
  Future<List<LibraryAlbum>> albums();

  /// Newest first, [photoPageSize] to a page.
  Future<List<LibraryPhoto>> photos({required String albumId, PhotoFilter filter, required int page});

  /// Android's own picker, which needs no permission. Null if it was closed.
  Future<LibraryPhoto?> pickWithSystemPicker();
}

final photoLibraryProvider = Provider<PhotoLibrary>((_) => SamplePhotoLibrary());

/// The mockup's nine photos.
class SamplePhotoLibrary implements PhotoLibrary {
  static const _camera = 'camera', _favourites = 'favourites';
  static const _samples = [
    ('mountain_lake', true, {_camera, _favourites}),
    ('floral_bouquet', false, {_favourites}),
    ('pastel_street', false, {_camera}),
    ('friends_pier', true, {_camera, _favourites}),
    ('cafe_table', false, <String>{}),
    ('coastal_terrace', false, {_camera, _favourites}),
    ('garden_dinner', true, <String>{}),
    ('eucalyptus', false, <String>{}),
    ('meadow_trail', true, {_camera}),
  ];

  static List<LibraryPhoto> _in(String albumId) => [
        for (final (i, (name, landscape, albums)) in _samples.indexed)
          if (albumId == 'recent' || albums.contains(albumId))
            LibraryPhoto(
              id: 'assets/samples/$name.jpg',
              width: landscape ? 4032 : 3024,
              height: landscape ? 3024 : 4032,
              format: 'JPG',
              takenAt: DateTime(2026, 8, 24 - i),
              thumbnail: AssetImage('assets/samples/$name.jpg'),
            ),
      ];

  @override
  Future<LibraryAccess> requestAccess() async => LibraryAccess.full;

  @override
  Future<void> manageLimited() async {}

  @override
  Future<List<LibraryAlbum>> albums() async => [
        for (final (id, name, cover) in const [
          ('recent', 'Recent', 0),
          (_camera, 'Camera', 1),
          (_favourites, 'Favourites', 1),
          ('downloads', 'Downloads', 0),
          ('screenshots', 'Screenshots', 0),
        ])
          LibraryAlbum(id: id, name: name, count: _in(id).length, cover: _in(id).elementAtOrNull(cover)?.thumbnail),
      ];

  @override
  Future<List<LibraryPhoto>> photos({
    required String albumId,
    PhotoFilter filter = PhotoFilter.all,
    required int page,
  }) async =>
      page > 0 || filter == PhotoFilter.screenshots ? const [] : _in(albumId);

  @override
  Future<LibraryPhoto?> pickWithSystemPicker() async => _in('recent')[3];
}

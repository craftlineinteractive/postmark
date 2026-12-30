import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:postmark/data/photo_library.dart';

/// The photos on the phone in a test. A test can put its own library here.
final testLibraryProvider = Provider<PhotoLibrary>((_) => SamplePhotoLibrary());

/// Sample photos are used as they are, without copying them in.
final testImportProvider = Provider<Future<String> Function(LibraryPhoto)>((_) => (photo) async => photo.id);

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
  Future<LibraryAccess> currentAccess() => requestAccess();

  @override
  Future<void> manageLimited() async {}

  @override
  Future<File> fileOf(LibraryPhoto photo) async => File(photo.id);

  @override
  Future<List<LibraryAlbum>> albums() async => [
        for (final (id, cover) in const [
          ('recent', 0),
          (_camera, 1),
          (_favourites, 1),
          ('downloads', 0),
          ('screenshots', 0),
        ])
          LibraryAlbum(id: id, count: _in(id).length, cover: _in(id).elementAtOrNull(cover)?.thumbnail),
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

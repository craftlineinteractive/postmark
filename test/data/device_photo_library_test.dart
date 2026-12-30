import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:photo_manager/photo_manager.dart' show PermissionState;
import 'package:postmark/data/device_photo_library.dart';
import 'package:postmark/data/media_store.dart';
import 'package:postmark/data/photo_library.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('permission states', () {
    expect({for (final s in PermissionState.values) s: accessOf(s)}, {
      PermissionState.notDetermined: LibraryAccess.denied,
      PermissionState.restricted: LibraryAccess.denied,
      PermissionState.denied: LibraryAccess.denied,
      PermissionState.authorized: LibraryAccess.full,
      PermissionState.limited: LibraryAccess.limited,
    });
  });

  test('each album and filter asks Android for the right photos', () {
    String ask(String album, [PhotoFilter filter = PhotoFilter.all, int sdk = 36]) =>
        photosWhere(album, filter, sdk: sdk);
    expect(libraryAlbums, ['recent', 'camera', 'favourites', 'downloads', 'screenshots']);
    expect(ask('recent'), '1 = 1');
    expect(ask('camera'), "bucket_display_name = 'Camera'");
    expect(ask('downloads'), "bucket_display_name = 'Download'");
    expect(ask('screenshots'), "bucket_display_name = 'Screenshots'");
    expect(ask('favourites'), 'is_favorite = 1');
    // Android 10 and older have no favourites.
    expect(ask('favourites', PhotoFilter.all, 29), '1 = 0');
    expect(ask('camera', PhotoFilter.photos), "bucket_display_name = 'Camera' AND bucket_display_name IS NOT 'Screenshots'");
    expect(ask('recent', PhotoFilter.screenshots), "bucket_display_name = 'Screenshots'");
  });

  test('format names', () {
    expect(['image/jpeg', 'image/png', 'image/heic', 'image/heif', 'image/webp', null].map(formatName),
        ['JPG', 'PNG', 'HEIC', 'HEIC', 'WEBP', 'JPG']);
  });

  group('a picked file', () {
    late Directory folder;
    setUp(() => folder = Directory.systemTemp.createTempSync('postmark'));
    tearDown(() => folder.deleteSync(recursive: true));

    test('has its size, format and the day it was taken', () async {
      final picture = img.Image(width: 60, height: 40);
      picture.exif.imageIfd.orientation = 6;
      picture.exif.exifIfd['DateTimeOriginal'] = '2024:05:18 09:41:00';
      final file = File('${folder.path}/picked.jpg')..writeAsBytesSync(img.encodeJpg(picture));
      final photo = await describeFile(file);
      expect((photo.id, photo.width, photo.height, photo.format), (file.path, 40, 60, 'JPG'));
      expect(photo.takenAt, DateTime(2024, 5, 18, 9, 41));
    });

    test('without a date is from today', () async {
      final file = File('${folder.path}/plain.png')..writeAsBytesSync(img.encodePng(img.Image(width: 6, height: 4)));
      final photo = await describeFile(file);
      expect((photo.width, photo.format), (6, 'PNG'));
      expect(DateTime.now().difference(photo.takenAt).inMinutes, 0);
    });

    test('that is no picture is refused', () async {
      await expectLater(describeFile(File('test/assets/not_a_photo.jpg')), throwsA(isA<PhotoImportException>()));
    });
  });
}

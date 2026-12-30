import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:postmark/data/media_store.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Directory folder;
  late MediaStore store;
  setUp(() {
    folder = Directory.systemTemp.createTempSync('postmark');
    store = MediaStore(Directory('${folder.path}/media'));
  });
  tearDown(() => folder.deleteSync(recursive: true));

  File photo(int width, int height, {String name = 'photo', int shade = 90}) => File('${folder.path}/$name.jpg')
    ..writeAsBytesSync(img.encodeJpg(img.fill(img.Image(width: width, height: height), color: img.ColorRgb8(shade, 120, 40))));
  List<String> stored() => [
        if (store.root.existsSync()) for (final f in store.root.listSync()) f.path.split(RegExp(r'[/\\]')).last,
      ];

  test('EXIF-rotated photo is stored upright', () async {
    final result = await store.import(File('test/assets/rotated.jpg'));
    expect((result.width, result.height), (300, 400));
    final read = img.decodeJpg(store.fileFor(result.hash).readAsBytesSync())!;
    expect((read.width, read.height, read.exif.imageIfd.orientation), (300, 400, null));
    final top = read.getPixel(150, 40), bottom = read.getPixel(150, 360);
    expect((top.r > 180, top.b < 90), (true, true));
    expect((bottom.r < 90, bottom.b > 180), (true, true));
    expect(result.bytes, store.fileFor(result.hash).lengthSync());
  });

  test('a ratio keeps the middle of the photo, whichever way it was held', () async {
    // Green in the middle, red at both ends.
    File striped(int width, int height) {
      final picture = img.fill(img.Image(width: width, height: height), color: img.ColorRgb8(220, 30, 30));
      final middle = img.ColorRgb8(30, 200, 30);
      width > height
          ? img.fillRect(picture, x1: 80, y1: 0, x2: width - 81, y2: height, color: middle)
          : img.fillRect(picture, x1: 0, y1: 80, x2: width, y2: height - 81, color: middle);
      return File('${folder.path}/$width.png')..writeAsBytesSync(img.encodePng(picture));
    }

    final sizes = <(int, int)>[];
    for (final (width, height, aspect) in [(300, 400, 1.0), (300, 400, 3 / 4), (300, 400, 9 / 16), (400, 300, 9 / 16)]) {
      final result = await store.import(striped(width, height), aspect: aspect);
      final read = img.decodeJpg(store.fileFor(result.hash).readAsBytesSync())!;
      expect((read.width, read.height), (result.width, result.height));
      sizes.add((result.width, result.height));
      final centre = read.getPixel(read.width ~/ 2, read.height ~/ 2);
      expect(centre.g > 150 && centre.r < 80, isTrue);
    }
    expect(sizes, [(300, 300), (300, 400), (225, 400), (400, 225)]);
    final square = await store.import(striped(300, 440), aspect: 1);
    final read = img.decodeJpg(store.fileFor(square.hash).readAsBytesSync())!;
    // Rows 70 to 369 are kept: ten red ones at each end.
    expect((read.getPixel(150, 2).r > 150, read.getPixel(150, 20).g > 150), (true, true));
    expect((read.getPixel(150, 297).r > 150, read.getPixel(150, 280).g > 150), (true, true));
  });

  test('longest side is capped at 4096, small photos are not enlarged', () async {
    final large = await store.import(photo(5000, 2500));
    expect((large.width, large.height), (4096, 2048));
    final small = await store.import(photo(40, 30, name: 'small'));
    expect((small.width, small.height), (40, 30));
  });

  test('a huge rotated photo is upright and keeps its shape', () async {
    // Lying on its side: red above blue once upright, with a square in the middle.
    final picture = img.fill(img.Image(width: 6000, height: 3000), color: img.ColorRgb8(30, 60, 220));
    img.fillRect(picture, x1: 0, y1: 0, x2: 2999, y2: 2999, color: img.ColorRgb8(220, 30, 30));
    img.fillRect(picture, x1: 2700, y1: 1200, x2: 3299, y2: 1799, color: img.ColorRgb8(255, 255, 255));
    picture.exif.imageIfd.orientation = 6;
    final file = File('${folder.path}/huge.jpg')..writeAsBytesSync(img.encodeJpg(picture));
    final result = await store.import(file);
    expect((result.width, result.height), (2048, 4096));
    final read = img.decodeJpg(store.fileFor(result.hash).readAsBytesSync())!;
    expect(read.getPixel(1024, 100).r, greaterThan(180));
    expect(read.getPixel(1024, 4000).b, greaterThan(180));
    bool white(int x, int y) => read.getPixel(x, y).g > 200;
    final across = [for (var x = 0; x < 2048; x++) if (white(x, 2048)) x].length;
    final down = [for (var y = 0; y < 4096; y++) if (white(1024, y)) y].length;
    expect((across - down).abs(), lessThan(6));
  });

  test('same photo twice gives the same hash and one file', () async {
    final first = await store.import(photo(300, 200));
    final second = await store.import(photo(300, 200, name: 'again'));
    final other = await store.import(photo(300, 200, name: 'other', shade: 200));
    expect(second.hash, first.hash);
    expect(other.hash, isNot(first.hash));
    expect(first.hash, matches(RegExp(r'^[0-9a-f]{64}$')));
    expect(stored().toSet(), {'${first.hash}.jpg', '${other.hash}.jpg'});
  });

  test('truncated or non-image file throws PhotoImportException and leaves no file', () async {
    for (final name in ['truncated', 'not_a_photo', 'missing']) {
      await expectLater(store.import(File('test/assets/$name.jpg')), throwsA(isA<PhotoImportException>()), reason: name);
    }
    final empty = File('${folder.path}/empty.jpg')..createSync();
    await expectLater(store.import(empty), throwsA(isA<PhotoImportException>()));
    expect(stored(), isEmpty);
  });

  test('see-through parts of a picture become white', () async {
    final file = File('${folder.path}/clear.png')
      ..writeAsBytesSync(img.encodePng(img.Image(width: 32, height: 32, numChannels: 4)));
    final read = img.decodeJpg(store.fileFor((await store.import(file)).hash).readAsBytesSync())!;
    expect(read.getPixel(16, 16).r, greaterThan(250));
  });

  test('a photo with extra data after its end is still accepted', () async {
    final file = photo(60, 40);
    file.writeAsBytesSync([...file.readAsBytesSync(), ...List.filled(500, 7)]);
    expect((await store.import(file)).width, 60);
  });

  test('garbage collection keeps files in use and files under 24 h old', () async {
    final used = await store.import(photo(50, 50, name: 'a', shade: 10));
    final old = await store.import(photo(50, 50, name: 'b', shade: 60));
    final fresh = await store.import(photo(50, 50, name: 'c', shade: 120));
    final past = DateTime.now().subtract(const Duration(hours: 25));
    for (final photo in [used, old]) {
      store.fileFor(photo.hash).setLastModifiedSync(past);
    }
    // Left behind by an import that was cut off.
    File('${store.root.path}/abc.tmp')
      ..createSync()
      ..setLastModifiedSync(past);
    expect(await store.collectGarbage({used.hash}), 2);
    expect(stored().toSet(), {'${used.hash}.jpg', '${fresh.hash}.jpg'});
  });

  test('importing a photo again saves it from the garbage collection', () async {
    final first = await store.import(photo(50, 50));
    store.fileFor(first.hash).setLastModifiedSync(DateTime.now().subtract(const Duration(hours: 25)));
    await store.import(photo(50, 50));
    expect(await store.collectGarbage({}), 0);
  });

  test('bytes used are the sizes of all photos', () async {
    expect(await store.bytesUsed(), 0);
    expect(await store.collectGarbage({}), 0);
    final a = await store.import(photo(50, 50)), b = await store.import(photo(90, 50));
    expect(await store.bytesUsed(), a.bytes + b.bytes);
  });

  test('a stored photo can be drawn', () async {
    final result = await store.import(photo(64, 48));
    final codec = await ui.instantiateImageCodec(store.fileFor(result.hash).readAsBytesSync());
    expect((await codec.getNextFrame()).image.width, 64);
  });
}

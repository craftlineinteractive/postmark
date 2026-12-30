import 'dart:io';
import 'dart:typed_data';

import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:postmark/data/database.dart';
import 'package:postmark/data/media_store.dart';
import 'package:postmark/data/repositories.dart';
import 'package:postmark/data/storage_usage.dart';

void main() {
  test('storage is the photos plus the database', () async {
    final folder = await Directory.systemTemp.createTemp('pm_usage');
    addTearDown(() => folder.delete(recursive: true));
    final file = File('${folder.path}/postmark.sqlite');
    final database = PostmarkDatabase(NativeDatabase(file));
    addTearDown(database.close);
    await database.customSelect('SELECT 1').get();
    final media = Directory('${folder.path}/media')..createSync();
    File('${media.path}/a.jpg').writeAsBytesSync(Uint8List(1234));
    final app = ProviderContainer(overrides: [
      databaseProvider.overrideWithValue(database),
      mediaStoreProvider.overrideWithValue(MediaStore(media)),
      stampCountProvider.overrideWithValue(const AsyncData(1)),
    ]);
    addTearDown(app.dispose);
    final sub = app.listen(storageUsageProvider.future, (_, _) {});
    expect(file.lengthSync(), greaterThan(4096));
    expect(await sub.read(), 1234 + file.lengthSync());
  });
}

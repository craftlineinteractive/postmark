import 'package:flutter/painting.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'media_store.dart';
import 'photo_library.dart';

/// Copies a photo into the app and returns its name there. Throws as
/// [MediaStore.import] does.
final importPhotoProvider = Provider<Future<String> Function(LibraryPhoto)>(
  (ref) => (photo) async {
    final file = await ref.read(photoLibraryProvider).fileOf(photo);
    return (await ref.read(mediaStoreProvider).import(file)).hash;
  },
);

/// The picture for a stored photo, or for one of the app's own samples.
final storedImageProvider = Provider<ImageProvider Function(String photo)>(
  (ref) => (photo) => photo.startsWith('assets/')
      ? AssetImage(photo) as ImageProvider
      : FileImage(ref.read(mediaStoreProvider).fileFor(photo)),
);

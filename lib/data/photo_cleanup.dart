import 'dart:convert';

import 'database.dart';
import 'media_store.dart';

/// Deletes the photos that no stamp, album cover or draft uses any more, and
/// returns how many. Throws, deleting nothing, if anything cannot be read.
Future<int> cleanUpPhotos(PostmarkDatabase db, MediaStore media) async {
  String? photoOf(String design) => (jsonDecode(design) as Map<String, dynamic>)['photoHash'] as String?;
  final inUse = {
    for (final stamp in await db.select(db.stamps).get()) ?photoOf(stamp.designJson),
    for (final album in await db.select(db.collections).get()) ?album.coverPhoto,
    for (final draft in await db.select(db.drafts).get()) ?photoOf(draft.designJson),
  };
  return media.collectGarbage(inUse);
}

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'media_store.dart';
import 'repositories.dart';

/// Bytes the user's photos and the database take on the phone. Counted again after a stamp is
/// made or deleted.
final storageUsageProvider = FutureProvider<int>((ref) {
  ref.watch(stampCountProvider);
  final (database, media) = (ref.watch(databaseProvider), ref.watch(mediaStoreProvider));
  return () async {
    return await media.bytesUsed() + await database.bytesUsed();
  }();
});

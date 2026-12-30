import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'media_store.dart';
import 'repositories.dart';

/// Bytes the user's photos take on the phone. Counted again after a stamp is
/// made or deleted.
final storageUsageProvider = FutureProvider<int>((ref) {
  ref.watch(stampCountProvider);
  return ref.watch(mediaStoreProvider).bytesUsed();
});

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../stamp/stamp_design.dart';
import 'fixtures.dart';
import 'models.dart';

enum StampSort { newest, oldest, name }

enum CollectionSort { recent, newest, alphabetical }

/// Every `watch` gives the current value at once, then again after each change.
abstract interface class StampRepository {
  /// The stamps in an album, or the unsorted ones when [collectionId] is null.
  Stream<List<Stamp>> watchIn(String? collectionId, {StampSort sort = StampSort.newest});
  Stream<Stamp?> watch(String id);
  Stream<int> watchCount();
  Future<Stamp> create({
    required String name,
    required DateTime date,
    String location = '',
    String? collectionId,
    required StampDesign design,
  });
  Future<void> update(Stamp stamp);
  Future<Stamp> duplicate(String id, {required String name});
  Future<void> move(String id, String? collectionId);
  Future<void> delete(String id);
}

abstract interface class CollectionRepository {
  Stream<List<CollectionSummary>> watchAll({CollectionSort sort = CollectionSort.recent, String query = ''});
  Stream<CollectionSummary?> watch(String id);

  /// Throws [ArgumentError] when [name] is blank.
  Future<Collection> create({
    required String name,
    String description = '',
    CoverStyle coverStyle = CoverStyle.classic,
    String? coverPhoto,
    int tint = 0,
  });

  /// Only a new name or description counts as an update of the album.
  Future<void> update(Collection collection);

  /// The album's stamps become unsorted.
  Future<void> delete(String id);
}

/// Phase 1 keeps everything in memory. `--dart-define=EMPTY=true` starts empty.
final memoryDataProvider = Provider<MemoryData>(
  (ref) => const bool.fromEnvironment('EMPTY') ? MemoryData.empty() : MemoryData.sample(),
);
final stampRepositoryProvider = Provider<StampRepository>((ref) => ref.watch(memoryDataProvider).stamps);
final collectionRepositoryProvider =
    Provider<CollectionRepository>((ref) => ref.watch(memoryDataProvider).collections);

typedef AlbumsQuery = ({CollectionSort sort, String text});

final albumsProvider = StreamProvider.autoDispose.family<List<CollectionSummary>, AlbumsQuery>(
  (ref, q) => ref.watch(collectionRepositoryProvider).watchAll(sort: q.sort, query: q.text),
);
final recentAlbumsProvider = albumsProvider((sort: CollectionSort.recent, text: ''));

/// The stamps in one album, or the unsorted ones for null.
final stampsInProvider = StreamProvider.autoDispose.family<List<Stamp>, ({String? album, StampSort sort})>(
  (ref, q) => ref.watch(stampRepositoryProvider).watchIn(q.album, sort: q.sort),
);
final unsortedProvider = stampsInProvider((album: null, sort: StampSort.newest));

final albumProvider = StreamProvider.autoDispose.family<CollectionSummary?, String>(
  (ref, id) => ref.watch(collectionRepositoryProvider).watch(id),
);
final stampProvider = StreamProvider.autoDispose.family<Stamp?, String>(
  (ref, id) => ref.watch(stampRepositoryProvider).watch(id),
);

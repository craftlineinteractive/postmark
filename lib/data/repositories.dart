import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../stamp/stamp_design.dart';
import 'database.dart';
import 'drift_repositories.dart';
import 'models.dart';

enum StampSort {
  newest,
  oldest,
  name;

  static int _newest(Stamp a, Stamp b) {
    final byDate = b.date.compareTo(a.date);
    return byDate != 0 ? byDate : b.number.compareTo(a.number);
  }

  int compare(Stamp a, Stamp b) => switch (this) {
        newest => _newest(a, b),
        oldest => _newest(b, a),
        name => a.name.toLowerCase().compareTo(b.name.toLowerCase()),
      };
}

enum CollectionSort {
  recent,
  newest,
  alphabetical;

  int compare(Collection a, Collection b) => switch (this) {
        recent => b.updatedAt.compareTo(a.updatedAt),
        newest => b.createdAt.compareTo(a.createdAt),
        alphabetical => a.name.toLowerCase().compareTo(b.name.toLowerCase()),
      };
}

String cleanStampName(String name) => name.trim().isEmpty ? 'Untitled Stamp' : name.trim();

String cleanAlbumName(String name) =>
    name.trim().isEmpty ? throw ArgumentError.value(name, 'name', 'must not be blank') : name.trim();

/// Every `watch` gives the current value at once, then again after each change.
abstract interface class StampRepository {
  /// The stamps in an album, or the unsorted ones when [collectionId] is null.
  Stream<List<Stamp>> watchIn(String? collectionId, {StampSort sort = StampSort.newest});
  Stream<Stamp?> watch(String id);
  Stream<int> watchCount();

  /// The number the next new stamp will get.
  Stream<int> watchNextNumber();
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

final databaseProvider = Provider<PostmarkDatabase>((ref) {
  final db = PostmarkDatabase();
  ref.onDispose(db.close);
  return db;
});
final stampRepositoryProvider = Provider<StampRepository>((ref) => DriftStampRepository(ref.watch(databaseProvider)));
final collectionRepositoryProvider =
    Provider<CollectionRepository>((ref) => DriftCollectionRepository(ref.watch(databaseProvider)));

final nextStampNumberProvider =
    StreamProvider.autoDispose<int>((ref) => ref.watch(stampRepositoryProvider).watchNextNumber());

final stampCountProvider = StreamProvider<int>((ref) => ref.watch(stampRepositoryProvider).watchCount());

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

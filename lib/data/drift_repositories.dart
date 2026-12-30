import 'dart:convert';
import 'dart:math';

import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../stamp/stamp_design.dart';
import 'database.dart';
import 'models.dart';
import 'repositories.dart';

const _uuid = Uuid();
const _stampCounter = 'stamp';

var _last = DateTime(0);

/// Always later than the last one, so "most recent" is never a tie.
DateTime _now() {
  final now = DateTime.now();
  return _last = now.isAfter(_last) ? now : _last.add(const Duration(microseconds: 1));
}

extension on PostmarkDatabase {
  /// What [read] gives now, and again after each change to [tables].
  Stream<T> live<T>(Set<ResultSetImplementation<dynamic, dynamic>> tables, Future<T> Function() read) =>
      customSelect('SELECT 1', readsFrom: tables).watch().asyncMap((_) => read());

  Future<void> touch(String? collectionId) async {
    if (collectionId == null) return;
    await (update(collections)..where((c) => c.id.equals(collectionId)))
        .write(CollectionsCompanion(updatedAt: Value(_now())));
  }
}

Stamp _stamp(StampRow r) => Stamp(
      id: r.id,
      number: r.number,
      name: r.name,
      date: r.date,
      location: r.location,
      collectionId: r.collectionId,
      favourite: r.favourite,
      design: StampDesign.fromJson(jsonDecode(r.designJson) as Map<String, dynamic>),
      createdAt: r.createdAt,
      updatedAt: r.updatedAt,
    );

StampRow _stampRow(Stamp s) => StampRow(
      id: s.id,
      number: s.number,
      name: s.name,
      date: s.date,
      location: s.location,
      collectionId: s.collectionId,
      favourite: s.favourite,
      designJson: jsonEncode(s.design.toJson()),
      createdAt: s.createdAt,
      updatedAt: s.updatedAt,
    );

Collection _collection(CollectionRow r) => Collection(
      id: r.id,
      name: r.name,
      description: r.description,
      coverStyle: r.coverStyle,
      coverPhoto: r.coverPhoto,
      tint: r.tint,
      favourite: r.favourite,
      createdAt: r.createdAt,
      updatedAt: r.updatedAt,
    );

CollectionRow _collectionRow(Collection c) => CollectionRow(
      id: c.id,
      name: c.name,
      description: c.description,
      coverStyle: c.coverStyle,
      coverPhoto: c.coverPhoto,
      tint: c.tint,
      favourite: c.favourite,
      createdAt: c.createdAt,
      updatedAt: c.updatedAt,
    );

class DriftStampRepository implements StampRepository {
  DriftStampRepository(this._db);

  final PostmarkDatabase _db;

  Future<Stamp?> _read(String id) async {
    final row = await (_db.select(_db.stamps)..where((s) => s.id.equals(id))).getSingleOrNull();
    return row == null ? null : _stamp(row);
  }

  @override
  Stream<List<Stamp>> watchIn(String? collectionId, {StampSort sort = StampSort.newest}) => _db.live(
        {_db.stamps},
        () async {
          final rows = await (_db.select(_db.stamps)
                ..where((s) => collectionId == null ? s.collectionId.isNull() : s.collectionId.equals(collectionId)))
              .get();
          return rows.map(_stamp).toList()..sort(sort.compare);
        },
      );

  @override
  Stream<Stamp?> watch(String id) => _db.live({_db.stamps}, () => _read(id));

  @override
  Stream<int> watchCount() => _db.live({_db.stamps}, () => _db.stamps.count().getSingle());

  Future<int> _nextNumber() async {
    final counter = _db.select(_db.counters)..where((c) => c.name.equals(_stampCounter));
    return ((await counter.getSingleOrNull())?.value ?? 0) + 1;
  }

  @override
  Stream<int> watchNextNumber() => _db.live({_db.counters}, _nextNumber);

  @override
  Future<Stamp> create({
    required String name,
    required DateTime date,
    String location = '',
    String? collectionId,
    required StampDesign design,
  }) =>
      _db.transaction(() async {
        final number = await _nextNumber();
        await _db.into(_db.counters).insertOnConflictUpdate(Counter(name: _stampCounter, value: number));
        final now = _now();
        final stamp = Stamp(
          id: _uuid.v4(),
          number: number,
          name: cleanStampName(name),
          date: date,
          location: location.trim(),
          collectionId: collectionId,
          design: design,
          createdAt: now,
          updatedAt: now,
        );
        await _db.into(_db.stamps).insert(_stampRow(stamp));
        await _db.touch(collectionId);
        return stamp;
      });

  @override
  Future<void> update(Stamp stamp) => _db.transaction(() async {
        final old = await _read(stamp.id);
        if (old == null) return;
        await _db.update(_db.stamps).replace(_stampRow(stamp.copyWith(
              name: cleanStampName(stamp.name),
              location: stamp.location.trim(),
              updatedAt: _now(),
            )));
        if (old.collectionId != stamp.collectionId) {
          await _db.touch(old.collectionId);
          await _db.touch(stamp.collectionId);
        }
      });

  @override
  Future<Stamp> duplicate(String id, {required String name}) async {
    final s = (await _read(id))!;
    return create(name: name, date: s.date, location: s.location, collectionId: s.collectionId, design: s.design);
  }

  @override
  Future<void> move(String id, String? collectionId) async {
    if (await _read(id) case final s?) await update(s.copyWith(collectionId: () => collectionId));
  }

  @override
  Future<void> delete(String id) => (_db.delete(_db.stamps)..where((s) => s.id.equals(id))).go();
}

class DriftCollectionRepository implements CollectionRepository {
  DriftCollectionRepository(this._db);

  final PostmarkDatabase _db;

  /// How many stamps each album has, and its two newest.
  Future<Map<String, (int, List<Stamp>)>> _contents() async {
    final rows = await _db.customSelect(
      'SELECT * FROM (SELECT *, COUNT(*) OVER (PARTITION BY collection_id) AS total, '
      'ROW_NUMBER() OVER (PARTITION BY collection_id ORDER BY date DESC, number DESC) AS place '
      'FROM stamps WHERE collection_id IS NOT NULL) WHERE place <= 2 ORDER BY place',
      readsFrom: {_db.stamps},
    ).get();
    final contents = <String, (int, List<Stamp>)>{};
    for (final row in rows) {
      final stamp = _stamp(_db.stamps.map(row.data));
      contents.putIfAbsent(stamp.collectionId!, () => (row.read<int>('total'), [])).$2.add(stamp);
    }
    return contents;
  }

  CollectionSummary _summary(Collection c, Map<String, (int, List<Stamp>)> contents) {
    final (count, latest) = contents[c.id] ?? (0, const <Stamp>[]);
    return CollectionSummary(collection: c, stampCount: count, latest: latest);
  }

  Future<Collection?> _read(String id) async {
    final row = await (_db.select(_db.collections)..where((c) => c.id.equals(id))).getSingleOrNull();
    return row == null ? null : _collection(row);
  }

  @override
  Stream<List<CollectionSummary>> watchAll({CollectionSort sort = CollectionSort.recent, String query = ''}) {
    final words = query.trim().toLowerCase();
    return _db.live({_db.collections, _db.stamps}, () async {
      final rows = await _db.select(_db.collections).get();
      final contents = await _contents();
      final found = rows.map(_collection).where((c) => c.name.toLowerCase().contains(words)).toList()
        ..sort(sort.compare);
      return [for (final c in found) _summary(c, contents)];
    });
  }

  @override
  Stream<CollectionSummary?> watch(String id) => _db.live({_db.collections, _db.stamps}, () async {
        final c = await _read(id);
        return c == null ? null : _summary(c, await _contents());
      });

  @override
  Future<Collection> create({
    required String name,
    String description = '',
    CoverStyle coverStyle = CoverStyle.classic,
    String? coverPhoto,
    int tint = 0,
  }) async {
    final now = _now();
    final c = Collection(
      id: _uuid.v4(),
      name: cleanAlbumName(name),
      description: description.trim(),
      coverStyle: coverStyle,
      coverPhoto: coverPhoto,
      tint: tint,
      createdAt: now,
      updatedAt: now,
    );
    await _db.into(_db.collections).insert(_collectionRow(c));
    return c;
  }

  @override
  Future<void> update(Collection collection) async {
    final name = cleanAlbumName(collection.name), description = collection.description.trim();
    await _db.transaction(() async {
      final old = await _read(collection.id);
      if (old == null) return;
      await _db.update(_db.collections).replace(_collectionRow(collection.copyWith(
            name: name,
            description: description,
            updatedAt: name == old.name && description == old.description ? old.updatedAt : _now(),
          )));
    });
  }

  @override
  Future<void> delete(String id) => (_db.delete(_db.collections)..where((c) => c.id.equals(id))).go();
}

typedef Library = ({List<Collection> collections, List<Stamp> stamps, int lastNumber});

/// The whole collection at once, for backups.
class DriftLibrary {
  DriftLibrary(this.db);

  final PostmarkDatabase db;

  /// All as it was at one moment.
  Future<Library> read() => db.transaction(() async => (
        collections: (await db.select(db.collections).get()).map(_collection).toList(),
        stamps: (await db.select(db.stamps).get()).map(_stamp).toList(),
        lastNumber: await DriftStampRepository(db)._nextNumber() - 1,
      ));

  /// Puts [library] in place of everything there is, or changes nothing if
  /// that fails. No number given out on this phone is used again. A draft
  /// stays, unless it changes a stamp that is gone.
  Future<void> replaceAll(Library library) => db.transaction(() async {
        final (:collections, :stamps, :lastNumber) = library;
        final used = await DriftStampRepository(db)._nextNumber() - 1;
        await db.delete(db.stamps).go();
        await db.delete(db.collections).go();
        await db.batch((b) => b
          ..insertAll(db.collections, collections.map(_collectionRow))
          ..insertAll(db.stamps, stamps.map(_stampRow)));
        final highest = [used, lastNumber, for (final s in stamps) s.number].reduce(max);
        await db.into(db.counters).insertOnConflictUpdate(Counter(name: _stampCounter, value: highest));
        await (db.delete(db.drafts)
              ..where((d) => d.editingStampId.isNotNull() & d.editingStampId.isNotInQuery(
                    db.selectOnly(db.stamps)..addColumns([db.stamps.id]),
                  )))
            .go();
      });
}

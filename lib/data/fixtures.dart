import 'dart:async';
import 'dart:math';

import 'package:intl/intl.dart';

import '../stamp/stamp_design.dart';
import 'models.dart';
import 'repositories.dart';

/// Stamps and albums held in memory, until Phase 2 adds the database.
class MemoryData {
  MemoryData.empty();

  /// The albums of the My Collections mockup, with three unsorted stamps.
  factory MemoryData.sample() => MemoryData.empty().._seed();

  final _stamps = <String, Stamp>{};
  final _collections = <String, Collection>{};
  final _changes = StreamController<void>.broadcast(sync: true);
  final _random = Random();
  var _lastNumber = 0;
  var _lastTime = DateTime(0);

  late final StampRepository stamps = _MemoryStamps(this);
  late final CollectionRepository collections = _MemoryCollections(this);

  Stream<T> _watch<T>(T Function() read) => Stream.multi((out) {
        out.add(read());
        final sub = _changes.stream.listen((_) => out.add(read()));
        out.onCancel = sub.cancel;
      });

  /// Always later than the last one, so "most recent" is never a tie.
  DateTime _now() {
    final now = DateTime.now();
    return _lastTime = now.isAfter(_lastTime) ? now : _lastTime.add(const Duration(microseconds: 1));
  }

  String _id() => [for (var i = 0; i < 4; i++) _random.nextInt(1 << 32).toRadixString(16).padLeft(8, '0')].join();

  void _touch(String? collectionId) {
    if (_collections[collectionId] case final c?) _collections[c.id] = c.copyWith(updatedAt: _now());
  }

  List<Stamp> _in(String? collectionId, StampSort sort) {
    final found = _stamps.values.where((s) => s.collectionId == collectionId).toList();
    int newest(Stamp a, Stamp b) {
      final byDate = b.date.compareTo(a.date);
      return byDate != 0 ? byDate : b.number.compareTo(a.number);
    }

    return found
      ..sort(switch (sort) {
        StampSort.newest => newest,
        StampSort.oldest => (a, b) => newest(b, a),
        StampSort.name => (a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()),
      });
  }

  CollectionSummary _summary(Collection c) {
    final all = _in(c.id, StampSort.newest);
    return CollectionSummary(collection: c, stampCount: all.length, latest: all.take(2).toList());
  }

  void _seed() {
    final today = DateTime.now();
    final albums = [
      ('My Travels', 14, 2, 3, true, DateTime(2026, 10, 14), [0, 1, 2, 3, 4, 5]),
      ('Family Moments', 9, 5, 2, false, DateTime(2019, 8, 21), [6, 3, 0, 1, 4, 5]),
      ('Nature Journal', 11, 7, 4, true, DateTime(2008, 7, 12), [7, 8, 5, 3, 0, 1]),
      ('Little Memories', 7, 14, 5, false, DateTime(2014, 5, 18), [9, 5, 1, 4, 2, 0]),
      ('Special Days', 6, 21, 1, false, DateTime(2026, 6, 27), [10, 4, 3, 0, 1, 2]),
      ('Everyday Stories', 5, 30, 6, false, DateTime(2003, 3, 9), [11, 9, 4, 5, 2, 0]),
    ];
    // My Travels opens with the numbers and dates of the Collection Details mockup.
    const travelNumbers = [24, 21, 18, 15, 12, 9];
    final travelDates = [
      DateTime(2026, 10, 14), DateTime(2026, 10, 11), DateTime(2026, 10, 4), //
      DateTime(2026, 9, 28), DateTime(2026, 9, 19), DateTime(2026, 9, 9),
    ];
    final numbers = [for (var n = 55; n > 0; n--) if (!travelNumbers.contains(n)) n].iterator;

    void add(int sample, DateTime date, int? number, String? into) {
      final (name, photo, caption, location) = _samples[sample];
      if (number == null) numbers.moveNext();
      final id = _id();
      _stamps[id] = Stamp(
        id: id,
        number: number ?? numbers.current,
        name: name,
        date: date,
        location: location,
        collectionId: into,
        design: StampDesign(
          templateId: 'somewhere-beautiful',
          photoHash: 'assets/samples/$photo.jpg',
          caption: caption,
          dateMark: '${DateFormat('MMM yyyy').format(date).toUpperCase()} • POSTMARK',
        ),
        createdAt: date,
        updatedAt: date,
      );
    }

    for (final (tint, (name, count, daysAgo, order, favourite, newest, cycle)) in albums.indexed) {
      final id = _id();
      _collections[id] = Collection(
        id: id,
        name: name,
        tint: tint,
        favourite: favourite,
        createdAt: DateTime(2026, order),
        updatedAt: today.subtract(Duration(days: daysAgo)),
      );
      for (var i = 0; i < count; i++) {
        final travel = tint == 0 && i < travelNumbers.length;
        add(
          cycle[i % cycle.length],
          travel ? travelDates[i] : newest.subtract(Duration(days: 9 * i)),
          travel ? travelNumbers[i] : null,
          id,
        );
      }
    }
    for (final (i, sample) in [9, 3, 8].indexed) {
      add(sample, DateTime(2026, 10, 2 - i), null, null);
    }
    _lastNumber = 55;
  }
}

/// Name, photo, caption, location. The first six are from Collection Details.
const _samples = [
  ('Amalfi Steps', 'amalfi_steps', 'AMALFI COAST', 'Amalfi Coast, Italy'),
  ('Morning Espresso', 'cafe_table', 'ROMA · CAFE', 'Rome, Italy'),
  ('Alpine Mirror', 'mountain_lake', 'DOLOMITES', 'Dolomites, Italy'),
  ('Terrace Sunset', 'coastal_terrace', 'GOLDEN HOUR', 'Santorini, Greece'),
  ('Pastel Alley', 'pastel_street', 'OLD TOWN', 'Colmar, France'),
  ('Meadow Walk', 'meadow_trail', 'WILDFLOWERS', 'Provence, France'),
  ('Pier Laughter', 'friends_pier', 'DEAR SUMMER', 'Home'),
  ('Quiet Lake', 'mountain_lake', 'STILL WATER', 'Alpine Lakes'),
  ('Window Greens', 'eucalyptus', 'EUCALYPTUS', 'Alpine Village'),
  ('Garden Bouquet', 'floral_bouquet', 'LITTLE BLOOMS', 'May Garden'),
  ('Garden Dinner', 'garden_dinner', 'EVENING TOAST', 'Fest Garden'),
  ('Slow Morning', 'cafe_table', 'SUNDAY COFFEE', 'Daily Corner'),
];

String _stampName(String name) => name.trim().isEmpty ? 'Untitled Stamp' : name.trim();

String _albumName(String name) =>
    name.trim().isEmpty ? throw ArgumentError.value(name, 'name', 'must not be blank') : name.trim();

class _MemoryStamps implements StampRepository {
  _MemoryStamps(this._data);

  final MemoryData _data;

  @override
  Stream<List<Stamp>> watchIn(String? collectionId, {StampSort sort = StampSort.newest}) =>
      _data._watch(() => _data._in(collectionId, sort));

  @override
  Stream<Stamp?> watch(String id) => _data._watch(() => _data._stamps[id]);

  @override
  Stream<int> watchCount() => _data._watch(() => _data._stamps.length);

  @override
  Future<Stamp> create({
    required String name,
    required DateTime date,
    String location = '',
    String? collectionId,
    required StampDesign design,
  }) async {
    final now = _data._now();
    final stamp = Stamp(
      id: _data._id(),
      number: ++_data._lastNumber,
      name: _stampName(name),
      date: date,
      location: location.trim(),
      collectionId: collectionId,
      design: design,
      createdAt: now,
      updatedAt: now,
    );
    _data
      .._stamps[stamp.id] = stamp
      .._touch(collectionId)
      .._changes.add(null);
    return stamp;
  }

  @override
  Future<void> update(Stamp stamp) async {
    final old = _data._stamps[stamp.id];
    if (old == null) return;
    _data._stamps[stamp.id] = stamp.copyWith(
      name: _stampName(stamp.name),
      location: stamp.location.trim(),
      updatedAt: _data._now(),
    );
    if (old.collectionId != stamp.collectionId) {
      _data
        .._touch(old.collectionId)
        .._touch(stamp.collectionId);
    }
    _data._changes.add(null);
  }

  @override
  Future<Stamp> duplicate(String id, {required String name}) {
    final s = _data._stamps[id]!;
    return create(
      name: name,
      date: s.date,
      location: s.location,
      collectionId: s.collectionId,
      design: s.design,
    );
  }

  @override
  Future<void> move(String id, String? collectionId) async {
    if (_data._stamps[id] case final s?) await update(s.copyWith(collectionId: () => collectionId));
  }

  @override
  Future<void> delete(String id) async {
    _data._stamps.remove(id);
    _data._changes.add(null);
  }
}

class _MemoryCollections implements CollectionRepository {
  _MemoryCollections(this._data);

  final MemoryData _data;

  @override
  Stream<List<CollectionSummary>> watchAll({CollectionSort sort = CollectionSort.recent, String query = ''}) {
    final words = query.trim().toLowerCase();
    return _data._watch(() {
      final found = _data._collections.values.where((c) => c.name.toLowerCase().contains(words)).toList()
        ..sort(switch (sort) {
          CollectionSort.recent => (a, b) => b.updatedAt.compareTo(a.updatedAt),
          CollectionSort.newest => (a, b) => b.createdAt.compareTo(a.createdAt),
          CollectionSort.alphabetical => (a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()),
        });
      return found.map(_data._summary).toList();
    });
  }

  @override
  Stream<CollectionSummary?> watch(String id) => _data._watch(() {
        final c = _data._collections[id];
        return c == null ? null : _data._summary(c);
      });

  @override
  Future<Collection> create({
    required String name,
    String description = '',
    CoverStyle coverStyle = CoverStyle.classic,
    String? coverPhoto,
    int tint = 0,
  }) async {
    final now = _data._now();
    final c = Collection(
      id: _data._id(),
      name: _albumName(name),
      description: description.trim(),
      coverStyle: coverStyle,
      coverPhoto: coverPhoto,
      tint: tint,
      createdAt: now,
      updatedAt: now,
    );
    _data._collections[c.id] = c;
    _data._changes.add(null);
    return c;
  }

  @override
  Future<void> update(Collection collection) async {
    final old = _data._collections[collection.id];
    if (old == null) return;
    final name = _albumName(collection.name), description = collection.description.trim();
    _data._collections[collection.id] = collection.copyWith(
      name: name,
      description: description,
      updatedAt: name == old.name && description == old.description ? old.updatedAt : _data._now(),
    );
    _data._changes.add(null);
  }

  @override
  Future<void> delete(String id) async {
    _data._collections.remove(id);
    _data._stamps.updateAll((_, s) => s.collectionId == id ? s.copyWith(collectionId: () => null) : s);
    _data._changes.add(null);
  }
}

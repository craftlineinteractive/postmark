import 'dart:convert';

import 'package:flutter/foundation.dart';

import '../data/database.dart';
import '../data/models.dart';
import '../stamp/stamp_design.dart';

/// The backup comes from a newer Postmark.
class BackupTooNew implements Exception {
  const BackupTooNew();
}

/// The backup cannot be read, or something in it is missing or wrong.
class BackupDamaged implements Exception {
  const BackupDamaged(this.reason);

  final Object reason;

  @override
  String toString() => 'BackupDamaged: $reason';
}

/// A photo that came with the app, which every phone has.
bool isBundledPhoto(String photo) => photo.startsWith('assets/');

/// The index of one backup: everything but the photos themselves.
@immutable
class BackupManifest {
  const BackupManifest({
    required this.id,
    required this.createdAt,
    required this.bytes,
    required this.lastNumber,
    required this.collections,
    required this.stamps,
    required this.favouriteTemplates,
    required this.media,
  });

  /// Throws [BackupTooNew] or [BackupDamaged].
  factory BackupManifest.decode(List<int> bytes) {
    try {
      final json = jsonDecode(utf8.decode(bytes)) as Map<String, dynamic>;
      if ((json['version'] as int) > currentVersion) throw const BackupTooNew();
      List<T> list<T>(String key, T Function(Map<String, dynamic> json) read) =>
          [for (final item in json[key] as List) read(item as Map<String, dynamic>)];
      final manifest = BackupManifest(
        id: json['id'] as String,
        createdAt: _time(json['createdAt']),
        bytes: json['bytes'] as int,
        lastNumber: json['lastNumber'] as int,
        collections: list('collections', _collection),
        stamps: list('stamps', _stamp),
        favouriteTemplates: {...(json['favouriteTemplates'] as List).cast<String>()},
        media: {...(json['media'] as List).cast<String>()},
      );
      manifest._check();
      return manifest;
    } on BackupTooNew {
      rethrow;
    } on BackupDamaged {
      rethrow;
    } catch (e) {
      throw BackupDamaged(e);
    }
  }

  static const currentVersion = 1;
  static final _hash = RegExp(r'^[0-9a-f]{64}$');

  final String id;
  final DateTime createdAt;

  /// Of the photos.
  final int bytes;

  /// The last stamp number given out, also to a stamp since deleted.
  final int lastNumber;
  final List<Collection> collections;
  final List<Stamp> stamps;
  final Set<String> favouriteTemplates;

  /// Hashes of the photos the stamps and covers use.
  final Set<String> media;

  /// The names become file names, so nothing but a hash will do.
  void _check() {
    if (media.where((m) => !_hash.hasMatch(m)).firstOrNull case final bad?) throw BackupDamaged('photo name $bad');
    for (final photo in photosOf(collections, stamps)) {
      if (!media.contains(photo)) throw BackupDamaged('photo $photo is not listed');
    }
    final albums = {for (final c in collections) c.id};
    for (final s in stamps) {
      if (s.collectionId != null && !albums.contains(s.collectionId)) throw BackupDamaged('album of ${s.id}');
    }
  }

  /// The user's own photos in use.
  static Set<String> photosOf(List<Collection> collections, List<Stamp> stamps) => {
        for (final c in collections) ?c.coverPhoto,
        for (final s in stamps) ?s.design.photoHash,
      }..removeWhere(isBundledPhoto);

  List<int> encode() => utf8.encode(jsonEncode({
        'version': currentVersion,
        'id': id,
        'createdAt': _micros(createdAt),
        'bytes': bytes,
        'lastNumber': lastNumber,
        'collections': [
          for (final c in collections)
            {
              'id': c.id,
              'name': c.name,
              'description': c.description,
              'coverStyle': c.coverStyle.name,
              'coverPhoto': c.coverPhoto,
              'tint': c.tint,
              'favourite': c.favourite,
              'createdAt': _micros(c.createdAt),
              'updatedAt': _micros(c.updatedAt),
            },
        ],
        'stamps': [
          for (final s in stamps)
            {
              'id': s.id,
              'number': s.number,
              'name': s.name,
              'date': const DayConverter().toSql(s.date),
              'location': s.location,
              'collectionId': s.collectionId,
              'favourite': s.favourite,
              'design': s.design.toJson(),
              'createdAt': _micros(s.createdAt),
              'updatedAt': _micros(s.updatedAt),
            },
        ],
        'favouriteTemplates': [...favouriteTemplates],
        'media': [...media],
      }));

  static int _micros(DateTime time) => time.microsecondsSinceEpoch;
  static DateTime _time(Object? micros) => DateTime.fromMicrosecondsSinceEpoch(micros! as int);

  static Collection _collection(Map<String, dynamic> json) => Collection(
        id: json['id'] as String,
        name: json['name'] as String,
        description: json['description'] as String,
        coverStyle: CoverStyle.values.asNameMap()[json['coverStyle']] ?? CoverStyle.classic,
        coverPhoto: json['coverPhoto'] as String?,
        tint: json['tint'] as int,
        favourite: json['favourite'] as bool,
        createdAt: _time(json['createdAt']),
        updatedAt: _time(json['updatedAt']),
      );

  static Stamp _stamp(Map<String, dynamic> json) => Stamp(
        id: json['id'] as String,
        number: json['number'] as int,
        name: json['name'] as String,
        date: const DayConverter().fromSql(json['date'] as String),
        location: json['location'] as String,
        collectionId: json['collectionId'] as String?,
        favourite: json['favourite'] as bool,
        design: StampDesign.fromJson(json['design'] as Map<String, dynamic>),
        createdAt: _time(json['createdAt']),
        updatedAt: _time(json['updatedAt']),
      );
}

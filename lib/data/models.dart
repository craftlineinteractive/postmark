import 'package:flutter/foundation.dart';

import '../l10n/app_localizations.dart';
import '../stamp/stamp_design.dart';

enum CoverStyle { classic, travel, minimal, floral, artistic, vintage }

@immutable
class Stamp {
  const Stamp({
    required this.id,
    required this.number,
    required this.name,
    required this.date,
    this.location = '',
    this.collectionId,
    this.favourite = false,
    required this.design,
    required this.createdAt,
    required this.updatedAt,
  });

  final String id;

  /// Given once, never changed and never used again.
  final int number;
  final String name;
  final DateTime date;
  final String location;

  /// Null means Unsorted.
  final String? collectionId;
  final bool favourite;
  final StampDesign design;
  final DateTime createdAt, updatedAt;

  Stamp copyWith({
    String? name,
    DateTime? date,
    String? location,
    String? Function()? collectionId,
    bool? favourite,
    StampDesign? design,
    DateTime? updatedAt,
  }) =>
      Stamp(
        id: id,
        number: number,
        name: name ?? this.name,
        date: date ?? this.date,
        location: location ?? this.location,
        collectionId: collectionId == null ? this.collectionId : collectionId(),
        favourite: favourite ?? this.favourite,
        design: design ?? this.design,
        createdAt: createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
}

@immutable
class Collection {
  const Collection({
    required this.id,
    required this.name,
    this.description = '',
    this.coverStyle = CoverStyle.classic,
    this.coverPhoto,
    this.tint = 0,
    this.favourite = false,
    required this.createdAt,
    required this.updatedAt,
  });

  final String id, name, description;
  final CoverStyle coverStyle;
  final String? coverPhoto;

  /// Index into the album card backgrounds.
  final int tint;
  final bool favourite;
  final DateTime createdAt, updatedAt;

  Collection copyWith({
    String? name,
    String? description,
    CoverStyle? coverStyle,
    String? Function()? coverPhoto,
    int? tint,
    bool? favourite,
    DateTime? updatedAt,
  }) =>
      Collection(
        id: id,
        name: name ?? this.name,
        description: description ?? this.description,
        coverStyle: coverStyle ?? this.coverStyle,
        coverPhoto: coverPhoto == null ? this.coverPhoto : coverPhoto(),
        tint: tint ?? this.tint,
        favourite: favourite ?? this.favourite,
        createdAt: createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
}

/// An album with what its card shows.
@immutable
class CollectionSummary {
  const CollectionSummary({required this.collection, required this.stampCount, required this.latest});

  final Collection collection;
  final int stampCount;

  /// The newest stamps, at most two.
  final List<Stamp> latest;

  /// "AMALFI · 26": where and when the newest stamp is from.
  String tag(AppLocalizations l) {
    final newest = latest.firstOrNull;
    String year(DateTime d) => (d.year % 100).toString().padLeft(2, '0');
    if (newest == null) return l.twoParts(l.newAlbumTag, year(collection.createdAt));
    final word = _firstWord(newest.location) ?? _firstWord(collection.name) ?? l.albumTagFallback;
    return l.twoParts(word, year(newest.date));
  }

  static String? _firstWord(String text) {
    final word = text.split(RegExp(r'[\s,;:·•/]+')).where((w) => w.isNotEmpty).firstOrNull;
    return word == null ? null : String.fromCharCodes(word.toUpperCase().runes.take(8));
  }
}

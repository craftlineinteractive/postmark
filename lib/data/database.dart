import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:path_provider/path_provider.dart';

import 'models.dart';

part 'database.g.dart';

/// Kept to the microsecond, so "most recent" is never a tie.
class InstantConverter extends TypeConverter<DateTime, int> {
  const InstantConverter();

  @override
  DateTime fromSql(int fromDb) => DateTime.fromMicrosecondsSinceEpoch(fromDb);
  @override
  int toSql(DateTime value) => value.microsecondsSinceEpoch;
}

/// A day on the calendar, the same one in every time zone: 2026-10-14.
class DayConverter extends TypeConverter<DateTime, String> {
  const DayConverter();

  @override
  DateTime fromSql(String fromDb) => DateTime.parse(fromDb);
  @override
  String toSql(DateTime value) =>
      '${'${value.year}'.padLeft(4, '0')}-${'${value.month}'.padLeft(2, '0')}-${'${value.day}'.padLeft(2, '0')}';
}

@DataClassName('CollectionRow')
class Collections extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get description => text()();
  TextColumn get coverStyle => textEnum<CoverStyle>()();
  TextColumn get coverPhoto => text().nullable()();
  IntColumn get tint => integer()();
  BoolColumn get favourite => boolean()();
  IntColumn get createdAt => integer().map(const InstantConverter())();
  IntColumn get updatedAt => integer().map(const InstantConverter())();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('StampRow')
@TableIndex(name: 'stamps_by_album', columns: {#collectionId, #date})
class Stamps extends Table {
  TextColumn get id => text()();
  IntColumn get number => integer().unique()();
  TextColumn get name => text()();
  TextColumn get date => text().map(const DayConverter())();
  TextColumn get location => text()();
  TextColumn get collectionId => text().nullable().references(Collections, #id, onDelete: KeyAction.setNull)();
  BoolColumn get favourite => boolean()();
  TextColumn get designJson => text()();
  IntColumn get createdAt => integer().map(const InstantConverter())();
  IntColumn get updatedAt => integer().map(const InstantConverter())();

  @override
  Set<Column> get primaryKey => {id};
}

/// The stamp being made. There is one at most, with the id "active".
@DataClassName('DraftRow')
class Drafts extends Table {
  TextColumn get id => text()();
  TextColumn get designJson => text()();
  TextColumn get step => text()();
  TextColumn get editingStampId => text().nullable()();
  IntColumn get takenAt => integer().map(const InstantConverter())();
  IntColumn get updatedAt => integer().map(const InstantConverter())();

  /// What was filled in on Save Stamp, as JSON. Since version 2.
  TextColumn get form => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

/// The last stamp number given out, so that none is used twice.
class Counters extends Table {
  TextColumn get name => text()();
  IntColumn get value => integer()();

  @override
  Set<Column> get primaryKey => {name};
}

@DriftDatabase(tables: [Collections, Stamps, Drafts, Counters])
class PostmarkDatabase extends _$PostmarkDatabase {
  PostmarkDatabase([QueryExecutor? executor]) : super(executor ?? _onDevice());

  static QueryExecutor _onDevice() => driftDatabase(
        name: 'postmark',
        native: const DriftNativeOptions(databaseDirectory: getApplicationSupportDirectory),
      );

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onUpgrade: (m, from, _) async {
          if (from < 2) await m.addColumn(drafts, drafts.form);
        },
        beforeOpen: (_) => customStatement('PRAGMA foreign_keys = ON'),
      );

  /// The size of the database file.
  Future<int> bytesUsed() async {
    final row = await customSelect(
      'SELECT page_count * page_size AS bytes FROM pragma_page_count, pragma_page_size',
    ).getSingle();
    return row.read<int>('bytes');
  }
}

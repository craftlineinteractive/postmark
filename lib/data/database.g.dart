// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $CollectionsTable extends Collections
    with TableInfo<$CollectionsTable, CollectionRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CollectionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<CoverStyle, String> coverStyle =
      GeneratedColumn<String>(
        'cover_style',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<CoverStyle>($CollectionsTable.$convertercoverStyle);
  static const VerificationMeta _coverPhotoMeta = const VerificationMeta(
    'coverPhoto',
  );
  @override
  late final GeneratedColumn<String> coverPhoto = GeneratedColumn<String>(
    'cover_photo',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _tintMeta = const VerificationMeta('tint');
  @override
  late final GeneratedColumn<int> tint = GeneratedColumn<int>(
    'tint',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _favouriteMeta = const VerificationMeta(
    'favourite',
  );
  @override
  late final GeneratedColumn<bool> favourite = GeneratedColumn<bool>(
    'favourite',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("favourite" IN (0, 1))',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, int> createdAt =
      GeneratedColumn<int>(
        'created_at',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($CollectionsTable.$convertercreatedAt);
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, int> updatedAt =
      GeneratedColumn<int>(
        'updated_at',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($CollectionsTable.$converterupdatedAt);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    description,
    coverStyle,
    coverPhoto,
    tint,
    favourite,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'collections';
  @override
  VerificationContext validateIntegrity(
    Insertable<CollectionRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('cover_photo')) {
      context.handle(
        _coverPhotoMeta,
        coverPhoto.isAcceptableOrUnknown(data['cover_photo']!, _coverPhotoMeta),
      );
    }
    if (data.containsKey('tint')) {
      context.handle(
        _tintMeta,
        tint.isAcceptableOrUnknown(data['tint']!, _tintMeta),
      );
    } else if (isInserting) {
      context.missing(_tintMeta);
    }
    if (data.containsKey('favourite')) {
      context.handle(
        _favouriteMeta,
        favourite.isAcceptableOrUnknown(data['favourite']!, _favouriteMeta),
      );
    } else if (isInserting) {
      context.missing(_favouriteMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CollectionRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CollectionRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      coverStyle: $CollectionsTable.$convertercoverStyle.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}cover_style'],
        )!,
      ),
      coverPhoto: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cover_photo'],
      ),
      tint: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}tint'],
      )!,
      favourite: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}favourite'],
      )!,
      createdAt: $CollectionsTable.$convertercreatedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}created_at'],
        )!,
      ),
      updatedAt: $CollectionsTable.$converterupdatedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}updated_at'],
        )!,
      ),
    );
  }

  @override
  $CollectionsTable createAlias(String alias) {
    return $CollectionsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<CoverStyle, String, String> $convertercoverStyle =
      const EnumNameConverter<CoverStyle>(CoverStyle.values);
  static TypeConverter<DateTime, int> $convertercreatedAt =
      const InstantConverter();
  static TypeConverter<DateTime, int> $converterupdatedAt =
      const InstantConverter();
}

class CollectionRow extends DataClass implements Insertable<CollectionRow> {
  final String id;
  final String name;
  final String description;
  final CoverStyle coverStyle;
  final String? coverPhoto;
  final int tint;
  final bool favourite;
  final DateTime createdAt;
  final DateTime updatedAt;
  const CollectionRow({
    required this.id,
    required this.name,
    required this.description,
    required this.coverStyle,
    this.coverPhoto,
    required this.tint,
    required this.favourite,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['description'] = Variable<String>(description);
    {
      map['cover_style'] = Variable<String>(
        $CollectionsTable.$convertercoverStyle.toSql(coverStyle),
      );
    }
    if (!nullToAbsent || coverPhoto != null) {
      map['cover_photo'] = Variable<String>(coverPhoto);
    }
    map['tint'] = Variable<int>(tint);
    map['favourite'] = Variable<bool>(favourite);
    {
      map['created_at'] = Variable<int>(
        $CollectionsTable.$convertercreatedAt.toSql(createdAt),
      );
    }
    {
      map['updated_at'] = Variable<int>(
        $CollectionsTable.$converterupdatedAt.toSql(updatedAt),
      );
    }
    return map;
  }

  CollectionsCompanion toCompanion(bool nullToAbsent) {
    return CollectionsCompanion(
      id: Value(id),
      name: Value(name),
      description: Value(description),
      coverStyle: Value(coverStyle),
      coverPhoto: coverPhoto == null && nullToAbsent
          ? const Value.absent()
          : Value(coverPhoto),
      tint: Value(tint),
      favourite: Value(favourite),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory CollectionRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CollectionRow(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      description: serializer.fromJson<String>(json['description']),
      coverStyle: $CollectionsTable.$convertercoverStyle.fromJson(
        serializer.fromJson<String>(json['coverStyle']),
      ),
      coverPhoto: serializer.fromJson<String?>(json['coverPhoto']),
      tint: serializer.fromJson<int>(json['tint']),
      favourite: serializer.fromJson<bool>(json['favourite']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'description': serializer.toJson<String>(description),
      'coverStyle': serializer.toJson<String>(
        $CollectionsTable.$convertercoverStyle.toJson(coverStyle),
      ),
      'coverPhoto': serializer.toJson<String?>(coverPhoto),
      'tint': serializer.toJson<int>(tint),
      'favourite': serializer.toJson<bool>(favourite),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  CollectionRow copyWith({
    String? id,
    String? name,
    String? description,
    CoverStyle? coverStyle,
    Value<String?> coverPhoto = const Value.absent(),
    int? tint,
    bool? favourite,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => CollectionRow(
    id: id ?? this.id,
    name: name ?? this.name,
    description: description ?? this.description,
    coverStyle: coverStyle ?? this.coverStyle,
    coverPhoto: coverPhoto.present ? coverPhoto.value : this.coverPhoto,
    tint: tint ?? this.tint,
    favourite: favourite ?? this.favourite,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  CollectionRow copyWithCompanion(CollectionsCompanion data) {
    return CollectionRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      description: data.description.present
          ? data.description.value
          : this.description,
      coverStyle: data.coverStyle.present
          ? data.coverStyle.value
          : this.coverStyle,
      coverPhoto: data.coverPhoto.present
          ? data.coverPhoto.value
          : this.coverPhoto,
      tint: data.tint.present ? data.tint.value : this.tint,
      favourite: data.favourite.present ? data.favourite.value : this.favourite,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CollectionRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('coverStyle: $coverStyle, ')
          ..write('coverPhoto: $coverPhoto, ')
          ..write('tint: $tint, ')
          ..write('favourite: $favourite, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    description,
    coverStyle,
    coverPhoto,
    tint,
    favourite,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CollectionRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.description == this.description &&
          other.coverStyle == this.coverStyle &&
          other.coverPhoto == this.coverPhoto &&
          other.tint == this.tint &&
          other.favourite == this.favourite &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class CollectionsCompanion extends UpdateCompanion<CollectionRow> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> description;
  final Value<CoverStyle> coverStyle;
  final Value<String?> coverPhoto;
  final Value<int> tint;
  final Value<bool> favourite;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const CollectionsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.description = const Value.absent(),
    this.coverStyle = const Value.absent(),
    this.coverPhoto = const Value.absent(),
    this.tint = const Value.absent(),
    this.favourite = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CollectionsCompanion.insert({
    required String id,
    required String name,
    required String description,
    required CoverStyle coverStyle,
    this.coverPhoto = const Value.absent(),
    required int tint,
    required bool favourite,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       description = Value(description),
       coverStyle = Value(coverStyle),
       tint = Value(tint),
       favourite = Value(favourite),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<CollectionRow> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? description,
    Expression<String>? coverStyle,
    Expression<String>? coverPhoto,
    Expression<int>? tint,
    Expression<bool>? favourite,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (description != null) 'description': description,
      if (coverStyle != null) 'cover_style': coverStyle,
      if (coverPhoto != null) 'cover_photo': coverPhoto,
      if (tint != null) 'tint': tint,
      if (favourite != null) 'favourite': favourite,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CollectionsCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? description,
    Value<CoverStyle>? coverStyle,
    Value<String?>? coverPhoto,
    Value<int>? tint,
    Value<bool>? favourite,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return CollectionsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      coverStyle: coverStyle ?? this.coverStyle,
      coverPhoto: coverPhoto ?? this.coverPhoto,
      tint: tint ?? this.tint,
      favourite: favourite ?? this.favourite,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (coverStyle.present) {
      map['cover_style'] = Variable<String>(
        $CollectionsTable.$convertercoverStyle.toSql(coverStyle.value),
      );
    }
    if (coverPhoto.present) {
      map['cover_photo'] = Variable<String>(coverPhoto.value);
    }
    if (tint.present) {
      map['tint'] = Variable<int>(tint.value);
    }
    if (favourite.present) {
      map['favourite'] = Variable<bool>(favourite.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(
        $CollectionsTable.$convertercreatedAt.toSql(createdAt.value),
      );
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(
        $CollectionsTable.$converterupdatedAt.toSql(updatedAt.value),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CollectionsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('coverStyle: $coverStyle, ')
          ..write('coverPhoto: $coverPhoto, ')
          ..write('tint: $tint, ')
          ..write('favourite: $favourite, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $StampsTable extends Stamps with TableInfo<$StampsTable, StampRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StampsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _numberMeta = const VerificationMeta('number');
  @override
  late final GeneratedColumn<int> number = GeneratedColumn<int>(
    'number',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String> date =
      GeneratedColumn<String>(
        'date',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($StampsTable.$converterdate);
  static const VerificationMeta _locationMeta = const VerificationMeta(
    'location',
  );
  @override
  late final GeneratedColumn<String> location = GeneratedColumn<String>(
    'location',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _collectionIdMeta = const VerificationMeta(
    'collectionId',
  );
  @override
  late final GeneratedColumn<String> collectionId = GeneratedColumn<String>(
    'collection_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES collections (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _favouriteMeta = const VerificationMeta(
    'favourite',
  );
  @override
  late final GeneratedColumn<bool> favourite = GeneratedColumn<bool>(
    'favourite',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("favourite" IN (0, 1))',
    ),
  );
  static const VerificationMeta _designJsonMeta = const VerificationMeta(
    'designJson',
  );
  @override
  late final GeneratedColumn<String> designJson = GeneratedColumn<String>(
    'design_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, int> createdAt =
      GeneratedColumn<int>(
        'created_at',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($StampsTable.$convertercreatedAt);
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, int> updatedAt =
      GeneratedColumn<int>(
        'updated_at',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($StampsTable.$converterupdatedAt);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    number,
    name,
    date,
    location,
    collectionId,
    favourite,
    designJson,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'stamps';
  @override
  VerificationContext validateIntegrity(
    Insertable<StampRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('number')) {
      context.handle(
        _numberMeta,
        number.isAcceptableOrUnknown(data['number']!, _numberMeta),
      );
    } else if (isInserting) {
      context.missing(_numberMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('location')) {
      context.handle(
        _locationMeta,
        location.isAcceptableOrUnknown(data['location']!, _locationMeta),
      );
    } else if (isInserting) {
      context.missing(_locationMeta);
    }
    if (data.containsKey('collection_id')) {
      context.handle(
        _collectionIdMeta,
        collectionId.isAcceptableOrUnknown(
          data['collection_id']!,
          _collectionIdMeta,
        ),
      );
    }
    if (data.containsKey('favourite')) {
      context.handle(
        _favouriteMeta,
        favourite.isAcceptableOrUnknown(data['favourite']!, _favouriteMeta),
      );
    } else if (isInserting) {
      context.missing(_favouriteMeta);
    }
    if (data.containsKey('design_json')) {
      context.handle(
        _designJsonMeta,
        designJson.isAcceptableOrUnknown(data['design_json']!, _designJsonMeta),
      );
    } else if (isInserting) {
      context.missing(_designJsonMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  StampRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StampRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      number: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}number'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      date: $StampsTable.$converterdate.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}date'],
        )!,
      ),
      location: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}location'],
      )!,
      collectionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}collection_id'],
      ),
      favourite: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}favourite'],
      )!,
      designJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}design_json'],
      )!,
      createdAt: $StampsTable.$convertercreatedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}created_at'],
        )!,
      ),
      updatedAt: $StampsTable.$converterupdatedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}updated_at'],
        )!,
      ),
    );
  }

  @override
  $StampsTable createAlias(String alias) {
    return $StampsTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, String> $converterdate = const DayConverter();
  static TypeConverter<DateTime, int> $convertercreatedAt =
      const InstantConverter();
  static TypeConverter<DateTime, int> $converterupdatedAt =
      const InstantConverter();
}

class StampRow extends DataClass implements Insertable<StampRow> {
  final String id;
  final int number;
  final String name;
  final DateTime date;
  final String location;
  final String? collectionId;
  final bool favourite;
  final String designJson;
  final DateTime createdAt;
  final DateTime updatedAt;
  const StampRow({
    required this.id,
    required this.number,
    required this.name,
    required this.date,
    required this.location,
    this.collectionId,
    required this.favourite,
    required this.designJson,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['number'] = Variable<int>(number);
    map['name'] = Variable<String>(name);
    {
      map['date'] = Variable<String>($StampsTable.$converterdate.toSql(date));
    }
    map['location'] = Variable<String>(location);
    if (!nullToAbsent || collectionId != null) {
      map['collection_id'] = Variable<String>(collectionId);
    }
    map['favourite'] = Variable<bool>(favourite);
    map['design_json'] = Variable<String>(designJson);
    {
      map['created_at'] = Variable<int>(
        $StampsTable.$convertercreatedAt.toSql(createdAt),
      );
    }
    {
      map['updated_at'] = Variable<int>(
        $StampsTable.$converterupdatedAt.toSql(updatedAt),
      );
    }
    return map;
  }

  StampsCompanion toCompanion(bool nullToAbsent) {
    return StampsCompanion(
      id: Value(id),
      number: Value(number),
      name: Value(name),
      date: Value(date),
      location: Value(location),
      collectionId: collectionId == null && nullToAbsent
          ? const Value.absent()
          : Value(collectionId),
      favourite: Value(favourite),
      designJson: Value(designJson),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory StampRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StampRow(
      id: serializer.fromJson<String>(json['id']),
      number: serializer.fromJson<int>(json['number']),
      name: serializer.fromJson<String>(json['name']),
      date: serializer.fromJson<DateTime>(json['date']),
      location: serializer.fromJson<String>(json['location']),
      collectionId: serializer.fromJson<String?>(json['collectionId']),
      favourite: serializer.fromJson<bool>(json['favourite']),
      designJson: serializer.fromJson<String>(json['designJson']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'number': serializer.toJson<int>(number),
      'name': serializer.toJson<String>(name),
      'date': serializer.toJson<DateTime>(date),
      'location': serializer.toJson<String>(location),
      'collectionId': serializer.toJson<String?>(collectionId),
      'favourite': serializer.toJson<bool>(favourite),
      'designJson': serializer.toJson<String>(designJson),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  StampRow copyWith({
    String? id,
    int? number,
    String? name,
    DateTime? date,
    String? location,
    Value<String?> collectionId = const Value.absent(),
    bool? favourite,
    String? designJson,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => StampRow(
    id: id ?? this.id,
    number: number ?? this.number,
    name: name ?? this.name,
    date: date ?? this.date,
    location: location ?? this.location,
    collectionId: collectionId.present ? collectionId.value : this.collectionId,
    favourite: favourite ?? this.favourite,
    designJson: designJson ?? this.designJson,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  StampRow copyWithCompanion(StampsCompanion data) {
    return StampRow(
      id: data.id.present ? data.id.value : this.id,
      number: data.number.present ? data.number.value : this.number,
      name: data.name.present ? data.name.value : this.name,
      date: data.date.present ? data.date.value : this.date,
      location: data.location.present ? data.location.value : this.location,
      collectionId: data.collectionId.present
          ? data.collectionId.value
          : this.collectionId,
      favourite: data.favourite.present ? data.favourite.value : this.favourite,
      designJson: data.designJson.present
          ? data.designJson.value
          : this.designJson,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StampRow(')
          ..write('id: $id, ')
          ..write('number: $number, ')
          ..write('name: $name, ')
          ..write('date: $date, ')
          ..write('location: $location, ')
          ..write('collectionId: $collectionId, ')
          ..write('favourite: $favourite, ')
          ..write('designJson: $designJson, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    number,
    name,
    date,
    location,
    collectionId,
    favourite,
    designJson,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StampRow &&
          other.id == this.id &&
          other.number == this.number &&
          other.name == this.name &&
          other.date == this.date &&
          other.location == this.location &&
          other.collectionId == this.collectionId &&
          other.favourite == this.favourite &&
          other.designJson == this.designJson &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class StampsCompanion extends UpdateCompanion<StampRow> {
  final Value<String> id;
  final Value<int> number;
  final Value<String> name;
  final Value<DateTime> date;
  final Value<String> location;
  final Value<String?> collectionId;
  final Value<bool> favourite;
  final Value<String> designJson;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const StampsCompanion({
    this.id = const Value.absent(),
    this.number = const Value.absent(),
    this.name = const Value.absent(),
    this.date = const Value.absent(),
    this.location = const Value.absent(),
    this.collectionId = const Value.absent(),
    this.favourite = const Value.absent(),
    this.designJson = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  StampsCompanion.insert({
    required String id,
    required int number,
    required String name,
    required DateTime date,
    required String location,
    this.collectionId = const Value.absent(),
    required bool favourite,
    required String designJson,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       number = Value(number),
       name = Value(name),
       date = Value(date),
       location = Value(location),
       favourite = Value(favourite),
       designJson = Value(designJson),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<StampRow> custom({
    Expression<String>? id,
    Expression<int>? number,
    Expression<String>? name,
    Expression<String>? date,
    Expression<String>? location,
    Expression<String>? collectionId,
    Expression<bool>? favourite,
    Expression<String>? designJson,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (number != null) 'number': number,
      if (name != null) 'name': name,
      if (date != null) 'date': date,
      if (location != null) 'location': location,
      if (collectionId != null) 'collection_id': collectionId,
      if (favourite != null) 'favourite': favourite,
      if (designJson != null) 'design_json': designJson,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  StampsCompanion copyWith({
    Value<String>? id,
    Value<int>? number,
    Value<String>? name,
    Value<DateTime>? date,
    Value<String>? location,
    Value<String?>? collectionId,
    Value<bool>? favourite,
    Value<String>? designJson,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return StampsCompanion(
      id: id ?? this.id,
      number: number ?? this.number,
      name: name ?? this.name,
      date: date ?? this.date,
      location: location ?? this.location,
      collectionId: collectionId ?? this.collectionId,
      favourite: favourite ?? this.favourite,
      designJson: designJson ?? this.designJson,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (number.present) {
      map['number'] = Variable<int>(number.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (date.present) {
      map['date'] = Variable<String>(
        $StampsTable.$converterdate.toSql(date.value),
      );
    }
    if (location.present) {
      map['location'] = Variable<String>(location.value);
    }
    if (collectionId.present) {
      map['collection_id'] = Variable<String>(collectionId.value);
    }
    if (favourite.present) {
      map['favourite'] = Variable<bool>(favourite.value);
    }
    if (designJson.present) {
      map['design_json'] = Variable<String>(designJson.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(
        $StampsTable.$convertercreatedAt.toSql(createdAt.value),
      );
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(
        $StampsTable.$converterupdatedAt.toSql(updatedAt.value),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StampsCompanion(')
          ..write('id: $id, ')
          ..write('number: $number, ')
          ..write('name: $name, ')
          ..write('date: $date, ')
          ..write('location: $location, ')
          ..write('collectionId: $collectionId, ')
          ..write('favourite: $favourite, ')
          ..write('designJson: $designJson, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DraftsTable extends Drafts with TableInfo<$DraftsTable, DraftRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DraftsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _designJsonMeta = const VerificationMeta(
    'designJson',
  );
  @override
  late final GeneratedColumn<String> designJson = GeneratedColumn<String>(
    'design_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _stepMeta = const VerificationMeta('step');
  @override
  late final GeneratedColumn<String> step = GeneratedColumn<String>(
    'step',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _editingStampIdMeta = const VerificationMeta(
    'editingStampId',
  );
  @override
  late final GeneratedColumn<String> editingStampId = GeneratedColumn<String>(
    'editing_stamp_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, int> takenAt =
      GeneratedColumn<int>(
        'taken_at',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($DraftsTable.$convertertakenAt);
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, int> updatedAt =
      GeneratedColumn<int>(
        'updated_at',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($DraftsTable.$converterupdatedAt);
  static const VerificationMeta _formMeta = const VerificationMeta('form');
  @override
  late final GeneratedColumn<String> form = GeneratedColumn<String>(
    'form',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    designJson,
    step,
    editingStampId,
    takenAt,
    updatedAt,
    form,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'drafts';
  @override
  VerificationContext validateIntegrity(
    Insertable<DraftRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('design_json')) {
      context.handle(
        _designJsonMeta,
        designJson.isAcceptableOrUnknown(data['design_json']!, _designJsonMeta),
      );
    } else if (isInserting) {
      context.missing(_designJsonMeta);
    }
    if (data.containsKey('step')) {
      context.handle(
        _stepMeta,
        step.isAcceptableOrUnknown(data['step']!, _stepMeta),
      );
    } else if (isInserting) {
      context.missing(_stepMeta);
    }
    if (data.containsKey('editing_stamp_id')) {
      context.handle(
        _editingStampIdMeta,
        editingStampId.isAcceptableOrUnknown(
          data['editing_stamp_id']!,
          _editingStampIdMeta,
        ),
      );
    }
    if (data.containsKey('form')) {
      context.handle(
        _formMeta,
        form.isAcceptableOrUnknown(data['form']!, _formMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DraftRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DraftRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      designJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}design_json'],
      )!,
      step: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}step'],
      )!,
      editingStampId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}editing_stamp_id'],
      ),
      takenAt: $DraftsTable.$convertertakenAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}taken_at'],
        )!,
      ),
      updatedAt: $DraftsTable.$converterupdatedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}updated_at'],
        )!,
      ),
      form: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}form'],
      ),
    );
  }

  @override
  $DraftsTable createAlias(String alias) {
    return $DraftsTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, int> $convertertakenAt =
      const InstantConverter();
  static TypeConverter<DateTime, int> $converterupdatedAt =
      const InstantConverter();
}

class DraftRow extends DataClass implements Insertable<DraftRow> {
  final String id;
  final String designJson;
  final String step;
  final String? editingStampId;
  final DateTime takenAt;
  final DateTime updatedAt;

  /// What was filled in on Save Stamp, as JSON. Since version 2.
  final String? form;
  const DraftRow({
    required this.id,
    required this.designJson,
    required this.step,
    this.editingStampId,
    required this.takenAt,
    required this.updatedAt,
    this.form,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['design_json'] = Variable<String>(designJson);
    map['step'] = Variable<String>(step);
    if (!nullToAbsent || editingStampId != null) {
      map['editing_stamp_id'] = Variable<String>(editingStampId);
    }
    {
      map['taken_at'] = Variable<int>(
        $DraftsTable.$convertertakenAt.toSql(takenAt),
      );
    }
    {
      map['updated_at'] = Variable<int>(
        $DraftsTable.$converterupdatedAt.toSql(updatedAt),
      );
    }
    if (!nullToAbsent || form != null) {
      map['form'] = Variable<String>(form);
    }
    return map;
  }

  DraftsCompanion toCompanion(bool nullToAbsent) {
    return DraftsCompanion(
      id: Value(id),
      designJson: Value(designJson),
      step: Value(step),
      editingStampId: editingStampId == null && nullToAbsent
          ? const Value.absent()
          : Value(editingStampId),
      takenAt: Value(takenAt),
      updatedAt: Value(updatedAt),
      form: form == null && nullToAbsent ? const Value.absent() : Value(form),
    );
  }

  factory DraftRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DraftRow(
      id: serializer.fromJson<String>(json['id']),
      designJson: serializer.fromJson<String>(json['designJson']),
      step: serializer.fromJson<String>(json['step']),
      editingStampId: serializer.fromJson<String?>(json['editingStampId']),
      takenAt: serializer.fromJson<DateTime>(json['takenAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      form: serializer.fromJson<String?>(json['form']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'designJson': serializer.toJson<String>(designJson),
      'step': serializer.toJson<String>(step),
      'editingStampId': serializer.toJson<String?>(editingStampId),
      'takenAt': serializer.toJson<DateTime>(takenAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'form': serializer.toJson<String?>(form),
    };
  }

  DraftRow copyWith({
    String? id,
    String? designJson,
    String? step,
    Value<String?> editingStampId = const Value.absent(),
    DateTime? takenAt,
    DateTime? updatedAt,
    Value<String?> form = const Value.absent(),
  }) => DraftRow(
    id: id ?? this.id,
    designJson: designJson ?? this.designJson,
    step: step ?? this.step,
    editingStampId: editingStampId.present
        ? editingStampId.value
        : this.editingStampId,
    takenAt: takenAt ?? this.takenAt,
    updatedAt: updatedAt ?? this.updatedAt,
    form: form.present ? form.value : this.form,
  );
  DraftRow copyWithCompanion(DraftsCompanion data) {
    return DraftRow(
      id: data.id.present ? data.id.value : this.id,
      designJson: data.designJson.present
          ? data.designJson.value
          : this.designJson,
      step: data.step.present ? data.step.value : this.step,
      editingStampId: data.editingStampId.present
          ? data.editingStampId.value
          : this.editingStampId,
      takenAt: data.takenAt.present ? data.takenAt.value : this.takenAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      form: data.form.present ? data.form.value : this.form,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DraftRow(')
          ..write('id: $id, ')
          ..write('designJson: $designJson, ')
          ..write('step: $step, ')
          ..write('editingStampId: $editingStampId, ')
          ..write('takenAt: $takenAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('form: $form')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    designJson,
    step,
    editingStampId,
    takenAt,
    updatedAt,
    form,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DraftRow &&
          other.id == this.id &&
          other.designJson == this.designJson &&
          other.step == this.step &&
          other.editingStampId == this.editingStampId &&
          other.takenAt == this.takenAt &&
          other.updatedAt == this.updatedAt &&
          other.form == this.form);
}

class DraftsCompanion extends UpdateCompanion<DraftRow> {
  final Value<String> id;
  final Value<String> designJson;
  final Value<String> step;
  final Value<String?> editingStampId;
  final Value<DateTime> takenAt;
  final Value<DateTime> updatedAt;
  final Value<String?> form;
  final Value<int> rowid;
  const DraftsCompanion({
    this.id = const Value.absent(),
    this.designJson = const Value.absent(),
    this.step = const Value.absent(),
    this.editingStampId = const Value.absent(),
    this.takenAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.form = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DraftsCompanion.insert({
    required String id,
    required String designJson,
    required String step,
    this.editingStampId = const Value.absent(),
    required DateTime takenAt,
    required DateTime updatedAt,
    this.form = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       designJson = Value(designJson),
       step = Value(step),
       takenAt = Value(takenAt),
       updatedAt = Value(updatedAt);
  static Insertable<DraftRow> custom({
    Expression<String>? id,
    Expression<String>? designJson,
    Expression<String>? step,
    Expression<String>? editingStampId,
    Expression<int>? takenAt,
    Expression<int>? updatedAt,
    Expression<String>? form,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (designJson != null) 'design_json': designJson,
      if (step != null) 'step': step,
      if (editingStampId != null) 'editing_stamp_id': editingStampId,
      if (takenAt != null) 'taken_at': takenAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (form != null) 'form': form,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DraftsCompanion copyWith({
    Value<String>? id,
    Value<String>? designJson,
    Value<String>? step,
    Value<String?>? editingStampId,
    Value<DateTime>? takenAt,
    Value<DateTime>? updatedAt,
    Value<String?>? form,
    Value<int>? rowid,
  }) {
    return DraftsCompanion(
      id: id ?? this.id,
      designJson: designJson ?? this.designJson,
      step: step ?? this.step,
      editingStampId: editingStampId ?? this.editingStampId,
      takenAt: takenAt ?? this.takenAt,
      updatedAt: updatedAt ?? this.updatedAt,
      form: form ?? this.form,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (designJson.present) {
      map['design_json'] = Variable<String>(designJson.value);
    }
    if (step.present) {
      map['step'] = Variable<String>(step.value);
    }
    if (editingStampId.present) {
      map['editing_stamp_id'] = Variable<String>(editingStampId.value);
    }
    if (takenAt.present) {
      map['taken_at'] = Variable<int>(
        $DraftsTable.$convertertakenAt.toSql(takenAt.value),
      );
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(
        $DraftsTable.$converterupdatedAt.toSql(updatedAt.value),
      );
    }
    if (form.present) {
      map['form'] = Variable<String>(form.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DraftsCompanion(')
          ..write('id: $id, ')
          ..write('designJson: $designJson, ')
          ..write('step: $step, ')
          ..write('editingStampId: $editingStampId, ')
          ..write('takenAt: $takenAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('form: $form, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CountersTable extends Counters with TableInfo<$CountersTable, Counter> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CountersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<int> value = GeneratedColumn<int>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [name, value];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'counters';
  @override
  VerificationContext validateIntegrity(
    Insertable<Counter> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {name};
  @override
  Counter map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Counter(
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}value'],
      )!,
    );
  }

  @override
  $CountersTable createAlias(String alias) {
    return $CountersTable(attachedDatabase, alias);
  }
}

class Counter extends DataClass implements Insertable<Counter> {
  final String name;
  final int value;
  const Counter({required this.name, required this.value});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['name'] = Variable<String>(name);
    map['value'] = Variable<int>(value);
    return map;
  }

  CountersCompanion toCompanion(bool nullToAbsent) {
    return CountersCompanion(name: Value(name), value: Value(value));
  }

  factory Counter.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Counter(
      name: serializer.fromJson<String>(json['name']),
      value: serializer.fromJson<int>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'name': serializer.toJson<String>(name),
      'value': serializer.toJson<int>(value),
    };
  }

  Counter copyWith({String? name, int? value}) =>
      Counter(name: name ?? this.name, value: value ?? this.value);
  Counter copyWithCompanion(CountersCompanion data) {
    return Counter(
      name: data.name.present ? data.name.value : this.name,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Counter(')
          ..write('name: $name, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(name, value);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Counter &&
          other.name == this.name &&
          other.value == this.value);
}

class CountersCompanion extends UpdateCompanion<Counter> {
  final Value<String> name;
  final Value<int> value;
  final Value<int> rowid;
  const CountersCompanion({
    this.name = const Value.absent(),
    this.value = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CountersCompanion.insert({
    required String name,
    required int value,
    this.rowid = const Value.absent(),
  }) : name = Value(name),
       value = Value(value);
  static Insertable<Counter> custom({
    Expression<String>? name,
    Expression<int>? value,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (name != null) 'name': name,
      if (value != null) 'value': value,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CountersCompanion copyWith({
    Value<String>? name,
    Value<int>? value,
    Value<int>? rowid,
  }) {
    return CountersCompanion(
      name: name ?? this.name,
      value: value ?? this.value,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (value.present) {
      map['value'] = Variable<int>(value.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CountersCompanion(')
          ..write('name: $name, ')
          ..write('value: $value, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$PostmarkDatabase extends GeneratedDatabase {
  _$PostmarkDatabase(QueryExecutor e) : super(e);
  $PostmarkDatabaseManager get managers => $PostmarkDatabaseManager(this);
  late final $CollectionsTable collections = $CollectionsTable(this);
  late final $StampsTable stamps = $StampsTable(this);
  late final $DraftsTable drafts = $DraftsTable(this);
  late final $CountersTable counters = $CountersTable(this);
  late final Index stampsByAlbum = Index(
    'stamps_by_album',
    'CREATE INDEX stamps_by_album ON stamps (collection_id, date)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    collections,
    stamps,
    drafts,
    counters,
    stampsByAlbum,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'collections',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('stamps', kind: UpdateKind.update)],
    ),
  ]);
}

typedef $$CollectionsTableCreateCompanionBuilder =
    CollectionsCompanion Function({
      required String id,
      required String name,
      required String description,
      required CoverStyle coverStyle,
      Value<String?> coverPhoto,
      required int tint,
      required bool favourite,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$CollectionsTableUpdateCompanionBuilder =
    CollectionsCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<String> description,
      Value<CoverStyle> coverStyle,
      Value<String?> coverPhoto,
      Value<int> tint,
      Value<bool> favourite,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$CollectionsTableReferences
    extends
        BaseReferences<_$PostmarkDatabase, $CollectionsTable, CollectionRow> {
  $$CollectionsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$StampsTable, List<StampRow>> _stampsRefsTable(
    _$PostmarkDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.stamps,
    aliasName: 'collections__id__stamps__collection_id',
  );

  $$StampsTableProcessedTableManager get stampsRefs {
    final manager = $$StampsTableTableManager(
      $_db,
      $_db.stamps,
    ).filter((f) => f.collectionId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_stampsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$CollectionsTableFilterComposer
    extends Composer<_$PostmarkDatabase, $CollectionsTable> {
  $$CollectionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<CoverStyle, CoverStyle, String>
  get coverStyle => $composableBuilder(
    column: $table.coverStyle,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get coverPhoto => $composableBuilder(
    column: $table.coverPhoto,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get tint => $composableBuilder(
    column: $table.tint,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get favourite => $composableBuilder(
    column: $table.favourite,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime, DateTime, int> get createdAt =>
      $composableBuilder(
        column: $table.createdAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<DateTime, DateTime, int> get updatedAt =>
      $composableBuilder(
        column: $table.updatedAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  Expression<bool> stampsRefs(
    Expression<bool> Function($$StampsTableFilterComposer f) f,
  ) {
    final $$StampsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.stamps,
      getReferencedColumn: (t) => t.collectionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StampsTableFilterComposer(
            $db: $db,
            $table: $db.stamps,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CollectionsTableOrderingComposer
    extends Composer<_$PostmarkDatabase, $CollectionsTable> {
  $$CollectionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get coverStyle => $composableBuilder(
    column: $table.coverStyle,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get coverPhoto => $composableBuilder(
    column: $table.coverPhoto,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get tint => $composableBuilder(
    column: $table.tint,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get favourite => $composableBuilder(
    column: $table.favourite,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CollectionsTableAnnotationComposer
    extends Composer<_$PostmarkDatabase, $CollectionsTable> {
  $$CollectionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<CoverStyle, String> get coverStyle =>
      $composableBuilder(
        column: $table.coverStyle,
        builder: (column) => column,
      );

  GeneratedColumn<String> get coverPhoto => $composableBuilder(
    column: $table.coverPhoto,
    builder: (column) => column,
  );

  GeneratedColumn<int> get tint =>
      $composableBuilder(column: $table.tint, builder: (column) => column);

  GeneratedColumn<bool> get favourite =>
      $composableBuilder(column: $table.favourite, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> stampsRefs<T extends Object>(
    Expression<T> Function($$StampsTableAnnotationComposer a) f,
  ) {
    final $$StampsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.stamps,
      getReferencedColumn: (t) => t.collectionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StampsTableAnnotationComposer(
            $db: $db,
            $table: $db.stamps,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CollectionsTableTableManager
    extends
        RootTableManager<
          _$PostmarkDatabase,
          $CollectionsTable,
          CollectionRow,
          $$CollectionsTableFilterComposer,
          $$CollectionsTableOrderingComposer,
          $$CollectionsTableAnnotationComposer,
          $$CollectionsTableCreateCompanionBuilder,
          $$CollectionsTableUpdateCompanionBuilder,
          (CollectionRow, $$CollectionsTableReferences),
          CollectionRow,
          PrefetchHooks Function({bool stampsRefs})
        > {
  $$CollectionsTableTableManager(_$PostmarkDatabase db, $CollectionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CollectionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CollectionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CollectionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<CoverStyle> coverStyle = const Value.absent(),
                Value<String?> coverPhoto = const Value.absent(),
                Value<int> tint = const Value.absent(),
                Value<bool> favourite = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CollectionsCompanion(
                id: id,
                name: name,
                description: description,
                coverStyle: coverStyle,
                coverPhoto: coverPhoto,
                tint: tint,
                favourite: favourite,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required String description,
                required CoverStyle coverStyle,
                Value<String?> coverPhoto = const Value.absent(),
                required int tint,
                required bool favourite,
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => CollectionsCompanion.insert(
                id: id,
                name: name,
                description: description,
                coverStyle: coverStyle,
                coverPhoto: coverPhoto,
                tint: tint,
                favourite: favourite,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CollectionsTable, CollectionRow>(table),
                  $$CollectionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({stampsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (stampsRefs) db.stamps],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (stampsRefs)
                    await $_getPrefetchedDataByColumns<
                      CollectionRow,
                      $CollectionsTable,
                      StampRow,
                      $StampsTable
                    >(
                      currentTable: table,
                      referencedTable: $$CollectionsTableReferences
                          ._stampsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$CollectionsTableReferences(
                            db,
                            table,
                            p0,
                          ).stampsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'collection_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$CollectionsTableProcessedTableManager =
    ProcessedTableManager<
      _$PostmarkDatabase,
      $CollectionsTable,
      CollectionRow,
      $$CollectionsTableFilterComposer,
      $$CollectionsTableOrderingComposer,
      $$CollectionsTableAnnotationComposer,
      $$CollectionsTableCreateCompanionBuilder,
      $$CollectionsTableUpdateCompanionBuilder,
      (CollectionRow, $$CollectionsTableReferences),
      CollectionRow,
      PrefetchHooks Function({bool stampsRefs})
    >;
typedef $$StampsTableCreateCompanionBuilder =
    StampsCompanion Function({
      required String id,
      required int number,
      required String name,
      required DateTime date,
      required String location,
      Value<String?> collectionId,
      required bool favourite,
      required String designJson,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$StampsTableUpdateCompanionBuilder =
    StampsCompanion Function({
      Value<String> id,
      Value<int> number,
      Value<String> name,
      Value<DateTime> date,
      Value<String> location,
      Value<String?> collectionId,
      Value<bool> favourite,
      Value<String> designJson,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$StampsTableReferences
    extends BaseReferences<_$PostmarkDatabase, $StampsTable, StampRow> {
  $$StampsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $CollectionsTable _collectionIdTable(_$PostmarkDatabase db) =>
      db.collections.createAlias('stamps__collection_id__collections__id');

  $$CollectionsTableProcessedTableManager? get collectionId {
    final $_column = $_itemColumn<String>('collection_id');
    if ($_column == null) return null;
    final manager = $$CollectionsTableTableManager(
      $_db,
      $_db.collections,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_collectionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$StampsTableFilterComposer
    extends Composer<_$PostmarkDatabase, $StampsTable> {
  $$StampsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get number => $composableBuilder(
    column: $table.number,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime, DateTime, String> get date =>
      $composableBuilder(
        column: $table.date,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get location => $composableBuilder(
    column: $table.location,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get favourite => $composableBuilder(
    column: $table.favourite,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get designJson => $composableBuilder(
    column: $table.designJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime, DateTime, int> get createdAt =>
      $composableBuilder(
        column: $table.createdAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<DateTime, DateTime, int> get updatedAt =>
      $composableBuilder(
        column: $table.updatedAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  $$CollectionsTableFilterComposer get collectionId {
    final $$CollectionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.collectionId,
      referencedTable: $db.collections,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CollectionsTableFilterComposer(
            $db: $db,
            $table: $db.collections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$StampsTableOrderingComposer
    extends Composer<_$PostmarkDatabase, $StampsTable> {
  $$StampsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get number => $composableBuilder(
    column: $table.number,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get location => $composableBuilder(
    column: $table.location,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get favourite => $composableBuilder(
    column: $table.favourite,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get designJson => $composableBuilder(
    column: $table.designJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$CollectionsTableOrderingComposer get collectionId {
    final $$CollectionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.collectionId,
      referencedTable: $db.collections,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CollectionsTableOrderingComposer(
            $db: $db,
            $table: $db.collections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$StampsTableAnnotationComposer
    extends Composer<_$PostmarkDatabase, $StampsTable> {
  $$StampsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get number =>
      $composableBuilder(column: $table.number, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, String> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<String> get location =>
      $composableBuilder(column: $table.location, builder: (column) => column);

  GeneratedColumn<bool> get favourite =>
      $composableBuilder(column: $table.favourite, builder: (column) => column);

  GeneratedColumn<String> get designJson => $composableBuilder(
    column: $table.designJson,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<DateTime, int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$CollectionsTableAnnotationComposer get collectionId {
    final $$CollectionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.collectionId,
      referencedTable: $db.collections,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CollectionsTableAnnotationComposer(
            $db: $db,
            $table: $db.collections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$StampsTableTableManager
    extends
        RootTableManager<
          _$PostmarkDatabase,
          $StampsTable,
          StampRow,
          $$StampsTableFilterComposer,
          $$StampsTableOrderingComposer,
          $$StampsTableAnnotationComposer,
          $$StampsTableCreateCompanionBuilder,
          $$StampsTableUpdateCompanionBuilder,
          (StampRow, $$StampsTableReferences),
          StampRow,
          PrefetchHooks Function({bool collectionId})
        > {
  $$StampsTableTableManager(_$PostmarkDatabase db, $StampsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StampsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StampsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$StampsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> number = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<DateTime> date = const Value.absent(),
                Value<String> location = const Value.absent(),
                Value<String?> collectionId = const Value.absent(),
                Value<bool> favourite = const Value.absent(),
                Value<String> designJson = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => StampsCompanion(
                id: id,
                number: number,
                name: name,
                date: date,
                location: location,
                collectionId: collectionId,
                favourite: favourite,
                designJson: designJson,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int number,
                required String name,
                required DateTime date,
                required String location,
                Value<String?> collectionId = const Value.absent(),
                required bool favourite,
                required String designJson,
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => StampsCompanion.insert(
                id: id,
                number: number,
                name: name,
                date: date,
                location: location,
                collectionId: collectionId,
                favourite: favourite,
                designJson: designJson,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$StampsTable, StampRow>(table),
                  $$StampsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({collectionId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (collectionId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.collectionId,
                                referencedTable: $$StampsTableReferences
                                    ._collectionIdTable(db),
                                referencedColumn: $$StampsTableReferences
                                    ._collectionIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$StampsTableProcessedTableManager =
    ProcessedTableManager<
      _$PostmarkDatabase,
      $StampsTable,
      StampRow,
      $$StampsTableFilterComposer,
      $$StampsTableOrderingComposer,
      $$StampsTableAnnotationComposer,
      $$StampsTableCreateCompanionBuilder,
      $$StampsTableUpdateCompanionBuilder,
      (StampRow, $$StampsTableReferences),
      StampRow,
      PrefetchHooks Function({bool collectionId})
    >;
typedef $$DraftsTableCreateCompanionBuilder =
    DraftsCompanion Function({
      required String id,
      required String designJson,
      required String step,
      Value<String?> editingStampId,
      required DateTime takenAt,
      required DateTime updatedAt,
      Value<String?> form,
      Value<int> rowid,
    });
typedef $$DraftsTableUpdateCompanionBuilder =
    DraftsCompanion Function({
      Value<String> id,
      Value<String> designJson,
      Value<String> step,
      Value<String?> editingStampId,
      Value<DateTime> takenAt,
      Value<DateTime> updatedAt,
      Value<String?> form,
      Value<int> rowid,
    });

class $$DraftsTableFilterComposer
    extends Composer<_$PostmarkDatabase, $DraftsTable> {
  $$DraftsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get designJson => $composableBuilder(
    column: $table.designJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get step => $composableBuilder(
    column: $table.step,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get editingStampId => $composableBuilder(
    column: $table.editingStampId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime, DateTime, int> get takenAt =>
      $composableBuilder(
        column: $table.takenAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<DateTime, DateTime, int> get updatedAt =>
      $composableBuilder(
        column: $table.updatedAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get form => $composableBuilder(
    column: $table.form,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DraftsTableOrderingComposer
    extends Composer<_$PostmarkDatabase, $DraftsTable> {
  $$DraftsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get designJson => $composableBuilder(
    column: $table.designJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get step => $composableBuilder(
    column: $table.step,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get editingStampId => $composableBuilder(
    column: $table.editingStampId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get takenAt => $composableBuilder(
    column: $table.takenAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get form => $composableBuilder(
    column: $table.form,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DraftsTableAnnotationComposer
    extends Composer<_$PostmarkDatabase, $DraftsTable> {
  $$DraftsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get designJson => $composableBuilder(
    column: $table.designJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get step =>
      $composableBuilder(column: $table.step, builder: (column) => column);

  GeneratedColumn<String> get editingStampId => $composableBuilder(
    column: $table.editingStampId,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<DateTime, int> get takenAt =>
      $composableBuilder(column: $table.takenAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get form =>
      $composableBuilder(column: $table.form, builder: (column) => column);
}

class $$DraftsTableTableManager
    extends
        RootTableManager<
          _$PostmarkDatabase,
          $DraftsTable,
          DraftRow,
          $$DraftsTableFilterComposer,
          $$DraftsTableOrderingComposer,
          $$DraftsTableAnnotationComposer,
          $$DraftsTableCreateCompanionBuilder,
          $$DraftsTableUpdateCompanionBuilder,
          (
            DraftRow,
            BaseReferences<_$PostmarkDatabase, $DraftsTable, DraftRow>,
          ),
          DraftRow,
          PrefetchHooks Function()
        > {
  $$DraftsTableTableManager(_$PostmarkDatabase db, $DraftsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DraftsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DraftsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DraftsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> designJson = const Value.absent(),
                Value<String> step = const Value.absent(),
                Value<String?> editingStampId = const Value.absent(),
                Value<DateTime> takenAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String?> form = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DraftsCompanion(
                id: id,
                designJson: designJson,
                step: step,
                editingStampId: editingStampId,
                takenAt: takenAt,
                updatedAt: updatedAt,
                form: form,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String designJson,
                required String step,
                Value<String?> editingStampId = const Value.absent(),
                required DateTime takenAt,
                required DateTime updatedAt,
                Value<String?> form = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DraftsCompanion.insert(
                id: id,
                designJson: designJson,
                step: step,
                editingStampId: editingStampId,
                takenAt: takenAt,
                updatedAt: updatedAt,
                form: form,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DraftsTable, DraftRow>(table),
                  BaseReferences<_$PostmarkDatabase, $DraftsTable, DraftRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DraftsTableProcessedTableManager =
    ProcessedTableManager<
      _$PostmarkDatabase,
      $DraftsTable,
      DraftRow,
      $$DraftsTableFilterComposer,
      $$DraftsTableOrderingComposer,
      $$DraftsTableAnnotationComposer,
      $$DraftsTableCreateCompanionBuilder,
      $$DraftsTableUpdateCompanionBuilder,
      (DraftRow, BaseReferences<_$PostmarkDatabase, $DraftsTable, DraftRow>),
      DraftRow,
      PrefetchHooks Function()
    >;
typedef $$CountersTableCreateCompanionBuilder =
    CountersCompanion Function({
      required String name,
      required int value,
      Value<int> rowid,
    });
typedef $$CountersTableUpdateCompanionBuilder =
    CountersCompanion Function({
      Value<String> name,
      Value<int> value,
      Value<int> rowid,
    });

class $$CountersTableFilterComposer
    extends Composer<_$PostmarkDatabase, $CountersTable> {
  $$CountersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CountersTableOrderingComposer
    extends Composer<_$PostmarkDatabase, $CountersTable> {
  $$CountersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CountersTableAnnotationComposer
    extends Composer<_$PostmarkDatabase, $CountersTable> {
  $$CountersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);
}

class $$CountersTableTableManager
    extends
        RootTableManager<
          _$PostmarkDatabase,
          $CountersTable,
          Counter,
          $$CountersTableFilterComposer,
          $$CountersTableOrderingComposer,
          $$CountersTableAnnotationComposer,
          $$CountersTableCreateCompanionBuilder,
          $$CountersTableUpdateCompanionBuilder,
          (
            Counter,
            BaseReferences<_$PostmarkDatabase, $CountersTable, Counter>,
          ),
          Counter,
          PrefetchHooks Function()
        > {
  $$CountersTableTableManager(_$PostmarkDatabase db, $CountersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CountersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CountersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CountersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> name = const Value.absent(),
                Value<int> value = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CountersCompanion(name: name, value: value, rowid: rowid),
          createCompanionCallback:
              ({
                required String name,
                required int value,
                Value<int> rowid = const Value.absent(),
              }) => CountersCompanion.insert(
                name: name,
                value: value,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CountersTable, Counter>(table),
                  BaseReferences<_$PostmarkDatabase, $CountersTable, Counter>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CountersTableProcessedTableManager =
    ProcessedTableManager<
      _$PostmarkDatabase,
      $CountersTable,
      Counter,
      $$CountersTableFilterComposer,
      $$CountersTableOrderingComposer,
      $$CountersTableAnnotationComposer,
      $$CountersTableCreateCompanionBuilder,
      $$CountersTableUpdateCompanionBuilder,
      (Counter, BaseReferences<_$PostmarkDatabase, $CountersTable, Counter>),
      Counter,
      PrefetchHooks Function()
    >;

class $PostmarkDatabaseManager {
  final _$PostmarkDatabase _db;
  $PostmarkDatabaseManager(this._db);
  $$CollectionsTableTableManager get collections =>
      $$CollectionsTableTableManager(_db, _db.collections);
  $$StampsTableTableManager get stamps =>
      $$StampsTableTableManager(_db, _db.stamps);
  $$DraftsTableTableManager get drafts =>
      $$DraftsTableTableManager(_db, _db.drafts);
  $$CountersTableTableManager get counters =>
      $$CountersTableTableManager(_db, _db.counters);
}

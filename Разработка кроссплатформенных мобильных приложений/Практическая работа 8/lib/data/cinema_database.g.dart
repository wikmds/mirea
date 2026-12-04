// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cinema_database.dart';

// ignore_for_file: type=lint
class $CinemasTable extends Cinemas with TableInfo<$CinemasTable, CinemaRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CinemasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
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
  static const VerificationMeta _imagePathMeta = const VerificationMeta(
    'imagePath',
  );
  @override
  late final GeneratedColumn<String> imagePath = GeneratedColumn<String>(
    'image_path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, title, description, imagePath];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cinemas';
  @override
  VerificationContext validateIntegrity(
    Insertable<CinemaRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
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
    if (data.containsKey('image_path')) {
      context.handle(
        _imagePathMeta,
        imagePath.isAcceptableOrUnknown(data['image_path']!, _imagePathMeta),
      );
    } else if (isInserting) {
      context.missing(_imagePathMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CinemaRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CinemaRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      imagePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}image_path'],
      )!,
    );
  }

  @override
  $CinemasTable createAlias(String alias) {
    return $CinemasTable(attachedDatabase, alias);
  }
}

class CinemaRow extends DataClass implements Insertable<CinemaRow> {
  final int id;
  final String title;
  final String description;
  final String imagePath;
  const CinemaRow({
    required this.id,
    required this.title,
    required this.description,
    required this.imagePath,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['title'] = Variable<String>(title);
    map['description'] = Variable<String>(description);
    map['image_path'] = Variable<String>(imagePath);
    return map;
  }

  CinemasCompanion toCompanion(bool nullToAbsent) {
    return CinemasCompanion(
      id: Value(id),
      title: Value(title),
      description: Value(description),
      imagePath: Value(imagePath),
    );
  }

  factory CinemaRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CinemaRow(
      id: serializer.fromJson<int>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      description: serializer.fromJson<String>(json['description']),
      imagePath: serializer.fromJson<String>(json['imagePath']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'title': serializer.toJson<String>(title),
      'description': serializer.toJson<String>(description),
      'imagePath': serializer.toJson<String>(imagePath),
    };
  }

  CinemaRow copyWith({
    int? id,
    String? title,
    String? description,
    String? imagePath,
  }) => CinemaRow(
    id: id ?? this.id,
    title: title ?? this.title,
    description: description ?? this.description,
    imagePath: imagePath ?? this.imagePath,
  );
  CinemaRow copyWithCompanion(CinemasCompanion data) {
    return CinemaRow(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      description: data.description.present
          ? data.description.value
          : this.description,
      imagePath: data.imagePath.present ? data.imagePath.value : this.imagePath,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CinemaRow(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('imagePath: $imagePath')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, title, description, imagePath);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CinemaRow &&
          other.id == this.id &&
          other.title == this.title &&
          other.description == this.description &&
          other.imagePath == this.imagePath);
}

class CinemasCompanion extends UpdateCompanion<CinemaRow> {
  final Value<int> id;
  final Value<String> title;
  final Value<String> description;
  final Value<String> imagePath;
  const CinemasCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.description = const Value.absent(),
    this.imagePath = const Value.absent(),
  });
  CinemasCompanion.insert({
    this.id = const Value.absent(),
    required String title,
    required String description,
    required String imagePath,
  }) : title = Value(title),
       description = Value(description),
       imagePath = Value(imagePath);
  static Insertable<CinemaRow> custom({
    Expression<int>? id,
    Expression<String>? title,
    Expression<String>? description,
    Expression<String>? imagePath,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (description != null) 'description': description,
      if (imagePath != null) 'image_path': imagePath,
    });
  }

  CinemasCompanion copyWith({
    Value<int>? id,
    Value<String>? title,
    Value<String>? description,
    Value<String>? imagePath,
  }) {
    return CinemasCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      imagePath: imagePath ?? this.imagePath,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (imagePath.present) {
      map['image_path'] = Variable<String>(imagePath.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CinemasCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('imagePath: $imagePath')
          ..write(')'))
        .toString();
  }
}

class $PostersTable extends Posters with TableInfo<$PostersTable, PosterRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PostersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _imagePathMeta = const VerificationMeta(
    'imagePath',
  );
  @override
  late final GeneratedColumn<String> imagePath = GeneratedColumn<String>(
    'image_path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, imagePath];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'posters';
  @override
  VerificationContext validateIntegrity(
    Insertable<PosterRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('image_path')) {
      context.handle(
        _imagePathMeta,
        imagePath.isAcceptableOrUnknown(data['image_path']!, _imagePathMeta),
      );
    } else if (isInserting) {
      context.missing(_imagePathMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PosterRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PosterRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      imagePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}image_path'],
      )!,
    );
  }

  @override
  $PostersTable createAlias(String alias) {
    return $PostersTable(attachedDatabase, alias);
  }
}

class PosterRow extends DataClass implements Insertable<PosterRow> {
  final int id;
  final String imagePath;
  const PosterRow({required this.id, required this.imagePath});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['image_path'] = Variable<String>(imagePath);
    return map;
  }

  PostersCompanion toCompanion(bool nullToAbsent) {
    return PostersCompanion(id: Value(id), imagePath: Value(imagePath));
  }

  factory PosterRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PosterRow(
      id: serializer.fromJson<int>(json['id']),
      imagePath: serializer.fromJson<String>(json['imagePath']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'imagePath': serializer.toJson<String>(imagePath),
    };
  }

  PosterRow copyWith({int? id, String? imagePath}) =>
      PosterRow(id: id ?? this.id, imagePath: imagePath ?? this.imagePath);
  PosterRow copyWithCompanion(PostersCompanion data) {
    return PosterRow(
      id: data.id.present ? data.id.value : this.id,
      imagePath: data.imagePath.present ? data.imagePath.value : this.imagePath,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PosterRow(')
          ..write('id: $id, ')
          ..write('imagePath: $imagePath')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, imagePath);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PosterRow &&
          other.id == this.id &&
          other.imagePath == this.imagePath);
}

class PostersCompanion extends UpdateCompanion<PosterRow> {
  final Value<int> id;
  final Value<String> imagePath;
  const PostersCompanion({
    this.id = const Value.absent(),
    this.imagePath = const Value.absent(),
  });
  PostersCompanion.insert({
    this.id = const Value.absent(),
    required String imagePath,
  }) : imagePath = Value(imagePath);
  static Insertable<PosterRow> custom({
    Expression<int>? id,
    Expression<String>? imagePath,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (imagePath != null) 'image_path': imagePath,
    });
  }

  PostersCompanion copyWith({Value<int>? id, Value<String>? imagePath}) {
    return PostersCompanion(
      id: id ?? this.id,
      imagePath: imagePath ?? this.imagePath,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (imagePath.present) {
      map['image_path'] = Variable<String>(imagePath.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PostersCompanion(')
          ..write('id: $id, ')
          ..write('imagePath: $imagePath')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $CinemasTable cinemas = $CinemasTable(this);
  late final $PostersTable posters = $PostersTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [cinemas, posters];
}

typedef $$CinemasTableCreateCompanionBuilder =
    CinemasCompanion Function({
      Value<int> id,
      required String title,
      required String description,
      required String imagePath,
    });
typedef $$CinemasTableUpdateCompanionBuilder =
    CinemasCompanion Function({
      Value<int> id,
      Value<String> title,
      Value<String> description,
      Value<String> imagePath,
    });

class $$CinemasTableFilterComposer
    extends Composer<_$AppDatabase, $CinemasTable> {
  $$CinemasTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imagePath => $composableBuilder(
    column: $table.imagePath,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CinemasTableOrderingComposer
    extends Composer<_$AppDatabase, $CinemasTable> {
  $$CinemasTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imagePath => $composableBuilder(
    column: $table.imagePath,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CinemasTableAnnotationComposer
    extends Composer<_$AppDatabase, $CinemasTable> {
  $$CinemasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get imagePath =>
      $composableBuilder(column: $table.imagePath, builder: (column) => column);
}

class $$CinemasTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CinemasTable,
          CinemaRow,
          $$CinemasTableFilterComposer,
          $$CinemasTableOrderingComposer,
          $$CinemasTableAnnotationComposer,
          $$CinemasTableCreateCompanionBuilder,
          $$CinemasTableUpdateCompanionBuilder,
          (CinemaRow, BaseReferences<_$AppDatabase, $CinemasTable, CinemaRow>),
          CinemaRow,
          PrefetchHooks Function()
        > {
  $$CinemasTableTableManager(_$AppDatabase db, $CinemasTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CinemasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CinemasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CinemasTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<String> imagePath = const Value.absent(),
              }) => CinemasCompanion(
                id: id,
                title: title,
                description: description,
                imagePath: imagePath,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String title,
                required String description,
                required String imagePath,
              }) => CinemasCompanion.insert(
                id: id,
                title: title,
                description: description,
                imagePath: imagePath,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CinemasTable, CinemaRow>(table),
                  BaseReferences<_$AppDatabase, $CinemasTable, CinemaRow>(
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

typedef $$CinemasTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CinemasTable,
      CinemaRow,
      $$CinemasTableFilterComposer,
      $$CinemasTableOrderingComposer,
      $$CinemasTableAnnotationComposer,
      $$CinemasTableCreateCompanionBuilder,
      $$CinemasTableUpdateCompanionBuilder,
      (CinemaRow, BaseReferences<_$AppDatabase, $CinemasTable, CinemaRow>),
      CinemaRow,
      PrefetchHooks Function()
    >;
typedef $$PostersTableCreateCompanionBuilder =
    PostersCompanion Function({Value<int> id, required String imagePath});
typedef $$PostersTableUpdateCompanionBuilder =
    PostersCompanion Function({Value<int> id, Value<String> imagePath});

class $$PostersTableFilterComposer
    extends Composer<_$AppDatabase, $PostersTable> {
  $$PostersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imagePath => $composableBuilder(
    column: $table.imagePath,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PostersTableOrderingComposer
    extends Composer<_$AppDatabase, $PostersTable> {
  $$PostersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imagePath => $composableBuilder(
    column: $table.imagePath,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PostersTableAnnotationComposer
    extends Composer<_$AppDatabase, $PostersTable> {
  $$PostersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get imagePath =>
      $composableBuilder(column: $table.imagePath, builder: (column) => column);
}

class $$PostersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PostersTable,
          PosterRow,
          $$PostersTableFilterComposer,
          $$PostersTableOrderingComposer,
          $$PostersTableAnnotationComposer,
          $$PostersTableCreateCompanionBuilder,
          $$PostersTableUpdateCompanionBuilder,
          (PosterRow, BaseReferences<_$AppDatabase, $PostersTable, PosterRow>),
          PosterRow,
          PrefetchHooks Function()
        > {
  $$PostersTableTableManager(_$AppDatabase db, $PostersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PostersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PostersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PostersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> imagePath = const Value.absent(),
              }) => PostersCompanion(id: id, imagePath: imagePath),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String imagePath,
              }) => PostersCompanion.insert(id: id, imagePath: imagePath),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PostersTable, PosterRow>(table),
                  BaseReferences<_$AppDatabase, $PostersTable, PosterRow>(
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

typedef $$PostersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PostersTable,
      PosterRow,
      $$PostersTableFilterComposer,
      $$PostersTableOrderingComposer,
      $$PostersTableAnnotationComposer,
      $$PostersTableCreateCompanionBuilder,
      $$PostersTableUpdateCompanionBuilder,
      (PosterRow, BaseReferences<_$AppDatabase, $PostersTable, PosterRow>),
      PosterRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$CinemasTableTableManager get cinemas =>
      $$CinemasTableTableManager(_db, _db.cinemas);
  $$PostersTableTableManager get posters =>
      $$PostersTableTableManager(_db, _db.posters);
}

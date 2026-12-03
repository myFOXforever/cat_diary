// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $CatsTable extends Cats with TableInfo<$CatsTable, CatRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CatsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _avatarPathMeta = const VerificationMeta(
    'avatarPath',
  );
  @override
  late final GeneratedColumn<String> avatarPath = GeneratedColumn<String>(
    'avatar_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _birthdayMeta = const VerificationMeta(
    'birthday',
  );
  @override
  late final GeneratedColumn<String> birthday = GeneratedColumn<String>(
    'birthday',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _genderMeta = const VerificationMeta('gender');
  @override
  late final GeneratedColumn<String> gender = GeneratedColumn<String>(
    'gender',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _breedMeta = const VerificationMeta('breed');
  @override
  late final GeneratedColumn<String> breed = GeneratedColumn<String>(
    'breed',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _neuteredMeta = const VerificationMeta(
    'neutered',
  );
  @override
  late final GeneratedColumn<bool> neutered = GeneratedColumn<bool>(
    'neutered',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("neutered" IN (0, 1))',
    ),
  );
  static const VerificationMeta _memoMeta = const VerificationMeta('memo');
  @override
  late final GeneratedColumn<String> memo = GeneratedColumn<String>(
    'memo',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isArchivedMeta = const VerificationMeta(
    'isArchived',
  );
  @override
  late final GeneratedColumn<bool> isArchived = GeneratedColumn<bool>(
    'is_archived',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_archived" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    avatarPath,
    birthday,
    gender,
    breed,
    neutered,
    memo,
    createdAt,
    updatedAt,
    isArchived,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cats';
  @override
  VerificationContext validateIntegrity(
    Insertable<CatRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('avatar_path')) {
      context.handle(
        _avatarPathMeta,
        avatarPath.isAcceptableOrUnknown(data['avatar_path']!, _avatarPathMeta),
      );
    }
    if (data.containsKey('birthday')) {
      context.handle(
        _birthdayMeta,
        birthday.isAcceptableOrUnknown(data['birthday']!, _birthdayMeta),
      );
    }
    if (data.containsKey('gender')) {
      context.handle(
        _genderMeta,
        gender.isAcceptableOrUnknown(data['gender']!, _genderMeta),
      );
    }
    if (data.containsKey('breed')) {
      context.handle(
        _breedMeta,
        breed.isAcceptableOrUnknown(data['breed']!, _breedMeta),
      );
    }
    if (data.containsKey('neutered')) {
      context.handle(
        _neuteredMeta,
        neutered.isAcceptableOrUnknown(data['neutered']!, _neuteredMeta),
      );
    }
    if (data.containsKey('memo')) {
      context.handle(
        _memoMeta,
        memo.isAcceptableOrUnknown(data['memo']!, _memoMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('is_archived')) {
      context.handle(
        _isArchivedMeta,
        isArchived.isAcceptableOrUnknown(data['is_archived']!, _isArchivedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CatRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CatRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      avatarPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}avatar_path'],
      ),
      birthday: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}birthday'],
      ),
      gender: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}gender'],
      ),
      breed: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}breed'],
      ),
      neutered: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}neutered'],
      ),
      memo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}memo'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      isArchived: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_archived'],
      )!,
    );
  }

  @override
  $CatsTable createAlias(String alias) {
    return $CatsTable(attachedDatabase, alias);
  }
}

class CatRow extends DataClass implements Insertable<CatRow> {
  final int id;
  final String name;
  final String? avatarPath;

  /// YYYY-MM-DD；未知时保持 null。
  final String? birthday;
  final String? gender;
  final String? breed;
  final bool? neutered;
  final String? memo;
  final int createdAt;
  final int updatedAt;
  final bool isArchived;
  const CatRow({
    required this.id,
    required this.name,
    this.avatarPath,
    this.birthday,
    this.gender,
    this.breed,
    this.neutered,
    this.memo,
    required this.createdAt,
    required this.updatedAt,
    required this.isArchived,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || avatarPath != null) {
      map['avatar_path'] = Variable<String>(avatarPath);
    }
    if (!nullToAbsent || birthday != null) {
      map['birthday'] = Variable<String>(birthday);
    }
    if (!nullToAbsent || gender != null) {
      map['gender'] = Variable<String>(gender);
    }
    if (!nullToAbsent || breed != null) {
      map['breed'] = Variable<String>(breed);
    }
    if (!nullToAbsent || neutered != null) {
      map['neutered'] = Variable<bool>(neutered);
    }
    if (!nullToAbsent || memo != null) {
      map['memo'] = Variable<String>(memo);
    }
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    map['is_archived'] = Variable<bool>(isArchived);
    return map;
  }

  CatsCompanion toCompanion(bool nullToAbsent) {
    return CatsCompanion(
      id: Value(id),
      name: Value(name),
      avatarPath: avatarPath == null && nullToAbsent
          ? const Value.absent()
          : Value(avatarPath),
      birthday: birthday == null && nullToAbsent
          ? const Value.absent()
          : Value(birthday),
      gender: gender == null && nullToAbsent
          ? const Value.absent()
          : Value(gender),
      breed: breed == null && nullToAbsent
          ? const Value.absent()
          : Value(breed),
      neutered: neutered == null && nullToAbsent
          ? const Value.absent()
          : Value(neutered),
      memo: memo == null && nullToAbsent ? const Value.absent() : Value(memo),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      isArchived: Value(isArchived),
    );
  }

  factory CatRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CatRow(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      avatarPath: serializer.fromJson<String?>(json['avatarPath']),
      birthday: serializer.fromJson<String?>(json['birthday']),
      gender: serializer.fromJson<String?>(json['gender']),
      breed: serializer.fromJson<String?>(json['breed']),
      neutered: serializer.fromJson<bool?>(json['neutered']),
      memo: serializer.fromJson<String?>(json['memo']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      isArchived: serializer.fromJson<bool>(json['isArchived']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'avatarPath': serializer.toJson<String?>(avatarPath),
      'birthday': serializer.toJson<String?>(birthday),
      'gender': serializer.toJson<String?>(gender),
      'breed': serializer.toJson<String?>(breed),
      'neutered': serializer.toJson<bool?>(neutered),
      'memo': serializer.toJson<String?>(memo),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'isArchived': serializer.toJson<bool>(isArchived),
    };
  }

  CatRow copyWith({
    int? id,
    String? name,
    Value<String?> avatarPath = const Value.absent(),
    Value<String?> birthday = const Value.absent(),
    Value<String?> gender = const Value.absent(),
    Value<String?> breed = const Value.absent(),
    Value<bool?> neutered = const Value.absent(),
    Value<String?> memo = const Value.absent(),
    int? createdAt,
    int? updatedAt,
    bool? isArchived,
  }) => CatRow(
    id: id ?? this.id,
    name: name ?? this.name,
    avatarPath: avatarPath.present ? avatarPath.value : this.avatarPath,
    birthday: birthday.present ? birthday.value : this.birthday,
    gender: gender.present ? gender.value : this.gender,
    breed: breed.present ? breed.value : this.breed,
    neutered: neutered.present ? neutered.value : this.neutered,
    memo: memo.present ? memo.value : this.memo,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    isArchived: isArchived ?? this.isArchived,
  );
  CatRow copyWithCompanion(CatsCompanion data) {
    return CatRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      avatarPath: data.avatarPath.present
          ? data.avatarPath.value
          : this.avatarPath,
      birthday: data.birthday.present ? data.birthday.value : this.birthday,
      gender: data.gender.present ? data.gender.value : this.gender,
      breed: data.breed.present ? data.breed.value : this.breed,
      neutered: data.neutered.present ? data.neutered.value : this.neutered,
      memo: data.memo.present ? data.memo.value : this.memo,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      isArchived: data.isArchived.present
          ? data.isArchived.value
          : this.isArchived,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CatRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('avatarPath: $avatarPath, ')
          ..write('birthday: $birthday, ')
          ..write('gender: $gender, ')
          ..write('breed: $breed, ')
          ..write('neutered: $neutered, ')
          ..write('memo: $memo, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isArchived: $isArchived')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    avatarPath,
    birthday,
    gender,
    breed,
    neutered,
    memo,
    createdAt,
    updatedAt,
    isArchived,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CatRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.avatarPath == this.avatarPath &&
          other.birthday == this.birthday &&
          other.gender == this.gender &&
          other.breed == this.breed &&
          other.neutered == this.neutered &&
          other.memo == this.memo &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.isArchived == this.isArchived);
}

class CatsCompanion extends UpdateCompanion<CatRow> {
  final Value<int> id;
  final Value<String> name;
  final Value<String?> avatarPath;
  final Value<String?> birthday;
  final Value<String?> gender;
  final Value<String?> breed;
  final Value<bool?> neutered;
  final Value<String?> memo;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<bool> isArchived;
  const CatsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.avatarPath = const Value.absent(),
    this.birthday = const Value.absent(),
    this.gender = const Value.absent(),
    this.breed = const Value.absent(),
    this.neutered = const Value.absent(),
    this.memo = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.isArchived = const Value.absent(),
  });
  CatsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.avatarPath = const Value.absent(),
    this.birthday = const Value.absent(),
    this.gender = const Value.absent(),
    this.breed = const Value.absent(),
    this.neutered = const Value.absent(),
    this.memo = const Value.absent(),
    required int createdAt,
    required int updatedAt,
    this.isArchived = const Value.absent(),
  }) : name = Value(name),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<CatRow> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? avatarPath,
    Expression<String>? birthday,
    Expression<String>? gender,
    Expression<String>? breed,
    Expression<bool>? neutered,
    Expression<String>? memo,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<bool>? isArchived,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (avatarPath != null) 'avatar_path': avatarPath,
      if (birthday != null) 'birthday': birthday,
      if (gender != null) 'gender': gender,
      if (breed != null) 'breed': breed,
      if (neutered != null) 'neutered': neutered,
      if (memo != null) 'memo': memo,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (isArchived != null) 'is_archived': isArchived,
    });
  }

  CatsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String?>? avatarPath,
    Value<String?>? birthday,
    Value<String?>? gender,
    Value<String?>? breed,
    Value<bool?>? neutered,
    Value<String?>? memo,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<bool>? isArchived,
  }) {
    return CatsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      avatarPath: avatarPath ?? this.avatarPath,
      birthday: birthday ?? this.birthday,
      gender: gender ?? this.gender,
      breed: breed ?? this.breed,
      neutered: neutered ?? this.neutered,
      memo: memo ?? this.memo,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isArchived: isArchived ?? this.isArchived,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (avatarPath.present) {
      map['avatar_path'] = Variable<String>(avatarPath.value);
    }
    if (birthday.present) {
      map['birthday'] = Variable<String>(birthday.value);
    }
    if (gender.present) {
      map['gender'] = Variable<String>(gender.value);
    }
    if (breed.present) {
      map['breed'] = Variable<String>(breed.value);
    }
    if (neutered.present) {
      map['neutered'] = Variable<bool>(neutered.value);
    }
    if (memo.present) {
      map['memo'] = Variable<String>(memo.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (isArchived.present) {
      map['is_archived'] = Variable<bool>(isArchived.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CatsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('avatarPath: $avatarPath, ')
          ..write('birthday: $birthday, ')
          ..write('gender: $gender, ')
          ..write('breed: $breed, ')
          ..write('neutered: $neutered, ')
          ..write('memo: $memo, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isArchived: $isArchived')
          ..write(')'))
        .toString();
  }
}

class $FoodCatalogTable extends FoodCatalog
    with TableInfo<$FoodCatalogTable, FoodCatalogRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FoodCatalogTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _catIdMeta = const VerificationMeta('catId');
  @override
  late final GeneratedColumn<int> catId = GeneratedColumn<int>(
    'cat_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES cats (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _foodTypeMeta = const VerificationMeta(
    'foodType',
  );
  @override
  late final GeneratedColumn<String> foodType = GeneratedColumn<String>(
    'food_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _brandMeta = const VerificationMeta('brand');
  @override
  late final GeneratedColumn<String> brand = GeneratedColumn<String>(
    'brand',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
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
  static const VerificationMeta _flavorMeta = const VerificationMeta('flavor');
  @override
  late final GeneratedColumn<String> flavor = GeneratedColumn<String>(
    'flavor',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _packageSizeGMeta = const VerificationMeta(
    'packageSizeG',
  );
  @override
  late final GeneratedColumn<double> packageSizeG = GeneratedColumn<double>(
    'package_size_g',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _memoMeta = const VerificationMeta('memo');
  @override
  late final GeneratedColumn<String> memo = GeneratedColumn<String>(
    'memo',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    catId,
    foodType,
    brand,
    name,
    flavor,
    packageSizeG,
    memo,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'food_catalog';
  @override
  VerificationContext validateIntegrity(
    Insertable<FoodCatalogRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('cat_id')) {
      context.handle(
        _catIdMeta,
        catId.isAcceptableOrUnknown(data['cat_id']!, _catIdMeta),
      );
    } else if (isInserting) {
      context.missing(_catIdMeta);
    }
    if (data.containsKey('food_type')) {
      context.handle(
        _foodTypeMeta,
        foodType.isAcceptableOrUnknown(data['food_type']!, _foodTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_foodTypeMeta);
    }
    if (data.containsKey('brand')) {
      context.handle(
        _brandMeta,
        brand.isAcceptableOrUnknown(data['brand']!, _brandMeta),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('flavor')) {
      context.handle(
        _flavorMeta,
        flavor.isAcceptableOrUnknown(data['flavor']!, _flavorMeta),
      );
    }
    if (data.containsKey('package_size_g')) {
      context.handle(
        _packageSizeGMeta,
        packageSizeG.isAcceptableOrUnknown(
          data['package_size_g']!,
          _packageSizeGMeta,
        ),
      );
    }
    if (data.containsKey('memo')) {
      context.handle(
        _memoMeta,
        memo.isAcceptableOrUnknown(data['memo']!, _memoMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FoodCatalogRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FoodCatalogRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      catId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cat_id'],
      )!,
      foodType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}food_type'],
      )!,
      brand: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}brand'],
      ),
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      flavor: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}flavor'],
      ),
      packageSizeG: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}package_size_g'],
      ),
      memo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}memo'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $FoodCatalogTable createAlias(String alias) {
    return $FoodCatalogTable(attachedDatabase, alias);
  }
}

class FoodCatalogRow extends DataClass implements Insertable<FoodCatalogRow> {
  final int id;
  final int catId;
  final String foodType;
  final String? brand;
  final String name;
  final String? flavor;
  final double? packageSizeG;
  final String? memo;
  final int createdAt;
  const FoodCatalogRow({
    required this.id,
    required this.catId,
    required this.foodType,
    this.brand,
    required this.name,
    this.flavor,
    this.packageSizeG,
    this.memo,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['cat_id'] = Variable<int>(catId);
    map['food_type'] = Variable<String>(foodType);
    if (!nullToAbsent || brand != null) {
      map['brand'] = Variable<String>(brand);
    }
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || flavor != null) {
      map['flavor'] = Variable<String>(flavor);
    }
    if (!nullToAbsent || packageSizeG != null) {
      map['package_size_g'] = Variable<double>(packageSizeG);
    }
    if (!nullToAbsent || memo != null) {
      map['memo'] = Variable<String>(memo);
    }
    map['created_at'] = Variable<int>(createdAt);
    return map;
  }

  FoodCatalogCompanion toCompanion(bool nullToAbsent) {
    return FoodCatalogCompanion(
      id: Value(id),
      catId: Value(catId),
      foodType: Value(foodType),
      brand: brand == null && nullToAbsent
          ? const Value.absent()
          : Value(brand),
      name: Value(name),
      flavor: flavor == null && nullToAbsent
          ? const Value.absent()
          : Value(flavor),
      packageSizeG: packageSizeG == null && nullToAbsent
          ? const Value.absent()
          : Value(packageSizeG),
      memo: memo == null && nullToAbsent ? const Value.absent() : Value(memo),
      createdAt: Value(createdAt),
    );
  }

  factory FoodCatalogRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FoodCatalogRow(
      id: serializer.fromJson<int>(json['id']),
      catId: serializer.fromJson<int>(json['catId']),
      foodType: serializer.fromJson<String>(json['foodType']),
      brand: serializer.fromJson<String?>(json['brand']),
      name: serializer.fromJson<String>(json['name']),
      flavor: serializer.fromJson<String?>(json['flavor']),
      packageSizeG: serializer.fromJson<double?>(json['packageSizeG']),
      memo: serializer.fromJson<String?>(json['memo']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'catId': serializer.toJson<int>(catId),
      'foodType': serializer.toJson<String>(foodType),
      'brand': serializer.toJson<String?>(brand),
      'name': serializer.toJson<String>(name),
      'flavor': serializer.toJson<String?>(flavor),
      'packageSizeG': serializer.toJson<double?>(packageSizeG),
      'memo': serializer.toJson<String?>(memo),
      'createdAt': serializer.toJson<int>(createdAt),
    };
  }

  FoodCatalogRow copyWith({
    int? id,
    int? catId,
    String? foodType,
    Value<String?> brand = const Value.absent(),
    String? name,
    Value<String?> flavor = const Value.absent(),
    Value<double?> packageSizeG = const Value.absent(),
    Value<String?> memo = const Value.absent(),
    int? createdAt,
  }) => FoodCatalogRow(
    id: id ?? this.id,
    catId: catId ?? this.catId,
    foodType: foodType ?? this.foodType,
    brand: brand.present ? brand.value : this.brand,
    name: name ?? this.name,
    flavor: flavor.present ? flavor.value : this.flavor,
    packageSizeG: packageSizeG.present ? packageSizeG.value : this.packageSizeG,
    memo: memo.present ? memo.value : this.memo,
    createdAt: createdAt ?? this.createdAt,
  );
  FoodCatalogRow copyWithCompanion(FoodCatalogCompanion data) {
    return FoodCatalogRow(
      id: data.id.present ? data.id.value : this.id,
      catId: data.catId.present ? data.catId.value : this.catId,
      foodType: data.foodType.present ? data.foodType.value : this.foodType,
      brand: data.brand.present ? data.brand.value : this.brand,
      name: data.name.present ? data.name.value : this.name,
      flavor: data.flavor.present ? data.flavor.value : this.flavor,
      packageSizeG: data.packageSizeG.present
          ? data.packageSizeG.value
          : this.packageSizeG,
      memo: data.memo.present ? data.memo.value : this.memo,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FoodCatalogRow(')
          ..write('id: $id, ')
          ..write('catId: $catId, ')
          ..write('foodType: $foodType, ')
          ..write('brand: $brand, ')
          ..write('name: $name, ')
          ..write('flavor: $flavor, ')
          ..write('packageSizeG: $packageSizeG, ')
          ..write('memo: $memo, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    catId,
    foodType,
    brand,
    name,
    flavor,
    packageSizeG,
    memo,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FoodCatalogRow &&
          other.id == this.id &&
          other.catId == this.catId &&
          other.foodType == this.foodType &&
          other.brand == this.brand &&
          other.name == this.name &&
          other.flavor == this.flavor &&
          other.packageSizeG == this.packageSizeG &&
          other.memo == this.memo &&
          other.createdAt == this.createdAt);
}

class FoodCatalogCompanion extends UpdateCompanion<FoodCatalogRow> {
  final Value<int> id;
  final Value<int> catId;
  final Value<String> foodType;
  final Value<String?> brand;
  final Value<String> name;
  final Value<String?> flavor;
  final Value<double?> packageSizeG;
  final Value<String?> memo;
  final Value<int> createdAt;
  const FoodCatalogCompanion({
    this.id = const Value.absent(),
    this.catId = const Value.absent(),
    this.foodType = const Value.absent(),
    this.brand = const Value.absent(),
    this.name = const Value.absent(),
    this.flavor = const Value.absent(),
    this.packageSizeG = const Value.absent(),
    this.memo = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  FoodCatalogCompanion.insert({
    this.id = const Value.absent(),
    required int catId,
    required String foodType,
    this.brand = const Value.absent(),
    required String name,
    this.flavor = const Value.absent(),
    this.packageSizeG = const Value.absent(),
    this.memo = const Value.absent(),
    required int createdAt,
  }) : catId = Value(catId),
       foodType = Value(foodType),
       name = Value(name),
       createdAt = Value(createdAt);
  static Insertable<FoodCatalogRow> custom({
    Expression<int>? id,
    Expression<int>? catId,
    Expression<String>? foodType,
    Expression<String>? brand,
    Expression<String>? name,
    Expression<String>? flavor,
    Expression<double>? packageSizeG,
    Expression<String>? memo,
    Expression<int>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (catId != null) 'cat_id': catId,
      if (foodType != null) 'food_type': foodType,
      if (brand != null) 'brand': brand,
      if (name != null) 'name': name,
      if (flavor != null) 'flavor': flavor,
      if (packageSizeG != null) 'package_size_g': packageSizeG,
      if (memo != null) 'memo': memo,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  FoodCatalogCompanion copyWith({
    Value<int>? id,
    Value<int>? catId,
    Value<String>? foodType,
    Value<String?>? brand,
    Value<String>? name,
    Value<String?>? flavor,
    Value<double?>? packageSizeG,
    Value<String?>? memo,
    Value<int>? createdAt,
  }) {
    return FoodCatalogCompanion(
      id: id ?? this.id,
      catId: catId ?? this.catId,
      foodType: foodType ?? this.foodType,
      brand: brand ?? this.brand,
      name: name ?? this.name,
      flavor: flavor ?? this.flavor,
      packageSizeG: packageSizeG ?? this.packageSizeG,
      memo: memo ?? this.memo,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (catId.present) {
      map['cat_id'] = Variable<int>(catId.value);
    }
    if (foodType.present) {
      map['food_type'] = Variable<String>(foodType.value);
    }
    if (brand.present) {
      map['brand'] = Variable<String>(brand.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (flavor.present) {
      map['flavor'] = Variable<String>(flavor.value);
    }
    if (packageSizeG.present) {
      map['package_size_g'] = Variable<double>(packageSizeG.value);
    }
    if (memo.present) {
      map['memo'] = Variable<String>(memo.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FoodCatalogCompanion(')
          ..write('id: $id, ')
          ..write('catId: $catId, ')
          ..write('foodType: $foodType, ')
          ..write('brand: $brand, ')
          ..write('name: $name, ')
          ..write('flavor: $flavor, ')
          ..write('packageSizeG: $packageSizeG, ')
          ..write('memo: $memo, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $FeedingRecordsTable extends FeedingRecords
    with TableInfo<$FeedingRecordsTable, FeedingRecordRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FeedingRecordsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _catIdMeta = const VerificationMeta('catId');
  @override
  late final GeneratedColumn<int> catId = GeneratedColumn<int>(
    'cat_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES cats (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _foodIdMeta = const VerificationMeta('foodId');
  @override
  late final GeneratedColumn<int> foodId = GeneratedColumn<int>(
    'food_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES food_catalog (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _foodTypeMeta = const VerificationMeta(
    'foodType',
  );
  @override
  late final GeneratedColumn<String> foodType = GeneratedColumn<String>(
    'food_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _brandSnapshotMeta = const VerificationMeta(
    'brandSnapshot',
  );
  @override
  late final GeneratedColumn<String> brandSnapshot = GeneratedColumn<String>(
    'brand_snapshot',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _foodNameSnapshotMeta = const VerificationMeta(
    'foodNameSnapshot',
  );
  @override
  late final GeneratedColumn<String> foodNameSnapshot = GeneratedColumn<String>(
    'food_name_snapshot',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _offeredGMeta = const VerificationMeta(
    'offeredG',
  );
  @override
  late final GeneratedColumn<double> offeredG = GeneratedColumn<double>(
    'offered_g',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _leftoverGMeta = const VerificationMeta(
    'leftoverG',
  );
  @override
  late final GeneratedColumn<double> leftoverG = GeneratedColumn<double>(
    'leftover_g',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _consumedGMeta = const VerificationMeta(
    'consumedG',
  );
  @override
  late final GeneratedColumn<double> consumedG = GeneratedColumn<double>(
    'consumed_g',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _consumedKnownMeta = const VerificationMeta(
    'consumedKnown',
  );
  @override
  late final GeneratedColumn<bool> consumedKnown = GeneratedColumn<bool>(
    'consumed_known',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("consumed_known" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _recordedAtMeta = const VerificationMeta(
    'recordedAt',
  );
  @override
  late final GeneratedColumn<int> recordedAt = GeneratedColumn<int>(
    'recorded_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    catId,
    foodId,
    foodType,
    brandSnapshot,
    foodNameSnapshot,
    offeredG,
    leftoverG,
    consumedG,
    consumedKnown,
    recordedAt,
    note,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'feeding_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<FeedingRecordRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('cat_id')) {
      context.handle(
        _catIdMeta,
        catId.isAcceptableOrUnknown(data['cat_id']!, _catIdMeta),
      );
    } else if (isInserting) {
      context.missing(_catIdMeta);
    }
    if (data.containsKey('food_id')) {
      context.handle(
        _foodIdMeta,
        foodId.isAcceptableOrUnknown(data['food_id']!, _foodIdMeta),
      );
    }
    if (data.containsKey('food_type')) {
      context.handle(
        _foodTypeMeta,
        foodType.isAcceptableOrUnknown(data['food_type']!, _foodTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_foodTypeMeta);
    }
    if (data.containsKey('brand_snapshot')) {
      context.handle(
        _brandSnapshotMeta,
        brandSnapshot.isAcceptableOrUnknown(
          data['brand_snapshot']!,
          _brandSnapshotMeta,
        ),
      );
    }
    if (data.containsKey('food_name_snapshot')) {
      context.handle(
        _foodNameSnapshotMeta,
        foodNameSnapshot.isAcceptableOrUnknown(
          data['food_name_snapshot']!,
          _foodNameSnapshotMeta,
        ),
      );
    }
    if (data.containsKey('offered_g')) {
      context.handle(
        _offeredGMeta,
        offeredG.isAcceptableOrUnknown(data['offered_g']!, _offeredGMeta),
      );
    }
    if (data.containsKey('leftover_g')) {
      context.handle(
        _leftoverGMeta,
        leftoverG.isAcceptableOrUnknown(data['leftover_g']!, _leftoverGMeta),
      );
    }
    if (data.containsKey('consumed_g')) {
      context.handle(
        _consumedGMeta,
        consumedG.isAcceptableOrUnknown(data['consumed_g']!, _consumedGMeta),
      );
    }
    if (data.containsKey('consumed_known')) {
      context.handle(
        _consumedKnownMeta,
        consumedKnown.isAcceptableOrUnknown(
          data['consumed_known']!,
          _consumedKnownMeta,
        ),
      );
    }
    if (data.containsKey('recorded_at')) {
      context.handle(
        _recordedAtMeta,
        recordedAt.isAcceptableOrUnknown(data['recorded_at']!, _recordedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_recordedAtMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FeedingRecordRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FeedingRecordRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      catId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cat_id'],
      )!,
      foodId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}food_id'],
      ),
      foodType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}food_type'],
      )!,
      brandSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}brand_snapshot'],
      ),
      foodNameSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}food_name_snapshot'],
      ),
      offeredG: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}offered_g'],
      ),
      leftoverG: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}leftover_g'],
      ),
      consumedG: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}consumed_g'],
      ),
      consumedKnown: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}consumed_known'],
      )!,
      recordedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}recorded_at'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $FeedingRecordsTable createAlias(String alias) {
    return $FeedingRecordsTable(attachedDatabase, alias);
  }
}

class FeedingRecordRow extends DataClass
    implements Insertable<FeedingRecordRow> {
  final int id;
  final int catId;
  final int? foodId;
  final String foodType;
  final String? brandSnapshot;
  final String? foodNameSnapshot;
  final double? offeredG;
  final double? leftoverG;
  final double? consumedG;

  /// false 表示摄入量未知，此时 [consumedG] 必须保持 null。
  final bool consumedKnown;
  final int recordedAt;
  final String? note;
  final int createdAt;
  final int updatedAt;
  const FeedingRecordRow({
    required this.id,
    required this.catId,
    this.foodId,
    required this.foodType,
    this.brandSnapshot,
    this.foodNameSnapshot,
    this.offeredG,
    this.leftoverG,
    this.consumedG,
    required this.consumedKnown,
    required this.recordedAt,
    this.note,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['cat_id'] = Variable<int>(catId);
    if (!nullToAbsent || foodId != null) {
      map['food_id'] = Variable<int>(foodId);
    }
    map['food_type'] = Variable<String>(foodType);
    if (!nullToAbsent || brandSnapshot != null) {
      map['brand_snapshot'] = Variable<String>(brandSnapshot);
    }
    if (!nullToAbsent || foodNameSnapshot != null) {
      map['food_name_snapshot'] = Variable<String>(foodNameSnapshot);
    }
    if (!nullToAbsent || offeredG != null) {
      map['offered_g'] = Variable<double>(offeredG);
    }
    if (!nullToAbsent || leftoverG != null) {
      map['leftover_g'] = Variable<double>(leftoverG);
    }
    if (!nullToAbsent || consumedG != null) {
      map['consumed_g'] = Variable<double>(consumedG);
    }
    map['consumed_known'] = Variable<bool>(consumedKnown);
    map['recorded_at'] = Variable<int>(recordedAt);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  FeedingRecordsCompanion toCompanion(bool nullToAbsent) {
    return FeedingRecordsCompanion(
      id: Value(id),
      catId: Value(catId),
      foodId: foodId == null && nullToAbsent
          ? const Value.absent()
          : Value(foodId),
      foodType: Value(foodType),
      brandSnapshot: brandSnapshot == null && nullToAbsent
          ? const Value.absent()
          : Value(brandSnapshot),
      foodNameSnapshot: foodNameSnapshot == null && nullToAbsent
          ? const Value.absent()
          : Value(foodNameSnapshot),
      offeredG: offeredG == null && nullToAbsent
          ? const Value.absent()
          : Value(offeredG),
      leftoverG: leftoverG == null && nullToAbsent
          ? const Value.absent()
          : Value(leftoverG),
      consumedG: consumedG == null && nullToAbsent
          ? const Value.absent()
          : Value(consumedG),
      consumedKnown: Value(consumedKnown),
      recordedAt: Value(recordedAt),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory FeedingRecordRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FeedingRecordRow(
      id: serializer.fromJson<int>(json['id']),
      catId: serializer.fromJson<int>(json['catId']),
      foodId: serializer.fromJson<int?>(json['foodId']),
      foodType: serializer.fromJson<String>(json['foodType']),
      brandSnapshot: serializer.fromJson<String?>(json['brandSnapshot']),
      foodNameSnapshot: serializer.fromJson<String?>(json['foodNameSnapshot']),
      offeredG: serializer.fromJson<double?>(json['offeredG']),
      leftoverG: serializer.fromJson<double?>(json['leftoverG']),
      consumedG: serializer.fromJson<double?>(json['consumedG']),
      consumedKnown: serializer.fromJson<bool>(json['consumedKnown']),
      recordedAt: serializer.fromJson<int>(json['recordedAt']),
      note: serializer.fromJson<String?>(json['note']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'catId': serializer.toJson<int>(catId),
      'foodId': serializer.toJson<int?>(foodId),
      'foodType': serializer.toJson<String>(foodType),
      'brandSnapshot': serializer.toJson<String?>(brandSnapshot),
      'foodNameSnapshot': serializer.toJson<String?>(foodNameSnapshot),
      'offeredG': serializer.toJson<double?>(offeredG),
      'leftoverG': serializer.toJson<double?>(leftoverG),
      'consumedG': serializer.toJson<double?>(consumedG),
      'consumedKnown': serializer.toJson<bool>(consumedKnown),
      'recordedAt': serializer.toJson<int>(recordedAt),
      'note': serializer.toJson<String?>(note),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  FeedingRecordRow copyWith({
    int? id,
    int? catId,
    Value<int?> foodId = const Value.absent(),
    String? foodType,
    Value<String?> brandSnapshot = const Value.absent(),
    Value<String?> foodNameSnapshot = const Value.absent(),
    Value<double?> offeredG = const Value.absent(),
    Value<double?> leftoverG = const Value.absent(),
    Value<double?> consumedG = const Value.absent(),
    bool? consumedKnown,
    int? recordedAt,
    Value<String?> note = const Value.absent(),
    int? createdAt,
    int? updatedAt,
  }) => FeedingRecordRow(
    id: id ?? this.id,
    catId: catId ?? this.catId,
    foodId: foodId.present ? foodId.value : this.foodId,
    foodType: foodType ?? this.foodType,
    brandSnapshot: brandSnapshot.present
        ? brandSnapshot.value
        : this.brandSnapshot,
    foodNameSnapshot: foodNameSnapshot.present
        ? foodNameSnapshot.value
        : this.foodNameSnapshot,
    offeredG: offeredG.present ? offeredG.value : this.offeredG,
    leftoverG: leftoverG.present ? leftoverG.value : this.leftoverG,
    consumedG: consumedG.present ? consumedG.value : this.consumedG,
    consumedKnown: consumedKnown ?? this.consumedKnown,
    recordedAt: recordedAt ?? this.recordedAt,
    note: note.present ? note.value : this.note,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  FeedingRecordRow copyWithCompanion(FeedingRecordsCompanion data) {
    return FeedingRecordRow(
      id: data.id.present ? data.id.value : this.id,
      catId: data.catId.present ? data.catId.value : this.catId,
      foodId: data.foodId.present ? data.foodId.value : this.foodId,
      foodType: data.foodType.present ? data.foodType.value : this.foodType,
      brandSnapshot: data.brandSnapshot.present
          ? data.brandSnapshot.value
          : this.brandSnapshot,
      foodNameSnapshot: data.foodNameSnapshot.present
          ? data.foodNameSnapshot.value
          : this.foodNameSnapshot,
      offeredG: data.offeredG.present ? data.offeredG.value : this.offeredG,
      leftoverG: data.leftoverG.present ? data.leftoverG.value : this.leftoverG,
      consumedG: data.consumedG.present ? data.consumedG.value : this.consumedG,
      consumedKnown: data.consumedKnown.present
          ? data.consumedKnown.value
          : this.consumedKnown,
      recordedAt: data.recordedAt.present
          ? data.recordedAt.value
          : this.recordedAt,
      note: data.note.present ? data.note.value : this.note,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FeedingRecordRow(')
          ..write('id: $id, ')
          ..write('catId: $catId, ')
          ..write('foodId: $foodId, ')
          ..write('foodType: $foodType, ')
          ..write('brandSnapshot: $brandSnapshot, ')
          ..write('foodNameSnapshot: $foodNameSnapshot, ')
          ..write('offeredG: $offeredG, ')
          ..write('leftoverG: $leftoverG, ')
          ..write('consumedG: $consumedG, ')
          ..write('consumedKnown: $consumedKnown, ')
          ..write('recordedAt: $recordedAt, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    catId,
    foodId,
    foodType,
    brandSnapshot,
    foodNameSnapshot,
    offeredG,
    leftoverG,
    consumedG,
    consumedKnown,
    recordedAt,
    note,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FeedingRecordRow &&
          other.id == this.id &&
          other.catId == this.catId &&
          other.foodId == this.foodId &&
          other.foodType == this.foodType &&
          other.brandSnapshot == this.brandSnapshot &&
          other.foodNameSnapshot == this.foodNameSnapshot &&
          other.offeredG == this.offeredG &&
          other.leftoverG == this.leftoverG &&
          other.consumedG == this.consumedG &&
          other.consumedKnown == this.consumedKnown &&
          other.recordedAt == this.recordedAt &&
          other.note == this.note &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class FeedingRecordsCompanion extends UpdateCompanion<FeedingRecordRow> {
  final Value<int> id;
  final Value<int> catId;
  final Value<int?> foodId;
  final Value<String> foodType;
  final Value<String?> brandSnapshot;
  final Value<String?> foodNameSnapshot;
  final Value<double?> offeredG;
  final Value<double?> leftoverG;
  final Value<double?> consumedG;
  final Value<bool> consumedKnown;
  final Value<int> recordedAt;
  final Value<String?> note;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  const FeedingRecordsCompanion({
    this.id = const Value.absent(),
    this.catId = const Value.absent(),
    this.foodId = const Value.absent(),
    this.foodType = const Value.absent(),
    this.brandSnapshot = const Value.absent(),
    this.foodNameSnapshot = const Value.absent(),
    this.offeredG = const Value.absent(),
    this.leftoverG = const Value.absent(),
    this.consumedG = const Value.absent(),
    this.consumedKnown = const Value.absent(),
    this.recordedAt = const Value.absent(),
    this.note = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  FeedingRecordsCompanion.insert({
    this.id = const Value.absent(),
    required int catId,
    this.foodId = const Value.absent(),
    required String foodType,
    this.brandSnapshot = const Value.absent(),
    this.foodNameSnapshot = const Value.absent(),
    this.offeredG = const Value.absent(),
    this.leftoverG = const Value.absent(),
    this.consumedG = const Value.absent(),
    this.consumedKnown = const Value.absent(),
    required int recordedAt,
    this.note = const Value.absent(),
    required int createdAt,
    required int updatedAt,
  }) : catId = Value(catId),
       foodType = Value(foodType),
       recordedAt = Value(recordedAt),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<FeedingRecordRow> custom({
    Expression<int>? id,
    Expression<int>? catId,
    Expression<int>? foodId,
    Expression<String>? foodType,
    Expression<String>? brandSnapshot,
    Expression<String>? foodNameSnapshot,
    Expression<double>? offeredG,
    Expression<double>? leftoverG,
    Expression<double>? consumedG,
    Expression<bool>? consumedKnown,
    Expression<int>? recordedAt,
    Expression<String>? note,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (catId != null) 'cat_id': catId,
      if (foodId != null) 'food_id': foodId,
      if (foodType != null) 'food_type': foodType,
      if (brandSnapshot != null) 'brand_snapshot': brandSnapshot,
      if (foodNameSnapshot != null) 'food_name_snapshot': foodNameSnapshot,
      if (offeredG != null) 'offered_g': offeredG,
      if (leftoverG != null) 'leftover_g': leftoverG,
      if (consumedG != null) 'consumed_g': consumedG,
      if (consumedKnown != null) 'consumed_known': consumedKnown,
      if (recordedAt != null) 'recorded_at': recordedAt,
      if (note != null) 'note': note,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  FeedingRecordsCompanion copyWith({
    Value<int>? id,
    Value<int>? catId,
    Value<int?>? foodId,
    Value<String>? foodType,
    Value<String?>? brandSnapshot,
    Value<String?>? foodNameSnapshot,
    Value<double?>? offeredG,
    Value<double?>? leftoverG,
    Value<double?>? consumedG,
    Value<bool>? consumedKnown,
    Value<int>? recordedAt,
    Value<String?>? note,
    Value<int>? createdAt,
    Value<int>? updatedAt,
  }) {
    return FeedingRecordsCompanion(
      id: id ?? this.id,
      catId: catId ?? this.catId,
      foodId: foodId ?? this.foodId,
      foodType: foodType ?? this.foodType,
      brandSnapshot: brandSnapshot ?? this.brandSnapshot,
      foodNameSnapshot: foodNameSnapshot ?? this.foodNameSnapshot,
      offeredG: offeredG ?? this.offeredG,
      leftoverG: leftoverG ?? this.leftoverG,
      consumedG: consumedG ?? this.consumedG,
      consumedKnown: consumedKnown ?? this.consumedKnown,
      recordedAt: recordedAt ?? this.recordedAt,
      note: note ?? this.note,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (catId.present) {
      map['cat_id'] = Variable<int>(catId.value);
    }
    if (foodId.present) {
      map['food_id'] = Variable<int>(foodId.value);
    }
    if (foodType.present) {
      map['food_type'] = Variable<String>(foodType.value);
    }
    if (brandSnapshot.present) {
      map['brand_snapshot'] = Variable<String>(brandSnapshot.value);
    }
    if (foodNameSnapshot.present) {
      map['food_name_snapshot'] = Variable<String>(foodNameSnapshot.value);
    }
    if (offeredG.present) {
      map['offered_g'] = Variable<double>(offeredG.value);
    }
    if (leftoverG.present) {
      map['leftover_g'] = Variable<double>(leftoverG.value);
    }
    if (consumedG.present) {
      map['consumed_g'] = Variable<double>(consumedG.value);
    }
    if (consumedKnown.present) {
      map['consumed_known'] = Variable<bool>(consumedKnown.value);
    }
    if (recordedAt.present) {
      map['recorded_at'] = Variable<int>(recordedAt.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FeedingRecordsCompanion(')
          ..write('id: $id, ')
          ..write('catId: $catId, ')
          ..write('foodId: $foodId, ')
          ..write('foodType: $foodType, ')
          ..write('brandSnapshot: $brandSnapshot, ')
          ..write('foodNameSnapshot: $foodNameSnapshot, ')
          ..write('offeredG: $offeredG, ')
          ..write('leftoverG: $leftoverG, ')
          ..write('consumedG: $consumedG, ')
          ..write('consumedKnown: $consumedKnown, ')
          ..write('recordedAt: $recordedAt, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $WaterRecordsTable extends WaterRecords
    with TableInfo<$WaterRecordsTable, WaterRecordRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WaterRecordsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _catIdMeta = const VerificationMeta('catId');
  @override
  late final GeneratedColumn<int> catId = GeneratedColumn<int>(
    'cat_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES cats (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _amountMlMeta = const VerificationMeta(
    'amountMl',
  );
  @override
  late final GeneratedColumn<double> amountMl = GeneratedColumn<double>(
    'amount_ml',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('DIRECT'),
  );
  static const VerificationMeta _measuredMeta = const VerificationMeta(
    'measured',
  );
  @override
  late final GeneratedColumn<bool> measured = GeneratedColumn<bool>(
    'measured',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("measured" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _recordedAtMeta = const VerificationMeta(
    'recordedAt',
  );
  @override
  late final GeneratedColumn<int> recordedAt = GeneratedColumn<int>(
    'recorded_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    catId,
    amountMl,
    source,
    measured,
    recordedAt,
    note,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'water_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<WaterRecordRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('cat_id')) {
      context.handle(
        _catIdMeta,
        catId.isAcceptableOrUnknown(data['cat_id']!, _catIdMeta),
      );
    } else if (isInserting) {
      context.missing(_catIdMeta);
    }
    if (data.containsKey('amount_ml')) {
      context.handle(
        _amountMlMeta,
        amountMl.isAcceptableOrUnknown(data['amount_ml']!, _amountMlMeta),
      );
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    }
    if (data.containsKey('measured')) {
      context.handle(
        _measuredMeta,
        measured.isAcceptableOrUnknown(data['measured']!, _measuredMeta),
      );
    }
    if (data.containsKey('recorded_at')) {
      context.handle(
        _recordedAtMeta,
        recordedAt.isAcceptableOrUnknown(data['recorded_at']!, _recordedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_recordedAtMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WaterRecordRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WaterRecordRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      catId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cat_id'],
      )!,
      amountMl: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}amount_ml'],
      ),
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      )!,
      measured: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}measured'],
      )!,
      recordedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}recorded_at'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $WaterRecordsTable createAlias(String alias) {
    return $WaterRecordsTable(attachedDatabase, alias);
  }
}

class WaterRecordRow extends DataClass implements Insertable<WaterRecordRow> {
  final int id;
  final int catId;
  final double? amountMl;

  /// DIRECT / WET_FOOD / OTHER
  final String source;

  /// false 表示用户没有实际测量，amount 可能为 null。
  final bool measured;
  final int recordedAt;
  final String? note;
  final int createdAt;
  const WaterRecordRow({
    required this.id,
    required this.catId,
    this.amountMl,
    required this.source,
    required this.measured,
    required this.recordedAt,
    this.note,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['cat_id'] = Variable<int>(catId);
    if (!nullToAbsent || amountMl != null) {
      map['amount_ml'] = Variable<double>(amountMl);
    }
    map['source'] = Variable<String>(source);
    map['measured'] = Variable<bool>(measured);
    map['recorded_at'] = Variable<int>(recordedAt);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    map['created_at'] = Variable<int>(createdAt);
    return map;
  }

  WaterRecordsCompanion toCompanion(bool nullToAbsent) {
    return WaterRecordsCompanion(
      id: Value(id),
      catId: Value(catId),
      amountMl: amountMl == null && nullToAbsent
          ? const Value.absent()
          : Value(amountMl),
      source: Value(source),
      measured: Value(measured),
      recordedAt: Value(recordedAt),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      createdAt: Value(createdAt),
    );
  }

  factory WaterRecordRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WaterRecordRow(
      id: serializer.fromJson<int>(json['id']),
      catId: serializer.fromJson<int>(json['catId']),
      amountMl: serializer.fromJson<double?>(json['amountMl']),
      source: serializer.fromJson<String>(json['source']),
      measured: serializer.fromJson<bool>(json['measured']),
      recordedAt: serializer.fromJson<int>(json['recordedAt']),
      note: serializer.fromJson<String?>(json['note']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'catId': serializer.toJson<int>(catId),
      'amountMl': serializer.toJson<double?>(amountMl),
      'source': serializer.toJson<String>(source),
      'measured': serializer.toJson<bool>(measured),
      'recordedAt': serializer.toJson<int>(recordedAt),
      'note': serializer.toJson<String?>(note),
      'createdAt': serializer.toJson<int>(createdAt),
    };
  }

  WaterRecordRow copyWith({
    int? id,
    int? catId,
    Value<double?> amountMl = const Value.absent(),
    String? source,
    bool? measured,
    int? recordedAt,
    Value<String?> note = const Value.absent(),
    int? createdAt,
  }) => WaterRecordRow(
    id: id ?? this.id,
    catId: catId ?? this.catId,
    amountMl: amountMl.present ? amountMl.value : this.amountMl,
    source: source ?? this.source,
    measured: measured ?? this.measured,
    recordedAt: recordedAt ?? this.recordedAt,
    note: note.present ? note.value : this.note,
    createdAt: createdAt ?? this.createdAt,
  );
  WaterRecordRow copyWithCompanion(WaterRecordsCompanion data) {
    return WaterRecordRow(
      id: data.id.present ? data.id.value : this.id,
      catId: data.catId.present ? data.catId.value : this.catId,
      amountMl: data.amountMl.present ? data.amountMl.value : this.amountMl,
      source: data.source.present ? data.source.value : this.source,
      measured: data.measured.present ? data.measured.value : this.measured,
      recordedAt: data.recordedAt.present
          ? data.recordedAt.value
          : this.recordedAt,
      note: data.note.present ? data.note.value : this.note,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WaterRecordRow(')
          ..write('id: $id, ')
          ..write('catId: $catId, ')
          ..write('amountMl: $amountMl, ')
          ..write('source: $source, ')
          ..write('measured: $measured, ')
          ..write('recordedAt: $recordedAt, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    catId,
    amountMl,
    source,
    measured,
    recordedAt,
    note,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WaterRecordRow &&
          other.id == this.id &&
          other.catId == this.catId &&
          other.amountMl == this.amountMl &&
          other.source == this.source &&
          other.measured == this.measured &&
          other.recordedAt == this.recordedAt &&
          other.note == this.note &&
          other.createdAt == this.createdAt);
}

class WaterRecordsCompanion extends UpdateCompanion<WaterRecordRow> {
  final Value<int> id;
  final Value<int> catId;
  final Value<double?> amountMl;
  final Value<String> source;
  final Value<bool> measured;
  final Value<int> recordedAt;
  final Value<String?> note;
  final Value<int> createdAt;
  const WaterRecordsCompanion({
    this.id = const Value.absent(),
    this.catId = const Value.absent(),
    this.amountMl = const Value.absent(),
    this.source = const Value.absent(),
    this.measured = const Value.absent(),
    this.recordedAt = const Value.absent(),
    this.note = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  WaterRecordsCompanion.insert({
    this.id = const Value.absent(),
    required int catId,
    this.amountMl = const Value.absent(),
    this.source = const Value.absent(),
    this.measured = const Value.absent(),
    required int recordedAt,
    this.note = const Value.absent(),
    required int createdAt,
  }) : catId = Value(catId),
       recordedAt = Value(recordedAt),
       createdAt = Value(createdAt);
  static Insertable<WaterRecordRow> custom({
    Expression<int>? id,
    Expression<int>? catId,
    Expression<double>? amountMl,
    Expression<String>? source,
    Expression<bool>? measured,
    Expression<int>? recordedAt,
    Expression<String>? note,
    Expression<int>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (catId != null) 'cat_id': catId,
      if (amountMl != null) 'amount_ml': amountMl,
      if (source != null) 'source': source,
      if (measured != null) 'measured': measured,
      if (recordedAt != null) 'recorded_at': recordedAt,
      if (note != null) 'note': note,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  WaterRecordsCompanion copyWith({
    Value<int>? id,
    Value<int>? catId,
    Value<double?>? amountMl,
    Value<String>? source,
    Value<bool>? measured,
    Value<int>? recordedAt,
    Value<String?>? note,
    Value<int>? createdAt,
  }) {
    return WaterRecordsCompanion(
      id: id ?? this.id,
      catId: catId ?? this.catId,
      amountMl: amountMl ?? this.amountMl,
      source: source ?? this.source,
      measured: measured ?? this.measured,
      recordedAt: recordedAt ?? this.recordedAt,
      note: note ?? this.note,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (catId.present) {
      map['cat_id'] = Variable<int>(catId.value);
    }
    if (amountMl.present) {
      map['amount_ml'] = Variable<double>(amountMl.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (measured.present) {
      map['measured'] = Variable<bool>(measured.value);
    }
    if (recordedAt.present) {
      map['recorded_at'] = Variable<int>(recordedAt.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WaterRecordsCompanion(')
          ..write('id: $id, ')
          ..write('catId: $catId, ')
          ..write('amountMl: $amountMl, ')
          ..write('source: $source, ')
          ..write('measured: $measured, ')
          ..write('recordedAt: $recordedAt, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $LitterRecordsTable extends LitterRecords
    with TableInfo<$LitterRecordsTable, LitterRecordRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LitterRecordsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _catIdMeta = const VerificationMeta('catId');
  @override
  late final GeneratedColumn<int> catId = GeneratedColumn<int>(
    'cat_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES cats (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _litterTypeMeta = const VerificationMeta(
    'litterType',
  );
  @override
  late final GeneratedColumn<String> litterType = GeneratedColumn<String>(
    'litter_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _amountLevelMeta = const VerificationMeta(
    'amountLevel',
  );
  @override
  late final GeneratedColumn<String> amountLevel = GeneratedColumn<String>(
    'amount_level',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _colorMeta = const VerificationMeta('color');
  @override
  late final GeneratedColumn<String> color = GeneratedColumn<String>(
    'color',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _consistencyMeta = const VerificationMeta(
    'consistency',
  );
  @override
  late final GeneratedColumn<String> consistency = GeneratedColumn<String>(
    'consistency',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _abnormalFlagsJsonMeta = const VerificationMeta(
    'abnormalFlagsJson',
  );
  @override
  late final GeneratedColumn<String> abnormalFlagsJson =
      GeneratedColumn<String>(
        'abnormal_flags_json',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _recordedAtMeta = const VerificationMeta(
    'recordedAt',
  );
  @override
  late final GeneratedColumn<int> recordedAt = GeneratedColumn<int>(
    'recorded_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    catId,
    litterType,
    amountLevel,
    color,
    consistency,
    abnormalFlagsJson,
    recordedAt,
    note,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'litter_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<LitterRecordRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('cat_id')) {
      context.handle(
        _catIdMeta,
        catId.isAcceptableOrUnknown(data['cat_id']!, _catIdMeta),
      );
    } else if (isInserting) {
      context.missing(_catIdMeta);
    }
    if (data.containsKey('litter_type')) {
      context.handle(
        _litterTypeMeta,
        litterType.isAcceptableOrUnknown(data['litter_type']!, _litterTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_litterTypeMeta);
    }
    if (data.containsKey('amount_level')) {
      context.handle(
        _amountLevelMeta,
        amountLevel.isAcceptableOrUnknown(
          data['amount_level']!,
          _amountLevelMeta,
        ),
      );
    }
    if (data.containsKey('color')) {
      context.handle(
        _colorMeta,
        color.isAcceptableOrUnknown(data['color']!, _colorMeta),
      );
    }
    if (data.containsKey('consistency')) {
      context.handle(
        _consistencyMeta,
        consistency.isAcceptableOrUnknown(
          data['consistency']!,
          _consistencyMeta,
        ),
      );
    }
    if (data.containsKey('abnormal_flags_json')) {
      context.handle(
        _abnormalFlagsJsonMeta,
        abnormalFlagsJson.isAcceptableOrUnknown(
          data['abnormal_flags_json']!,
          _abnormalFlagsJsonMeta,
        ),
      );
    }
    if (data.containsKey('recorded_at')) {
      context.handle(
        _recordedAtMeta,
        recordedAt.isAcceptableOrUnknown(data['recorded_at']!, _recordedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_recordedAtMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LitterRecordRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LitterRecordRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      catId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cat_id'],
      )!,
      litterType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}litter_type'],
      )!,
      amountLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}amount_level'],
      ),
      color: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}color'],
      ),
      consistency: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}consistency'],
      ),
      abnormalFlagsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}abnormal_flags_json'],
      ),
      recordedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}recorded_at'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $LitterRecordsTable createAlias(String alias) {
    return $LitterRecordsTable(attachedDatabase, alias);
  }
}

class LitterRecordRow extends DataClass implements Insertable<LitterRecordRow> {
  final int id;
  final int catId;

  /// URINE / STOOL
  final String litterType;

  /// SMALL / NORMAL / LARGE / UNKNOWN
  final String? amountLevel;
  final String? color;

  /// FORMED / HARD / SOFT / PASTE / WATERY / UNKNOWN
  final String? consistency;
  final String? abnormalFlagsJson;
  final int recordedAt;
  final String? note;
  final int createdAt;
  const LitterRecordRow({
    required this.id,
    required this.catId,
    required this.litterType,
    this.amountLevel,
    this.color,
    this.consistency,
    this.abnormalFlagsJson,
    required this.recordedAt,
    this.note,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['cat_id'] = Variable<int>(catId);
    map['litter_type'] = Variable<String>(litterType);
    if (!nullToAbsent || amountLevel != null) {
      map['amount_level'] = Variable<String>(amountLevel);
    }
    if (!nullToAbsent || color != null) {
      map['color'] = Variable<String>(color);
    }
    if (!nullToAbsent || consistency != null) {
      map['consistency'] = Variable<String>(consistency);
    }
    if (!nullToAbsent || abnormalFlagsJson != null) {
      map['abnormal_flags_json'] = Variable<String>(abnormalFlagsJson);
    }
    map['recorded_at'] = Variable<int>(recordedAt);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    map['created_at'] = Variable<int>(createdAt);
    return map;
  }

  LitterRecordsCompanion toCompanion(bool nullToAbsent) {
    return LitterRecordsCompanion(
      id: Value(id),
      catId: Value(catId),
      litterType: Value(litterType),
      amountLevel: amountLevel == null && nullToAbsent
          ? const Value.absent()
          : Value(amountLevel),
      color: color == null && nullToAbsent
          ? const Value.absent()
          : Value(color),
      consistency: consistency == null && nullToAbsent
          ? const Value.absent()
          : Value(consistency),
      abnormalFlagsJson: abnormalFlagsJson == null && nullToAbsent
          ? const Value.absent()
          : Value(abnormalFlagsJson),
      recordedAt: Value(recordedAt),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      createdAt: Value(createdAt),
    );
  }

  factory LitterRecordRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LitterRecordRow(
      id: serializer.fromJson<int>(json['id']),
      catId: serializer.fromJson<int>(json['catId']),
      litterType: serializer.fromJson<String>(json['litterType']),
      amountLevel: serializer.fromJson<String?>(json['amountLevel']),
      color: serializer.fromJson<String?>(json['color']),
      consistency: serializer.fromJson<String?>(json['consistency']),
      abnormalFlagsJson: serializer.fromJson<String?>(
        json['abnormalFlagsJson'],
      ),
      recordedAt: serializer.fromJson<int>(json['recordedAt']),
      note: serializer.fromJson<String?>(json['note']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'catId': serializer.toJson<int>(catId),
      'litterType': serializer.toJson<String>(litterType),
      'amountLevel': serializer.toJson<String?>(amountLevel),
      'color': serializer.toJson<String?>(color),
      'consistency': serializer.toJson<String?>(consistency),
      'abnormalFlagsJson': serializer.toJson<String?>(abnormalFlagsJson),
      'recordedAt': serializer.toJson<int>(recordedAt),
      'note': serializer.toJson<String?>(note),
      'createdAt': serializer.toJson<int>(createdAt),
    };
  }

  LitterRecordRow copyWith({
    int? id,
    int? catId,
    String? litterType,
    Value<String?> amountLevel = const Value.absent(),
    Value<String?> color = const Value.absent(),
    Value<String?> consistency = const Value.absent(),
    Value<String?> abnormalFlagsJson = const Value.absent(),
    int? recordedAt,
    Value<String?> note = const Value.absent(),
    int? createdAt,
  }) => LitterRecordRow(
    id: id ?? this.id,
    catId: catId ?? this.catId,
    litterType: litterType ?? this.litterType,
    amountLevel: amountLevel.present ? amountLevel.value : this.amountLevel,
    color: color.present ? color.value : this.color,
    consistency: consistency.present ? consistency.value : this.consistency,
    abnormalFlagsJson: abnormalFlagsJson.present
        ? abnormalFlagsJson.value
        : this.abnormalFlagsJson,
    recordedAt: recordedAt ?? this.recordedAt,
    note: note.present ? note.value : this.note,
    createdAt: createdAt ?? this.createdAt,
  );
  LitterRecordRow copyWithCompanion(LitterRecordsCompanion data) {
    return LitterRecordRow(
      id: data.id.present ? data.id.value : this.id,
      catId: data.catId.present ? data.catId.value : this.catId,
      litterType: data.litterType.present
          ? data.litterType.value
          : this.litterType,
      amountLevel: data.amountLevel.present
          ? data.amountLevel.value
          : this.amountLevel,
      color: data.color.present ? data.color.value : this.color,
      consistency: data.consistency.present
          ? data.consistency.value
          : this.consistency,
      abnormalFlagsJson: data.abnormalFlagsJson.present
          ? data.abnormalFlagsJson.value
          : this.abnormalFlagsJson,
      recordedAt: data.recordedAt.present
          ? data.recordedAt.value
          : this.recordedAt,
      note: data.note.present ? data.note.value : this.note,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LitterRecordRow(')
          ..write('id: $id, ')
          ..write('catId: $catId, ')
          ..write('litterType: $litterType, ')
          ..write('amountLevel: $amountLevel, ')
          ..write('color: $color, ')
          ..write('consistency: $consistency, ')
          ..write('abnormalFlagsJson: $abnormalFlagsJson, ')
          ..write('recordedAt: $recordedAt, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    catId,
    litterType,
    amountLevel,
    color,
    consistency,
    abnormalFlagsJson,
    recordedAt,
    note,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LitterRecordRow &&
          other.id == this.id &&
          other.catId == this.catId &&
          other.litterType == this.litterType &&
          other.amountLevel == this.amountLevel &&
          other.color == this.color &&
          other.consistency == this.consistency &&
          other.abnormalFlagsJson == this.abnormalFlagsJson &&
          other.recordedAt == this.recordedAt &&
          other.note == this.note &&
          other.createdAt == this.createdAt);
}

class LitterRecordsCompanion extends UpdateCompanion<LitterRecordRow> {
  final Value<int> id;
  final Value<int> catId;
  final Value<String> litterType;
  final Value<String?> amountLevel;
  final Value<String?> color;
  final Value<String?> consistency;
  final Value<String?> abnormalFlagsJson;
  final Value<int> recordedAt;
  final Value<String?> note;
  final Value<int> createdAt;
  const LitterRecordsCompanion({
    this.id = const Value.absent(),
    this.catId = const Value.absent(),
    this.litterType = const Value.absent(),
    this.amountLevel = const Value.absent(),
    this.color = const Value.absent(),
    this.consistency = const Value.absent(),
    this.abnormalFlagsJson = const Value.absent(),
    this.recordedAt = const Value.absent(),
    this.note = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  LitterRecordsCompanion.insert({
    this.id = const Value.absent(),
    required int catId,
    required String litterType,
    this.amountLevel = const Value.absent(),
    this.color = const Value.absent(),
    this.consistency = const Value.absent(),
    this.abnormalFlagsJson = const Value.absent(),
    required int recordedAt,
    this.note = const Value.absent(),
    required int createdAt,
  }) : catId = Value(catId),
       litterType = Value(litterType),
       recordedAt = Value(recordedAt),
       createdAt = Value(createdAt);
  static Insertable<LitterRecordRow> custom({
    Expression<int>? id,
    Expression<int>? catId,
    Expression<String>? litterType,
    Expression<String>? amountLevel,
    Expression<String>? color,
    Expression<String>? consistency,
    Expression<String>? abnormalFlagsJson,
    Expression<int>? recordedAt,
    Expression<String>? note,
    Expression<int>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (catId != null) 'cat_id': catId,
      if (litterType != null) 'litter_type': litterType,
      if (amountLevel != null) 'amount_level': amountLevel,
      if (color != null) 'color': color,
      if (consistency != null) 'consistency': consistency,
      if (abnormalFlagsJson != null) 'abnormal_flags_json': abnormalFlagsJson,
      if (recordedAt != null) 'recorded_at': recordedAt,
      if (note != null) 'note': note,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  LitterRecordsCompanion copyWith({
    Value<int>? id,
    Value<int>? catId,
    Value<String>? litterType,
    Value<String?>? amountLevel,
    Value<String?>? color,
    Value<String?>? consistency,
    Value<String?>? abnormalFlagsJson,
    Value<int>? recordedAt,
    Value<String?>? note,
    Value<int>? createdAt,
  }) {
    return LitterRecordsCompanion(
      id: id ?? this.id,
      catId: catId ?? this.catId,
      litterType: litterType ?? this.litterType,
      amountLevel: amountLevel ?? this.amountLevel,
      color: color ?? this.color,
      consistency: consistency ?? this.consistency,
      abnormalFlagsJson: abnormalFlagsJson ?? this.abnormalFlagsJson,
      recordedAt: recordedAt ?? this.recordedAt,
      note: note ?? this.note,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (catId.present) {
      map['cat_id'] = Variable<int>(catId.value);
    }
    if (litterType.present) {
      map['litter_type'] = Variable<String>(litterType.value);
    }
    if (amountLevel.present) {
      map['amount_level'] = Variable<String>(amountLevel.value);
    }
    if (color.present) {
      map['color'] = Variable<String>(color.value);
    }
    if (consistency.present) {
      map['consistency'] = Variable<String>(consistency.value);
    }
    if (abnormalFlagsJson.present) {
      map['abnormal_flags_json'] = Variable<String>(abnormalFlagsJson.value);
    }
    if (recordedAt.present) {
      map['recorded_at'] = Variable<int>(recordedAt.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LitterRecordsCompanion(')
          ..write('id: $id, ')
          ..write('catId: $catId, ')
          ..write('litterType: $litterType, ')
          ..write('amountLevel: $amountLevel, ')
          ..write('color: $color, ')
          ..write('consistency: $consistency, ')
          ..write('abnormalFlagsJson: $abnormalFlagsJson, ')
          ..write('recordedAt: $recordedAt, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $WeightRecordsTable extends WeightRecords
    with TableInfo<$WeightRecordsTable, WeightRecordRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WeightRecordsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _catIdMeta = const VerificationMeta('catId');
  @override
  late final GeneratedColumn<int> catId = GeneratedColumn<int>(
    'cat_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES cats (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _weightKgMeta = const VerificationMeta(
    'weightKg',
  );
  @override
  late final GeneratedColumn<double> weightKg = GeneratedColumn<double>(
    'weight_kg',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _recordedAtMeta = const VerificationMeta(
    'recordedAt',
  );
  @override
  late final GeneratedColumn<int> recordedAt = GeneratedColumn<int>(
    'recorded_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    catId,
    weightKg,
    recordedAt,
    note,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'weight_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<WeightRecordRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('cat_id')) {
      context.handle(
        _catIdMeta,
        catId.isAcceptableOrUnknown(data['cat_id']!, _catIdMeta),
      );
    } else if (isInserting) {
      context.missing(_catIdMeta);
    }
    if (data.containsKey('weight_kg')) {
      context.handle(
        _weightKgMeta,
        weightKg.isAcceptableOrUnknown(data['weight_kg']!, _weightKgMeta),
      );
    } else if (isInserting) {
      context.missing(_weightKgMeta);
    }
    if (data.containsKey('recorded_at')) {
      context.handle(
        _recordedAtMeta,
        recordedAt.isAcceptableOrUnknown(data['recorded_at']!, _recordedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_recordedAtMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WeightRecordRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WeightRecordRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      catId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cat_id'],
      )!,
      weightKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}weight_kg'],
      )!,
      recordedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}recorded_at'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $WeightRecordsTable createAlias(String alias) {
    return $WeightRecordsTable(attachedDatabase, alias);
  }
}

class WeightRecordRow extends DataClass implements Insertable<WeightRecordRow> {
  final int id;
  final int catId;
  final double weightKg;
  final int recordedAt;
  final String? note;
  final int createdAt;
  const WeightRecordRow({
    required this.id,
    required this.catId,
    required this.weightKg,
    required this.recordedAt,
    this.note,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['cat_id'] = Variable<int>(catId);
    map['weight_kg'] = Variable<double>(weightKg);
    map['recorded_at'] = Variable<int>(recordedAt);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    map['created_at'] = Variable<int>(createdAt);
    return map;
  }

  WeightRecordsCompanion toCompanion(bool nullToAbsent) {
    return WeightRecordsCompanion(
      id: Value(id),
      catId: Value(catId),
      weightKg: Value(weightKg),
      recordedAt: Value(recordedAt),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      createdAt: Value(createdAt),
    );
  }

  factory WeightRecordRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WeightRecordRow(
      id: serializer.fromJson<int>(json['id']),
      catId: serializer.fromJson<int>(json['catId']),
      weightKg: serializer.fromJson<double>(json['weightKg']),
      recordedAt: serializer.fromJson<int>(json['recordedAt']),
      note: serializer.fromJson<String?>(json['note']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'catId': serializer.toJson<int>(catId),
      'weightKg': serializer.toJson<double>(weightKg),
      'recordedAt': serializer.toJson<int>(recordedAt),
      'note': serializer.toJson<String?>(note),
      'createdAt': serializer.toJson<int>(createdAt),
    };
  }

  WeightRecordRow copyWith({
    int? id,
    int? catId,
    double? weightKg,
    int? recordedAt,
    Value<String?> note = const Value.absent(),
    int? createdAt,
  }) => WeightRecordRow(
    id: id ?? this.id,
    catId: catId ?? this.catId,
    weightKg: weightKg ?? this.weightKg,
    recordedAt: recordedAt ?? this.recordedAt,
    note: note.present ? note.value : this.note,
    createdAt: createdAt ?? this.createdAt,
  );
  WeightRecordRow copyWithCompanion(WeightRecordsCompanion data) {
    return WeightRecordRow(
      id: data.id.present ? data.id.value : this.id,
      catId: data.catId.present ? data.catId.value : this.catId,
      weightKg: data.weightKg.present ? data.weightKg.value : this.weightKg,
      recordedAt: data.recordedAt.present
          ? data.recordedAt.value
          : this.recordedAt,
      note: data.note.present ? data.note.value : this.note,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WeightRecordRow(')
          ..write('id: $id, ')
          ..write('catId: $catId, ')
          ..write('weightKg: $weightKg, ')
          ..write('recordedAt: $recordedAt, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, catId, weightKg, recordedAt, note, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WeightRecordRow &&
          other.id == this.id &&
          other.catId == this.catId &&
          other.weightKg == this.weightKg &&
          other.recordedAt == this.recordedAt &&
          other.note == this.note &&
          other.createdAt == this.createdAt);
}

class WeightRecordsCompanion extends UpdateCompanion<WeightRecordRow> {
  final Value<int> id;
  final Value<int> catId;
  final Value<double> weightKg;
  final Value<int> recordedAt;
  final Value<String?> note;
  final Value<int> createdAt;
  const WeightRecordsCompanion({
    this.id = const Value.absent(),
    this.catId = const Value.absent(),
    this.weightKg = const Value.absent(),
    this.recordedAt = const Value.absent(),
    this.note = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  WeightRecordsCompanion.insert({
    this.id = const Value.absent(),
    required int catId,
    required double weightKg,
    required int recordedAt,
    this.note = const Value.absent(),
    required int createdAt,
  }) : catId = Value(catId),
       weightKg = Value(weightKg),
       recordedAt = Value(recordedAt),
       createdAt = Value(createdAt);
  static Insertable<WeightRecordRow> custom({
    Expression<int>? id,
    Expression<int>? catId,
    Expression<double>? weightKg,
    Expression<int>? recordedAt,
    Expression<String>? note,
    Expression<int>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (catId != null) 'cat_id': catId,
      if (weightKg != null) 'weight_kg': weightKg,
      if (recordedAt != null) 'recorded_at': recordedAt,
      if (note != null) 'note': note,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  WeightRecordsCompanion copyWith({
    Value<int>? id,
    Value<int>? catId,
    Value<double>? weightKg,
    Value<int>? recordedAt,
    Value<String?>? note,
    Value<int>? createdAt,
  }) {
    return WeightRecordsCompanion(
      id: id ?? this.id,
      catId: catId ?? this.catId,
      weightKg: weightKg ?? this.weightKg,
      recordedAt: recordedAt ?? this.recordedAt,
      note: note ?? this.note,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (catId.present) {
      map['cat_id'] = Variable<int>(catId.value);
    }
    if (weightKg.present) {
      map['weight_kg'] = Variable<double>(weightKg.value);
    }
    if (recordedAt.present) {
      map['recorded_at'] = Variable<int>(recordedAt.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WeightRecordsCompanion(')
          ..write('id: $id, ')
          ..write('catId: $catId, ')
          ..write('weightKg: $weightKg, ')
          ..write('recordedAt: $recordedAt, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $MedicationsTable extends Medications
    with TableInfo<$MedicationsTable, MedicationRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MedicationsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _catIdMeta = const VerificationMeta('catId');
  @override
  late final GeneratedColumn<int> catId = GeneratedColumn<int>(
    'cat_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES cats (id) ON DELETE CASCADE',
    ),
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
  static const VerificationMeta _strengthMeta = const VerificationMeta(
    'strength',
  );
  @override
  late final GeneratedColumn<String> strength = GeneratedColumn<String>(
    'strength',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _defaultDoseMeta = const VerificationMeta(
    'defaultDose',
  );
  @override
  late final GeneratedColumn<String> defaultDose = GeneratedColumn<String>(
    'default_dose',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _routeMeta = const VerificationMeta('route');
  @override
  late final GeneratedColumn<String> route = GeneratedColumn<String>(
    'route',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _instructionsMeta = const VerificationMeta(
    'instructions',
  );
  @override
  late final GeneratedColumn<String> instructions = GeneratedColumn<String>(
    'instructions',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _prescribingVetMeta = const VerificationMeta(
    'prescribingVet',
  );
  @override
  late final GeneratedColumn<String> prescribingVet = GeneratedColumn<String>(
    'prescribing_vet',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    catId,
    name,
    strength,
    defaultDose,
    route,
    instructions,
    prescribingVet,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'medications';
  @override
  VerificationContext validateIntegrity(
    Insertable<MedicationRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('cat_id')) {
      context.handle(
        _catIdMeta,
        catId.isAcceptableOrUnknown(data['cat_id']!, _catIdMeta),
      );
    } else if (isInserting) {
      context.missing(_catIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('strength')) {
      context.handle(
        _strengthMeta,
        strength.isAcceptableOrUnknown(data['strength']!, _strengthMeta),
      );
    }
    if (data.containsKey('default_dose')) {
      context.handle(
        _defaultDoseMeta,
        defaultDose.isAcceptableOrUnknown(
          data['default_dose']!,
          _defaultDoseMeta,
        ),
      );
    }
    if (data.containsKey('route')) {
      context.handle(
        _routeMeta,
        route.isAcceptableOrUnknown(data['route']!, _routeMeta),
      );
    }
    if (data.containsKey('instructions')) {
      context.handle(
        _instructionsMeta,
        instructions.isAcceptableOrUnknown(
          data['instructions']!,
          _instructionsMeta,
        ),
      );
    }
    if (data.containsKey('prescribing_vet')) {
      context.handle(
        _prescribingVetMeta,
        prescribingVet.isAcceptableOrUnknown(
          data['prescribing_vet']!,
          _prescribingVetMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MedicationRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MedicationRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      catId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cat_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      strength: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}strength'],
      ),
      defaultDose: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}default_dose'],
      ),
      route: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}route'],
      ),
      instructions: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}instructions'],
      ),
      prescribingVet: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}prescribing_vet'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $MedicationsTable createAlias(String alias) {
    return $MedicationsTable(attachedDatabase, alias);
  }
}

class MedicationRow extends DataClass implements Insertable<MedicationRow> {
  final int id;
  final int catId;
  final String name;
  final String? strength;
  final String? defaultDose;
  final String? route;
  final String? instructions;
  final String? prescribingVet;
  final int createdAt;
  const MedicationRow({
    required this.id,
    required this.catId,
    required this.name,
    this.strength,
    this.defaultDose,
    this.route,
    this.instructions,
    this.prescribingVet,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['cat_id'] = Variable<int>(catId);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || strength != null) {
      map['strength'] = Variable<String>(strength);
    }
    if (!nullToAbsent || defaultDose != null) {
      map['default_dose'] = Variable<String>(defaultDose);
    }
    if (!nullToAbsent || route != null) {
      map['route'] = Variable<String>(route);
    }
    if (!nullToAbsent || instructions != null) {
      map['instructions'] = Variable<String>(instructions);
    }
    if (!nullToAbsent || prescribingVet != null) {
      map['prescribing_vet'] = Variable<String>(prescribingVet);
    }
    map['created_at'] = Variable<int>(createdAt);
    return map;
  }

  MedicationsCompanion toCompanion(bool nullToAbsent) {
    return MedicationsCompanion(
      id: Value(id),
      catId: Value(catId),
      name: Value(name),
      strength: strength == null && nullToAbsent
          ? const Value.absent()
          : Value(strength),
      defaultDose: defaultDose == null && nullToAbsent
          ? const Value.absent()
          : Value(defaultDose),
      route: route == null && nullToAbsent
          ? const Value.absent()
          : Value(route),
      instructions: instructions == null && nullToAbsent
          ? const Value.absent()
          : Value(instructions),
      prescribingVet: prescribingVet == null && nullToAbsent
          ? const Value.absent()
          : Value(prescribingVet),
      createdAt: Value(createdAt),
    );
  }

  factory MedicationRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MedicationRow(
      id: serializer.fromJson<int>(json['id']),
      catId: serializer.fromJson<int>(json['catId']),
      name: serializer.fromJson<String>(json['name']),
      strength: serializer.fromJson<String?>(json['strength']),
      defaultDose: serializer.fromJson<String?>(json['defaultDose']),
      route: serializer.fromJson<String?>(json['route']),
      instructions: serializer.fromJson<String?>(json['instructions']),
      prescribingVet: serializer.fromJson<String?>(json['prescribingVet']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'catId': serializer.toJson<int>(catId),
      'name': serializer.toJson<String>(name),
      'strength': serializer.toJson<String?>(strength),
      'defaultDose': serializer.toJson<String?>(defaultDose),
      'route': serializer.toJson<String?>(route),
      'instructions': serializer.toJson<String?>(instructions),
      'prescribingVet': serializer.toJson<String?>(prescribingVet),
      'createdAt': serializer.toJson<int>(createdAt),
    };
  }

  MedicationRow copyWith({
    int? id,
    int? catId,
    String? name,
    Value<String?> strength = const Value.absent(),
    Value<String?> defaultDose = const Value.absent(),
    Value<String?> route = const Value.absent(),
    Value<String?> instructions = const Value.absent(),
    Value<String?> prescribingVet = const Value.absent(),
    int? createdAt,
  }) => MedicationRow(
    id: id ?? this.id,
    catId: catId ?? this.catId,
    name: name ?? this.name,
    strength: strength.present ? strength.value : this.strength,
    defaultDose: defaultDose.present ? defaultDose.value : this.defaultDose,
    route: route.present ? route.value : this.route,
    instructions: instructions.present ? instructions.value : this.instructions,
    prescribingVet: prescribingVet.present
        ? prescribingVet.value
        : this.prescribingVet,
    createdAt: createdAt ?? this.createdAt,
  );
  MedicationRow copyWithCompanion(MedicationsCompanion data) {
    return MedicationRow(
      id: data.id.present ? data.id.value : this.id,
      catId: data.catId.present ? data.catId.value : this.catId,
      name: data.name.present ? data.name.value : this.name,
      strength: data.strength.present ? data.strength.value : this.strength,
      defaultDose: data.defaultDose.present
          ? data.defaultDose.value
          : this.defaultDose,
      route: data.route.present ? data.route.value : this.route,
      instructions: data.instructions.present
          ? data.instructions.value
          : this.instructions,
      prescribingVet: data.prescribingVet.present
          ? data.prescribingVet.value
          : this.prescribingVet,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MedicationRow(')
          ..write('id: $id, ')
          ..write('catId: $catId, ')
          ..write('name: $name, ')
          ..write('strength: $strength, ')
          ..write('defaultDose: $defaultDose, ')
          ..write('route: $route, ')
          ..write('instructions: $instructions, ')
          ..write('prescribingVet: $prescribingVet, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    catId,
    name,
    strength,
    defaultDose,
    route,
    instructions,
    prescribingVet,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MedicationRow &&
          other.id == this.id &&
          other.catId == this.catId &&
          other.name == this.name &&
          other.strength == this.strength &&
          other.defaultDose == this.defaultDose &&
          other.route == this.route &&
          other.instructions == this.instructions &&
          other.prescribingVet == this.prescribingVet &&
          other.createdAt == this.createdAt);
}

class MedicationsCompanion extends UpdateCompanion<MedicationRow> {
  final Value<int> id;
  final Value<int> catId;
  final Value<String> name;
  final Value<String?> strength;
  final Value<String?> defaultDose;
  final Value<String?> route;
  final Value<String?> instructions;
  final Value<String?> prescribingVet;
  final Value<int> createdAt;
  const MedicationsCompanion({
    this.id = const Value.absent(),
    this.catId = const Value.absent(),
    this.name = const Value.absent(),
    this.strength = const Value.absent(),
    this.defaultDose = const Value.absent(),
    this.route = const Value.absent(),
    this.instructions = const Value.absent(),
    this.prescribingVet = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  MedicationsCompanion.insert({
    this.id = const Value.absent(),
    required int catId,
    required String name,
    this.strength = const Value.absent(),
    this.defaultDose = const Value.absent(),
    this.route = const Value.absent(),
    this.instructions = const Value.absent(),
    this.prescribingVet = const Value.absent(),
    required int createdAt,
  }) : catId = Value(catId),
       name = Value(name),
       createdAt = Value(createdAt);
  static Insertable<MedicationRow> custom({
    Expression<int>? id,
    Expression<int>? catId,
    Expression<String>? name,
    Expression<String>? strength,
    Expression<String>? defaultDose,
    Expression<String>? route,
    Expression<String>? instructions,
    Expression<String>? prescribingVet,
    Expression<int>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (catId != null) 'cat_id': catId,
      if (name != null) 'name': name,
      if (strength != null) 'strength': strength,
      if (defaultDose != null) 'default_dose': defaultDose,
      if (route != null) 'route': route,
      if (instructions != null) 'instructions': instructions,
      if (prescribingVet != null) 'prescribing_vet': prescribingVet,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  MedicationsCompanion copyWith({
    Value<int>? id,
    Value<int>? catId,
    Value<String>? name,
    Value<String?>? strength,
    Value<String?>? defaultDose,
    Value<String?>? route,
    Value<String?>? instructions,
    Value<String?>? prescribingVet,
    Value<int>? createdAt,
  }) {
    return MedicationsCompanion(
      id: id ?? this.id,
      catId: catId ?? this.catId,
      name: name ?? this.name,
      strength: strength ?? this.strength,
      defaultDose: defaultDose ?? this.defaultDose,
      route: route ?? this.route,
      instructions: instructions ?? this.instructions,
      prescribingVet: prescribingVet ?? this.prescribingVet,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (catId.present) {
      map['cat_id'] = Variable<int>(catId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (strength.present) {
      map['strength'] = Variable<String>(strength.value);
    }
    if (defaultDose.present) {
      map['default_dose'] = Variable<String>(defaultDose.value);
    }
    if (route.present) {
      map['route'] = Variable<String>(route.value);
    }
    if (instructions.present) {
      map['instructions'] = Variable<String>(instructions.value);
    }
    if (prescribingVet.present) {
      map['prescribing_vet'] = Variable<String>(prescribingVet.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MedicationsCompanion(')
          ..write('id: $id, ')
          ..write('catId: $catId, ')
          ..write('name: $name, ')
          ..write('strength: $strength, ')
          ..write('defaultDose: $defaultDose, ')
          ..write('route: $route, ')
          ..write('instructions: $instructions, ')
          ..write('prescribingVet: $prescribingVet, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $MedicationRecordsTable extends MedicationRecords
    with TableInfo<$MedicationRecordsTable, MedicationRecordRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MedicationRecordsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _catIdMeta = const VerificationMeta('catId');
  @override
  late final GeneratedColumn<int> catId = GeneratedColumn<int>(
    'cat_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES cats (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _medicationIdMeta = const VerificationMeta(
    'medicationId',
  );
  @override
  late final GeneratedColumn<int> medicationId = GeneratedColumn<int>(
    'medication_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES medications (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _medicationNameSnapshotMeta =
      const VerificationMeta('medicationNameSnapshot');
  @override
  late final GeneratedColumn<String> medicationNameSnapshot =
      GeneratedColumn<String>(
        'medication_name_snapshot',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _doseValueMeta = const VerificationMeta(
    'doseValue',
  );
  @override
  late final GeneratedColumn<double> doseValue = GeneratedColumn<double>(
    'dose_value',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _doseUnitMeta = const VerificationMeta(
    'doseUnit',
  );
  @override
  late final GeneratedColumn<String> doseUnit = GeneratedColumn<String>(
    'dose_unit',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _routeMeta = const VerificationMeta('route');
  @override
  late final GeneratedColumn<String> route = GeneratedColumn<String>(
    'route',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('DONE'),
  );
  static const VerificationMeta _recordedAtMeta = const VerificationMeta(
    'recordedAt',
  );
  @override
  late final GeneratedColumn<int> recordedAt = GeneratedColumn<int>(
    'recorded_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    catId,
    medicationId,
    medicationNameSnapshot,
    doseValue,
    doseUnit,
    route,
    status,
    recordedAt,
    note,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'medication_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<MedicationRecordRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('cat_id')) {
      context.handle(
        _catIdMeta,
        catId.isAcceptableOrUnknown(data['cat_id']!, _catIdMeta),
      );
    } else if (isInserting) {
      context.missing(_catIdMeta);
    }
    if (data.containsKey('medication_id')) {
      context.handle(
        _medicationIdMeta,
        medicationId.isAcceptableOrUnknown(
          data['medication_id']!,
          _medicationIdMeta,
        ),
      );
    }
    if (data.containsKey('medication_name_snapshot')) {
      context.handle(
        _medicationNameSnapshotMeta,
        medicationNameSnapshot.isAcceptableOrUnknown(
          data['medication_name_snapshot']!,
          _medicationNameSnapshotMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_medicationNameSnapshotMeta);
    }
    if (data.containsKey('dose_value')) {
      context.handle(
        _doseValueMeta,
        doseValue.isAcceptableOrUnknown(data['dose_value']!, _doseValueMeta),
      );
    }
    if (data.containsKey('dose_unit')) {
      context.handle(
        _doseUnitMeta,
        doseUnit.isAcceptableOrUnknown(data['dose_unit']!, _doseUnitMeta),
      );
    }
    if (data.containsKey('route')) {
      context.handle(
        _routeMeta,
        route.isAcceptableOrUnknown(data['route']!, _routeMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('recorded_at')) {
      context.handle(
        _recordedAtMeta,
        recordedAt.isAcceptableOrUnknown(data['recorded_at']!, _recordedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_recordedAtMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MedicationRecordRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MedicationRecordRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      catId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cat_id'],
      )!,
      medicationId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}medication_id'],
      ),
      medicationNameSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}medication_name_snapshot'],
      )!,
      doseValue: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}dose_value'],
      ),
      doseUnit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dose_unit'],
      ),
      route: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}route'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      recordedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}recorded_at'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $MedicationRecordsTable createAlias(String alias) {
    return $MedicationRecordsTable(attachedDatabase, alias);
  }
}

class MedicationRecordRow extends DataClass
    implements Insertable<MedicationRecordRow> {
  final int id;
  final int catId;
  final int? medicationId;
  final String medicationNameSnapshot;
  final double? doseValue;
  final String? doseUnit;
  final String? route;

  /// DONE / SKIPPED / PENDING
  final String status;
  final int recordedAt;
  final String? note;
  final int createdAt;
  const MedicationRecordRow({
    required this.id,
    required this.catId,
    this.medicationId,
    required this.medicationNameSnapshot,
    this.doseValue,
    this.doseUnit,
    this.route,
    required this.status,
    required this.recordedAt,
    this.note,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['cat_id'] = Variable<int>(catId);
    if (!nullToAbsent || medicationId != null) {
      map['medication_id'] = Variable<int>(medicationId);
    }
    map['medication_name_snapshot'] = Variable<String>(medicationNameSnapshot);
    if (!nullToAbsent || doseValue != null) {
      map['dose_value'] = Variable<double>(doseValue);
    }
    if (!nullToAbsent || doseUnit != null) {
      map['dose_unit'] = Variable<String>(doseUnit);
    }
    if (!nullToAbsent || route != null) {
      map['route'] = Variable<String>(route);
    }
    map['status'] = Variable<String>(status);
    map['recorded_at'] = Variable<int>(recordedAt);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    map['created_at'] = Variable<int>(createdAt);
    return map;
  }

  MedicationRecordsCompanion toCompanion(bool nullToAbsent) {
    return MedicationRecordsCompanion(
      id: Value(id),
      catId: Value(catId),
      medicationId: medicationId == null && nullToAbsent
          ? const Value.absent()
          : Value(medicationId),
      medicationNameSnapshot: Value(medicationNameSnapshot),
      doseValue: doseValue == null && nullToAbsent
          ? const Value.absent()
          : Value(doseValue),
      doseUnit: doseUnit == null && nullToAbsent
          ? const Value.absent()
          : Value(doseUnit),
      route: route == null && nullToAbsent
          ? const Value.absent()
          : Value(route),
      status: Value(status),
      recordedAt: Value(recordedAt),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      createdAt: Value(createdAt),
    );
  }

  factory MedicationRecordRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MedicationRecordRow(
      id: serializer.fromJson<int>(json['id']),
      catId: serializer.fromJson<int>(json['catId']),
      medicationId: serializer.fromJson<int?>(json['medicationId']),
      medicationNameSnapshot: serializer.fromJson<String>(
        json['medicationNameSnapshot'],
      ),
      doseValue: serializer.fromJson<double?>(json['doseValue']),
      doseUnit: serializer.fromJson<String?>(json['doseUnit']),
      route: serializer.fromJson<String?>(json['route']),
      status: serializer.fromJson<String>(json['status']),
      recordedAt: serializer.fromJson<int>(json['recordedAt']),
      note: serializer.fromJson<String?>(json['note']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'catId': serializer.toJson<int>(catId),
      'medicationId': serializer.toJson<int?>(medicationId),
      'medicationNameSnapshot': serializer.toJson<String>(
        medicationNameSnapshot,
      ),
      'doseValue': serializer.toJson<double?>(doseValue),
      'doseUnit': serializer.toJson<String?>(doseUnit),
      'route': serializer.toJson<String?>(route),
      'status': serializer.toJson<String>(status),
      'recordedAt': serializer.toJson<int>(recordedAt),
      'note': serializer.toJson<String?>(note),
      'createdAt': serializer.toJson<int>(createdAt),
    };
  }

  MedicationRecordRow copyWith({
    int? id,
    int? catId,
    Value<int?> medicationId = const Value.absent(),
    String? medicationNameSnapshot,
    Value<double?> doseValue = const Value.absent(),
    Value<String?> doseUnit = const Value.absent(),
    Value<String?> route = const Value.absent(),
    String? status,
    int? recordedAt,
    Value<String?> note = const Value.absent(),
    int? createdAt,
  }) => MedicationRecordRow(
    id: id ?? this.id,
    catId: catId ?? this.catId,
    medicationId: medicationId.present ? medicationId.value : this.medicationId,
    medicationNameSnapshot:
        medicationNameSnapshot ?? this.medicationNameSnapshot,
    doseValue: doseValue.present ? doseValue.value : this.doseValue,
    doseUnit: doseUnit.present ? doseUnit.value : this.doseUnit,
    route: route.present ? route.value : this.route,
    status: status ?? this.status,
    recordedAt: recordedAt ?? this.recordedAt,
    note: note.present ? note.value : this.note,
    createdAt: createdAt ?? this.createdAt,
  );
  MedicationRecordRow copyWithCompanion(MedicationRecordsCompanion data) {
    return MedicationRecordRow(
      id: data.id.present ? data.id.value : this.id,
      catId: data.catId.present ? data.catId.value : this.catId,
      medicationId: data.medicationId.present
          ? data.medicationId.value
          : this.medicationId,
      medicationNameSnapshot: data.medicationNameSnapshot.present
          ? data.medicationNameSnapshot.value
          : this.medicationNameSnapshot,
      doseValue: data.doseValue.present ? data.doseValue.value : this.doseValue,
      doseUnit: data.doseUnit.present ? data.doseUnit.value : this.doseUnit,
      route: data.route.present ? data.route.value : this.route,
      status: data.status.present ? data.status.value : this.status,
      recordedAt: data.recordedAt.present
          ? data.recordedAt.value
          : this.recordedAt,
      note: data.note.present ? data.note.value : this.note,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MedicationRecordRow(')
          ..write('id: $id, ')
          ..write('catId: $catId, ')
          ..write('medicationId: $medicationId, ')
          ..write('medicationNameSnapshot: $medicationNameSnapshot, ')
          ..write('doseValue: $doseValue, ')
          ..write('doseUnit: $doseUnit, ')
          ..write('route: $route, ')
          ..write('status: $status, ')
          ..write('recordedAt: $recordedAt, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    catId,
    medicationId,
    medicationNameSnapshot,
    doseValue,
    doseUnit,
    route,
    status,
    recordedAt,
    note,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MedicationRecordRow &&
          other.id == this.id &&
          other.catId == this.catId &&
          other.medicationId == this.medicationId &&
          other.medicationNameSnapshot == this.medicationNameSnapshot &&
          other.doseValue == this.doseValue &&
          other.doseUnit == this.doseUnit &&
          other.route == this.route &&
          other.status == this.status &&
          other.recordedAt == this.recordedAt &&
          other.note == this.note &&
          other.createdAt == this.createdAt);
}

class MedicationRecordsCompanion extends UpdateCompanion<MedicationRecordRow> {
  final Value<int> id;
  final Value<int> catId;
  final Value<int?> medicationId;
  final Value<String> medicationNameSnapshot;
  final Value<double?> doseValue;
  final Value<String?> doseUnit;
  final Value<String?> route;
  final Value<String> status;
  final Value<int> recordedAt;
  final Value<String?> note;
  final Value<int> createdAt;
  const MedicationRecordsCompanion({
    this.id = const Value.absent(),
    this.catId = const Value.absent(),
    this.medicationId = const Value.absent(),
    this.medicationNameSnapshot = const Value.absent(),
    this.doseValue = const Value.absent(),
    this.doseUnit = const Value.absent(),
    this.route = const Value.absent(),
    this.status = const Value.absent(),
    this.recordedAt = const Value.absent(),
    this.note = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  MedicationRecordsCompanion.insert({
    this.id = const Value.absent(),
    required int catId,
    this.medicationId = const Value.absent(),
    required String medicationNameSnapshot,
    this.doseValue = const Value.absent(),
    this.doseUnit = const Value.absent(),
    this.route = const Value.absent(),
    this.status = const Value.absent(),
    required int recordedAt,
    this.note = const Value.absent(),
    required int createdAt,
  }) : catId = Value(catId),
       medicationNameSnapshot = Value(medicationNameSnapshot),
       recordedAt = Value(recordedAt),
       createdAt = Value(createdAt);
  static Insertable<MedicationRecordRow> custom({
    Expression<int>? id,
    Expression<int>? catId,
    Expression<int>? medicationId,
    Expression<String>? medicationNameSnapshot,
    Expression<double>? doseValue,
    Expression<String>? doseUnit,
    Expression<String>? route,
    Expression<String>? status,
    Expression<int>? recordedAt,
    Expression<String>? note,
    Expression<int>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (catId != null) 'cat_id': catId,
      if (medicationId != null) 'medication_id': medicationId,
      if (medicationNameSnapshot != null)
        'medication_name_snapshot': medicationNameSnapshot,
      if (doseValue != null) 'dose_value': doseValue,
      if (doseUnit != null) 'dose_unit': doseUnit,
      if (route != null) 'route': route,
      if (status != null) 'status': status,
      if (recordedAt != null) 'recorded_at': recordedAt,
      if (note != null) 'note': note,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  MedicationRecordsCompanion copyWith({
    Value<int>? id,
    Value<int>? catId,
    Value<int?>? medicationId,
    Value<String>? medicationNameSnapshot,
    Value<double?>? doseValue,
    Value<String?>? doseUnit,
    Value<String?>? route,
    Value<String>? status,
    Value<int>? recordedAt,
    Value<String?>? note,
    Value<int>? createdAt,
  }) {
    return MedicationRecordsCompanion(
      id: id ?? this.id,
      catId: catId ?? this.catId,
      medicationId: medicationId ?? this.medicationId,
      medicationNameSnapshot:
          medicationNameSnapshot ?? this.medicationNameSnapshot,
      doseValue: doseValue ?? this.doseValue,
      doseUnit: doseUnit ?? this.doseUnit,
      route: route ?? this.route,
      status: status ?? this.status,
      recordedAt: recordedAt ?? this.recordedAt,
      note: note ?? this.note,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (catId.present) {
      map['cat_id'] = Variable<int>(catId.value);
    }
    if (medicationId.present) {
      map['medication_id'] = Variable<int>(medicationId.value);
    }
    if (medicationNameSnapshot.present) {
      map['medication_name_snapshot'] = Variable<String>(
        medicationNameSnapshot.value,
      );
    }
    if (doseValue.present) {
      map['dose_value'] = Variable<double>(doseValue.value);
    }
    if (doseUnit.present) {
      map['dose_unit'] = Variable<String>(doseUnit.value);
    }
    if (route.present) {
      map['route'] = Variable<String>(route.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (recordedAt.present) {
      map['recorded_at'] = Variable<int>(recordedAt.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MedicationRecordsCompanion(')
          ..write('id: $id, ')
          ..write('catId: $catId, ')
          ..write('medicationId: $medicationId, ')
          ..write('medicationNameSnapshot: $medicationNameSnapshot, ')
          ..write('doseValue: $doseValue, ')
          ..write('doseUnit: $doseUnit, ')
          ..write('route: $route, ')
          ..write('status: $status, ')
          ..write('recordedAt: $recordedAt, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $MoodRecordsTable extends MoodRecords
    with TableInfo<$MoodRecordsTable, MoodRecordRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MoodRecordsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _catIdMeta = const VerificationMeta('catId');
  @override
  late final GeneratedColumn<int> catId = GeneratedColumn<int>(
    'cat_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES cats (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _moodLevelMeta = const VerificationMeta(
    'moodLevel',
  );
  @override
  late final GeneratedColumn<int> moodLevel = GeneratedColumn<int>(
    'mood_level',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _appetiteLevelMeta = const VerificationMeta(
    'appetiteLevel',
  );
  @override
  late final GeneratedColumn<String> appetiteLevel = GeneratedColumn<String>(
    'appetite_level',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _activityLevelMeta = const VerificationMeta(
    'activityLevel',
  );
  @override
  late final GeneratedColumn<String> activityLevel = GeneratedColumn<String>(
    'activity_level',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _symptomsJsonMeta = const VerificationMeta(
    'symptomsJson',
  );
  @override
  late final GeneratedColumn<String> symptomsJson = GeneratedColumn<String>(
    'symptoms_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _recordedAtMeta = const VerificationMeta(
    'recordedAt',
  );
  @override
  late final GeneratedColumn<int> recordedAt = GeneratedColumn<int>(
    'recorded_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    catId,
    moodLevel,
    appetiteLevel,
    activityLevel,
    symptomsJson,
    recordedAt,
    note,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'mood_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<MoodRecordRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('cat_id')) {
      context.handle(
        _catIdMeta,
        catId.isAcceptableOrUnknown(data['cat_id']!, _catIdMeta),
      );
    } else if (isInserting) {
      context.missing(_catIdMeta);
    }
    if (data.containsKey('mood_level')) {
      context.handle(
        _moodLevelMeta,
        moodLevel.isAcceptableOrUnknown(data['mood_level']!, _moodLevelMeta),
      );
    }
    if (data.containsKey('appetite_level')) {
      context.handle(
        _appetiteLevelMeta,
        appetiteLevel.isAcceptableOrUnknown(
          data['appetite_level']!,
          _appetiteLevelMeta,
        ),
      );
    }
    if (data.containsKey('activity_level')) {
      context.handle(
        _activityLevelMeta,
        activityLevel.isAcceptableOrUnknown(
          data['activity_level']!,
          _activityLevelMeta,
        ),
      );
    }
    if (data.containsKey('symptoms_json')) {
      context.handle(
        _symptomsJsonMeta,
        symptomsJson.isAcceptableOrUnknown(
          data['symptoms_json']!,
          _symptomsJsonMeta,
        ),
      );
    }
    if (data.containsKey('recorded_at')) {
      context.handle(
        _recordedAtMeta,
        recordedAt.isAcceptableOrUnknown(data['recorded_at']!, _recordedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_recordedAtMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MoodRecordRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MoodRecordRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      catId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cat_id'],
      )!,
      moodLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}mood_level'],
      ),
      appetiteLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}appetite_level'],
      ),
      activityLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}activity_level'],
      ),
      symptomsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}symptoms_json'],
      ),
      recordedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}recorded_at'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $MoodRecordsTable createAlias(String alias) {
    return $MoodRecordsTable(attachedDatabase, alias);
  }
}

class MoodRecordRow extends DataClass implements Insertable<MoodRecordRow> {
  final int id;
  final int catId;

  /// 1..5；未知时保持 null。
  final int? moodLevel;
  final String? appetiteLevel;
  final String? activityLevel;
  final String? symptomsJson;
  final int recordedAt;
  final String? note;
  final int createdAt;
  const MoodRecordRow({
    required this.id,
    required this.catId,
    this.moodLevel,
    this.appetiteLevel,
    this.activityLevel,
    this.symptomsJson,
    required this.recordedAt,
    this.note,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['cat_id'] = Variable<int>(catId);
    if (!nullToAbsent || moodLevel != null) {
      map['mood_level'] = Variable<int>(moodLevel);
    }
    if (!nullToAbsent || appetiteLevel != null) {
      map['appetite_level'] = Variable<String>(appetiteLevel);
    }
    if (!nullToAbsent || activityLevel != null) {
      map['activity_level'] = Variable<String>(activityLevel);
    }
    if (!nullToAbsent || symptomsJson != null) {
      map['symptoms_json'] = Variable<String>(symptomsJson);
    }
    map['recorded_at'] = Variable<int>(recordedAt);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    map['created_at'] = Variable<int>(createdAt);
    return map;
  }

  MoodRecordsCompanion toCompanion(bool nullToAbsent) {
    return MoodRecordsCompanion(
      id: Value(id),
      catId: Value(catId),
      moodLevel: moodLevel == null && nullToAbsent
          ? const Value.absent()
          : Value(moodLevel),
      appetiteLevel: appetiteLevel == null && nullToAbsent
          ? const Value.absent()
          : Value(appetiteLevel),
      activityLevel: activityLevel == null && nullToAbsent
          ? const Value.absent()
          : Value(activityLevel),
      symptomsJson: symptomsJson == null && nullToAbsent
          ? const Value.absent()
          : Value(symptomsJson),
      recordedAt: Value(recordedAt),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      createdAt: Value(createdAt),
    );
  }

  factory MoodRecordRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MoodRecordRow(
      id: serializer.fromJson<int>(json['id']),
      catId: serializer.fromJson<int>(json['catId']),
      moodLevel: serializer.fromJson<int?>(json['moodLevel']),
      appetiteLevel: serializer.fromJson<String?>(json['appetiteLevel']),
      activityLevel: serializer.fromJson<String?>(json['activityLevel']),
      symptomsJson: serializer.fromJson<String?>(json['symptomsJson']),
      recordedAt: serializer.fromJson<int>(json['recordedAt']),
      note: serializer.fromJson<String?>(json['note']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'catId': serializer.toJson<int>(catId),
      'moodLevel': serializer.toJson<int?>(moodLevel),
      'appetiteLevel': serializer.toJson<String?>(appetiteLevel),
      'activityLevel': serializer.toJson<String?>(activityLevel),
      'symptomsJson': serializer.toJson<String?>(symptomsJson),
      'recordedAt': serializer.toJson<int>(recordedAt),
      'note': serializer.toJson<String?>(note),
      'createdAt': serializer.toJson<int>(createdAt),
    };
  }

  MoodRecordRow copyWith({
    int? id,
    int? catId,
    Value<int?> moodLevel = const Value.absent(),
    Value<String?> appetiteLevel = const Value.absent(),
    Value<String?> activityLevel = const Value.absent(),
    Value<String?> symptomsJson = const Value.absent(),
    int? recordedAt,
    Value<String?> note = const Value.absent(),
    int? createdAt,
  }) => MoodRecordRow(
    id: id ?? this.id,
    catId: catId ?? this.catId,
    moodLevel: moodLevel.present ? moodLevel.value : this.moodLevel,
    appetiteLevel: appetiteLevel.present
        ? appetiteLevel.value
        : this.appetiteLevel,
    activityLevel: activityLevel.present
        ? activityLevel.value
        : this.activityLevel,
    symptomsJson: symptomsJson.present ? symptomsJson.value : this.symptomsJson,
    recordedAt: recordedAt ?? this.recordedAt,
    note: note.present ? note.value : this.note,
    createdAt: createdAt ?? this.createdAt,
  );
  MoodRecordRow copyWithCompanion(MoodRecordsCompanion data) {
    return MoodRecordRow(
      id: data.id.present ? data.id.value : this.id,
      catId: data.catId.present ? data.catId.value : this.catId,
      moodLevel: data.moodLevel.present ? data.moodLevel.value : this.moodLevel,
      appetiteLevel: data.appetiteLevel.present
          ? data.appetiteLevel.value
          : this.appetiteLevel,
      activityLevel: data.activityLevel.present
          ? data.activityLevel.value
          : this.activityLevel,
      symptomsJson: data.symptomsJson.present
          ? data.symptomsJson.value
          : this.symptomsJson,
      recordedAt: data.recordedAt.present
          ? data.recordedAt.value
          : this.recordedAt,
      note: data.note.present ? data.note.value : this.note,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MoodRecordRow(')
          ..write('id: $id, ')
          ..write('catId: $catId, ')
          ..write('moodLevel: $moodLevel, ')
          ..write('appetiteLevel: $appetiteLevel, ')
          ..write('activityLevel: $activityLevel, ')
          ..write('symptomsJson: $symptomsJson, ')
          ..write('recordedAt: $recordedAt, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    catId,
    moodLevel,
    appetiteLevel,
    activityLevel,
    symptomsJson,
    recordedAt,
    note,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MoodRecordRow &&
          other.id == this.id &&
          other.catId == this.catId &&
          other.moodLevel == this.moodLevel &&
          other.appetiteLevel == this.appetiteLevel &&
          other.activityLevel == this.activityLevel &&
          other.symptomsJson == this.symptomsJson &&
          other.recordedAt == this.recordedAt &&
          other.note == this.note &&
          other.createdAt == this.createdAt);
}

class MoodRecordsCompanion extends UpdateCompanion<MoodRecordRow> {
  final Value<int> id;
  final Value<int> catId;
  final Value<int?> moodLevel;
  final Value<String?> appetiteLevel;
  final Value<String?> activityLevel;
  final Value<String?> symptomsJson;
  final Value<int> recordedAt;
  final Value<String?> note;
  final Value<int> createdAt;
  const MoodRecordsCompanion({
    this.id = const Value.absent(),
    this.catId = const Value.absent(),
    this.moodLevel = const Value.absent(),
    this.appetiteLevel = const Value.absent(),
    this.activityLevel = const Value.absent(),
    this.symptomsJson = const Value.absent(),
    this.recordedAt = const Value.absent(),
    this.note = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  MoodRecordsCompanion.insert({
    this.id = const Value.absent(),
    required int catId,
    this.moodLevel = const Value.absent(),
    this.appetiteLevel = const Value.absent(),
    this.activityLevel = const Value.absent(),
    this.symptomsJson = const Value.absent(),
    required int recordedAt,
    this.note = const Value.absent(),
    required int createdAt,
  }) : catId = Value(catId),
       recordedAt = Value(recordedAt),
       createdAt = Value(createdAt);
  static Insertable<MoodRecordRow> custom({
    Expression<int>? id,
    Expression<int>? catId,
    Expression<int>? moodLevel,
    Expression<String>? appetiteLevel,
    Expression<String>? activityLevel,
    Expression<String>? symptomsJson,
    Expression<int>? recordedAt,
    Expression<String>? note,
    Expression<int>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (catId != null) 'cat_id': catId,
      if (moodLevel != null) 'mood_level': moodLevel,
      if (appetiteLevel != null) 'appetite_level': appetiteLevel,
      if (activityLevel != null) 'activity_level': activityLevel,
      if (symptomsJson != null) 'symptoms_json': symptomsJson,
      if (recordedAt != null) 'recorded_at': recordedAt,
      if (note != null) 'note': note,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  MoodRecordsCompanion copyWith({
    Value<int>? id,
    Value<int>? catId,
    Value<int?>? moodLevel,
    Value<String?>? appetiteLevel,
    Value<String?>? activityLevel,
    Value<String?>? symptomsJson,
    Value<int>? recordedAt,
    Value<String?>? note,
    Value<int>? createdAt,
  }) {
    return MoodRecordsCompanion(
      id: id ?? this.id,
      catId: catId ?? this.catId,
      moodLevel: moodLevel ?? this.moodLevel,
      appetiteLevel: appetiteLevel ?? this.appetiteLevel,
      activityLevel: activityLevel ?? this.activityLevel,
      symptomsJson: symptomsJson ?? this.symptomsJson,
      recordedAt: recordedAt ?? this.recordedAt,
      note: note ?? this.note,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (catId.present) {
      map['cat_id'] = Variable<int>(catId.value);
    }
    if (moodLevel.present) {
      map['mood_level'] = Variable<int>(moodLevel.value);
    }
    if (appetiteLevel.present) {
      map['appetite_level'] = Variable<String>(appetiteLevel.value);
    }
    if (activityLevel.present) {
      map['activity_level'] = Variable<String>(activityLevel.value);
    }
    if (symptomsJson.present) {
      map['symptoms_json'] = Variable<String>(symptomsJson.value);
    }
    if (recordedAt.present) {
      map['recorded_at'] = Variable<int>(recordedAt.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MoodRecordsCompanion(')
          ..write('id: $id, ')
          ..write('catId: $catId, ')
          ..write('moodLevel: $moodLevel, ')
          ..write('appetiteLevel: $appetiteLevel, ')
          ..write('activityLevel: $activityLevel, ')
          ..write('symptomsJson: $symptomsJson, ')
          ..write('recordedAt: $recordedAt, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $EnvironmentRecordsTable extends EnvironmentRecords
    with TableInfo<$EnvironmentRecordsTable, EnvironmentRecordRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EnvironmentRecordsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _catIdMeta = const VerificationMeta('catId');
  @override
  late final GeneratedColumn<int> catId = GeneratedColumn<int>(
    'cat_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES cats (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _temperatureCMeta = const VerificationMeta(
    'temperatureC',
  );
  @override
  late final GeneratedColumn<double> temperatureC = GeneratedColumn<double>(
    'temperature_c',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _humidityPctMeta = const VerificationMeta(
    'humidityPct',
  );
  @override
  late final GeneratedColumn<double> humidityPct = GeneratedColumn<double>(
    'humidity_pct',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('MANUAL'),
  );
  static const VerificationMeta _recordedAtMeta = const VerificationMeta(
    'recordedAt',
  );
  @override
  late final GeneratedColumn<int> recordedAt = GeneratedColumn<int>(
    'recorded_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    catId,
    temperatureC,
    humidityPct,
    source,
    recordedAt,
    note,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'environment_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<EnvironmentRecordRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('cat_id')) {
      context.handle(
        _catIdMeta,
        catId.isAcceptableOrUnknown(data['cat_id']!, _catIdMeta),
      );
    } else if (isInserting) {
      context.missing(_catIdMeta);
    }
    if (data.containsKey('temperature_c')) {
      context.handle(
        _temperatureCMeta,
        temperatureC.isAcceptableOrUnknown(
          data['temperature_c']!,
          _temperatureCMeta,
        ),
      );
    }
    if (data.containsKey('humidity_pct')) {
      context.handle(
        _humidityPctMeta,
        humidityPct.isAcceptableOrUnknown(
          data['humidity_pct']!,
          _humidityPctMeta,
        ),
      );
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    }
    if (data.containsKey('recorded_at')) {
      context.handle(
        _recordedAtMeta,
        recordedAt.isAcceptableOrUnknown(data['recorded_at']!, _recordedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_recordedAtMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  EnvironmentRecordRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EnvironmentRecordRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      catId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cat_id'],
      )!,
      temperatureC: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}temperature_c'],
      ),
      humidityPct: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}humidity_pct'],
      ),
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      )!,
      recordedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}recorded_at'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $EnvironmentRecordsTable createAlias(String alias) {
    return $EnvironmentRecordsTable(attachedDatabase, alias);
  }
}

class EnvironmentRecordRow extends DataClass
    implements Insertable<EnvironmentRecordRow> {
  final int id;
  final int catId;
  final double? temperatureC;
  final double? humidityPct;

  /// MANUAL / SENSOR / OTHER
  final String source;
  final int recordedAt;
  final String? note;
  final int createdAt;
  const EnvironmentRecordRow({
    required this.id,
    required this.catId,
    this.temperatureC,
    this.humidityPct,
    required this.source,
    required this.recordedAt,
    this.note,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['cat_id'] = Variable<int>(catId);
    if (!nullToAbsent || temperatureC != null) {
      map['temperature_c'] = Variable<double>(temperatureC);
    }
    if (!nullToAbsent || humidityPct != null) {
      map['humidity_pct'] = Variable<double>(humidityPct);
    }
    map['source'] = Variable<String>(source);
    map['recorded_at'] = Variable<int>(recordedAt);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    map['created_at'] = Variable<int>(createdAt);
    return map;
  }

  EnvironmentRecordsCompanion toCompanion(bool nullToAbsent) {
    return EnvironmentRecordsCompanion(
      id: Value(id),
      catId: Value(catId),
      temperatureC: temperatureC == null && nullToAbsent
          ? const Value.absent()
          : Value(temperatureC),
      humidityPct: humidityPct == null && nullToAbsent
          ? const Value.absent()
          : Value(humidityPct),
      source: Value(source),
      recordedAt: Value(recordedAt),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      createdAt: Value(createdAt),
    );
  }

  factory EnvironmentRecordRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EnvironmentRecordRow(
      id: serializer.fromJson<int>(json['id']),
      catId: serializer.fromJson<int>(json['catId']),
      temperatureC: serializer.fromJson<double?>(json['temperatureC']),
      humidityPct: serializer.fromJson<double?>(json['humidityPct']),
      source: serializer.fromJson<String>(json['source']),
      recordedAt: serializer.fromJson<int>(json['recordedAt']),
      note: serializer.fromJson<String?>(json['note']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'catId': serializer.toJson<int>(catId),
      'temperatureC': serializer.toJson<double?>(temperatureC),
      'humidityPct': serializer.toJson<double?>(humidityPct),
      'source': serializer.toJson<String>(source),
      'recordedAt': serializer.toJson<int>(recordedAt),
      'note': serializer.toJson<String?>(note),
      'createdAt': serializer.toJson<int>(createdAt),
    };
  }

  EnvironmentRecordRow copyWith({
    int? id,
    int? catId,
    Value<double?> temperatureC = const Value.absent(),
    Value<double?> humidityPct = const Value.absent(),
    String? source,
    int? recordedAt,
    Value<String?> note = const Value.absent(),
    int? createdAt,
  }) => EnvironmentRecordRow(
    id: id ?? this.id,
    catId: catId ?? this.catId,
    temperatureC: temperatureC.present ? temperatureC.value : this.temperatureC,
    humidityPct: humidityPct.present ? humidityPct.value : this.humidityPct,
    source: source ?? this.source,
    recordedAt: recordedAt ?? this.recordedAt,
    note: note.present ? note.value : this.note,
    createdAt: createdAt ?? this.createdAt,
  );
  EnvironmentRecordRow copyWithCompanion(EnvironmentRecordsCompanion data) {
    return EnvironmentRecordRow(
      id: data.id.present ? data.id.value : this.id,
      catId: data.catId.present ? data.catId.value : this.catId,
      temperatureC: data.temperatureC.present
          ? data.temperatureC.value
          : this.temperatureC,
      humidityPct: data.humidityPct.present
          ? data.humidityPct.value
          : this.humidityPct,
      source: data.source.present ? data.source.value : this.source,
      recordedAt: data.recordedAt.present
          ? data.recordedAt.value
          : this.recordedAt,
      note: data.note.present ? data.note.value : this.note,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EnvironmentRecordRow(')
          ..write('id: $id, ')
          ..write('catId: $catId, ')
          ..write('temperatureC: $temperatureC, ')
          ..write('humidityPct: $humidityPct, ')
          ..write('source: $source, ')
          ..write('recordedAt: $recordedAt, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    catId,
    temperatureC,
    humidityPct,
    source,
    recordedAt,
    note,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EnvironmentRecordRow &&
          other.id == this.id &&
          other.catId == this.catId &&
          other.temperatureC == this.temperatureC &&
          other.humidityPct == this.humidityPct &&
          other.source == this.source &&
          other.recordedAt == this.recordedAt &&
          other.note == this.note &&
          other.createdAt == this.createdAt);
}

class EnvironmentRecordsCompanion
    extends UpdateCompanion<EnvironmentRecordRow> {
  final Value<int> id;
  final Value<int> catId;
  final Value<double?> temperatureC;
  final Value<double?> humidityPct;
  final Value<String> source;
  final Value<int> recordedAt;
  final Value<String?> note;
  final Value<int> createdAt;
  const EnvironmentRecordsCompanion({
    this.id = const Value.absent(),
    this.catId = const Value.absent(),
    this.temperatureC = const Value.absent(),
    this.humidityPct = const Value.absent(),
    this.source = const Value.absent(),
    this.recordedAt = const Value.absent(),
    this.note = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  EnvironmentRecordsCompanion.insert({
    this.id = const Value.absent(),
    required int catId,
    this.temperatureC = const Value.absent(),
    this.humidityPct = const Value.absent(),
    this.source = const Value.absent(),
    required int recordedAt,
    this.note = const Value.absent(),
    required int createdAt,
  }) : catId = Value(catId),
       recordedAt = Value(recordedAt),
       createdAt = Value(createdAt);
  static Insertable<EnvironmentRecordRow> custom({
    Expression<int>? id,
    Expression<int>? catId,
    Expression<double>? temperatureC,
    Expression<double>? humidityPct,
    Expression<String>? source,
    Expression<int>? recordedAt,
    Expression<String>? note,
    Expression<int>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (catId != null) 'cat_id': catId,
      if (temperatureC != null) 'temperature_c': temperatureC,
      if (humidityPct != null) 'humidity_pct': humidityPct,
      if (source != null) 'source': source,
      if (recordedAt != null) 'recorded_at': recordedAt,
      if (note != null) 'note': note,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  EnvironmentRecordsCompanion copyWith({
    Value<int>? id,
    Value<int>? catId,
    Value<double?>? temperatureC,
    Value<double?>? humidityPct,
    Value<String>? source,
    Value<int>? recordedAt,
    Value<String?>? note,
    Value<int>? createdAt,
  }) {
    return EnvironmentRecordsCompanion(
      id: id ?? this.id,
      catId: catId ?? this.catId,
      temperatureC: temperatureC ?? this.temperatureC,
      humidityPct: humidityPct ?? this.humidityPct,
      source: source ?? this.source,
      recordedAt: recordedAt ?? this.recordedAt,
      note: note ?? this.note,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (catId.present) {
      map['cat_id'] = Variable<int>(catId.value);
    }
    if (temperatureC.present) {
      map['temperature_c'] = Variable<double>(temperatureC.value);
    }
    if (humidityPct.present) {
      map['humidity_pct'] = Variable<double>(humidityPct.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (recordedAt.present) {
      map['recorded_at'] = Variable<int>(recordedAt.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EnvironmentRecordsCompanion(')
          ..write('id: $id, ')
          ..write('catId: $catId, ')
          ..write('temperatureC: $temperatureC, ')
          ..write('humidityPct: $humidityPct, ')
          ..write('source: $source, ')
          ..write('recordedAt: $recordedAt, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $MediaAttachmentsTable extends MediaAttachments
    with TableInfo<$MediaAttachmentsTable, MediaAttachmentRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MediaAttachmentsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _catIdMeta = const VerificationMeta('catId');
  @override
  late final GeneratedColumn<int> catId = GeneratedColumn<int>(
    'cat_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES cats (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _ownerTypeMeta = const VerificationMeta(
    'ownerType',
  );
  @override
  late final GeneratedColumn<String> ownerType = GeneratedColumn<String>(
    'owner_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ownerIdMeta = const VerificationMeta(
    'ownerId',
  );
  @override
  late final GeneratedColumn<int> ownerId = GeneratedColumn<int>(
    'owner_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _originalPathMeta = const VerificationMeta(
    'originalPath',
  );
  @override
  late final GeneratedColumn<String> originalPath = GeneratedColumn<String>(
    'original_path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _thumbnailPathMeta = const VerificationMeta(
    'thumbnailPath',
  );
  @override
  late final GeneratedColumn<String> thumbnailPath = GeneratedColumn<String>(
    'thumbnail_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _mimeTypeMeta = const VerificationMeta(
    'mimeType',
  );
  @override
  late final GeneratedColumn<String> mimeType = GeneratedColumn<String>(
    'mime_type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fileSizeBytesMeta = const VerificationMeta(
    'fileSizeBytes',
  );
  @override
  late final GeneratedColumn<int> fileSizeBytes = GeneratedColumn<int>(
    'file_size_bytes',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _captionMeta = const VerificationMeta(
    'caption',
  );
  @override
  late final GeneratedColumn<String> caption = GeneratedColumn<String>(
    'caption',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    catId,
    ownerType,
    ownerId,
    originalPath,
    thumbnailPath,
    mimeType,
    fileSizeBytes,
    caption,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'media_attachments';
  @override
  VerificationContext validateIntegrity(
    Insertable<MediaAttachmentRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('cat_id')) {
      context.handle(
        _catIdMeta,
        catId.isAcceptableOrUnknown(data['cat_id']!, _catIdMeta),
      );
    } else if (isInserting) {
      context.missing(_catIdMeta);
    }
    if (data.containsKey('owner_type')) {
      context.handle(
        _ownerTypeMeta,
        ownerType.isAcceptableOrUnknown(data['owner_type']!, _ownerTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_ownerTypeMeta);
    }
    if (data.containsKey('owner_id')) {
      context.handle(
        _ownerIdMeta,
        ownerId.isAcceptableOrUnknown(data['owner_id']!, _ownerIdMeta),
      );
    } else if (isInserting) {
      context.missing(_ownerIdMeta);
    }
    if (data.containsKey('original_path')) {
      context.handle(
        _originalPathMeta,
        originalPath.isAcceptableOrUnknown(
          data['original_path']!,
          _originalPathMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_originalPathMeta);
    }
    if (data.containsKey('thumbnail_path')) {
      context.handle(
        _thumbnailPathMeta,
        thumbnailPath.isAcceptableOrUnknown(
          data['thumbnail_path']!,
          _thumbnailPathMeta,
        ),
      );
    }
    if (data.containsKey('mime_type')) {
      context.handle(
        _mimeTypeMeta,
        mimeType.isAcceptableOrUnknown(data['mime_type']!, _mimeTypeMeta),
      );
    }
    if (data.containsKey('file_size_bytes')) {
      context.handle(
        _fileSizeBytesMeta,
        fileSizeBytes.isAcceptableOrUnknown(
          data['file_size_bytes']!,
          _fileSizeBytesMeta,
        ),
      );
    }
    if (data.containsKey('caption')) {
      context.handle(
        _captionMeta,
        caption.isAcceptableOrUnknown(data['caption']!, _captionMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MediaAttachmentRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MediaAttachmentRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      catId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cat_id'],
      )!,
      ownerType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}owner_type'],
      )!,
      ownerId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}owner_id'],
      )!,
      originalPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}original_path'],
      )!,
      thumbnailPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}thumbnail_path'],
      ),
      mimeType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mime_type'],
      ),
      fileSizeBytes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}file_size_bytes'],
      ),
      caption: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}caption'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $MediaAttachmentsTable createAlias(String alias) {
    return $MediaAttachmentsTable(attachedDatabase, alias);
  }
}

class MediaAttachmentRow extends DataClass
    implements Insertable<MediaAttachmentRow> {
  final int id;
  final int catId;

  /// FEEDING / WATER / LITTER / WEIGHT / MEDICATION / MOOD / ENVIRONMENT / DAILY
  final String ownerType;
  final int ownerId;

  /// 相对于应用私有媒体目录的相对路径。
  final String originalPath;
  final String? thumbnailPath;
  final String? mimeType;
  final int? fileSizeBytes;
  final String? caption;
  final int createdAt;
  const MediaAttachmentRow({
    required this.id,
    required this.catId,
    required this.ownerType,
    required this.ownerId,
    required this.originalPath,
    this.thumbnailPath,
    this.mimeType,
    this.fileSizeBytes,
    this.caption,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['cat_id'] = Variable<int>(catId);
    map['owner_type'] = Variable<String>(ownerType);
    map['owner_id'] = Variable<int>(ownerId);
    map['original_path'] = Variable<String>(originalPath);
    if (!nullToAbsent || thumbnailPath != null) {
      map['thumbnail_path'] = Variable<String>(thumbnailPath);
    }
    if (!nullToAbsent || mimeType != null) {
      map['mime_type'] = Variable<String>(mimeType);
    }
    if (!nullToAbsent || fileSizeBytes != null) {
      map['file_size_bytes'] = Variable<int>(fileSizeBytes);
    }
    if (!nullToAbsent || caption != null) {
      map['caption'] = Variable<String>(caption);
    }
    map['created_at'] = Variable<int>(createdAt);
    return map;
  }

  MediaAttachmentsCompanion toCompanion(bool nullToAbsent) {
    return MediaAttachmentsCompanion(
      id: Value(id),
      catId: Value(catId),
      ownerType: Value(ownerType),
      ownerId: Value(ownerId),
      originalPath: Value(originalPath),
      thumbnailPath: thumbnailPath == null && nullToAbsent
          ? const Value.absent()
          : Value(thumbnailPath),
      mimeType: mimeType == null && nullToAbsent
          ? const Value.absent()
          : Value(mimeType),
      fileSizeBytes: fileSizeBytes == null && nullToAbsent
          ? const Value.absent()
          : Value(fileSizeBytes),
      caption: caption == null && nullToAbsent
          ? const Value.absent()
          : Value(caption),
      createdAt: Value(createdAt),
    );
  }

  factory MediaAttachmentRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MediaAttachmentRow(
      id: serializer.fromJson<int>(json['id']),
      catId: serializer.fromJson<int>(json['catId']),
      ownerType: serializer.fromJson<String>(json['ownerType']),
      ownerId: serializer.fromJson<int>(json['ownerId']),
      originalPath: serializer.fromJson<String>(json['originalPath']),
      thumbnailPath: serializer.fromJson<String?>(json['thumbnailPath']),
      mimeType: serializer.fromJson<String?>(json['mimeType']),
      fileSizeBytes: serializer.fromJson<int?>(json['fileSizeBytes']),
      caption: serializer.fromJson<String?>(json['caption']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'catId': serializer.toJson<int>(catId),
      'ownerType': serializer.toJson<String>(ownerType),
      'ownerId': serializer.toJson<int>(ownerId),
      'originalPath': serializer.toJson<String>(originalPath),
      'thumbnailPath': serializer.toJson<String?>(thumbnailPath),
      'mimeType': serializer.toJson<String?>(mimeType),
      'fileSizeBytes': serializer.toJson<int?>(fileSizeBytes),
      'caption': serializer.toJson<String?>(caption),
      'createdAt': serializer.toJson<int>(createdAt),
    };
  }

  MediaAttachmentRow copyWith({
    int? id,
    int? catId,
    String? ownerType,
    int? ownerId,
    String? originalPath,
    Value<String?> thumbnailPath = const Value.absent(),
    Value<String?> mimeType = const Value.absent(),
    Value<int?> fileSizeBytes = const Value.absent(),
    Value<String?> caption = const Value.absent(),
    int? createdAt,
  }) => MediaAttachmentRow(
    id: id ?? this.id,
    catId: catId ?? this.catId,
    ownerType: ownerType ?? this.ownerType,
    ownerId: ownerId ?? this.ownerId,
    originalPath: originalPath ?? this.originalPath,
    thumbnailPath: thumbnailPath.present
        ? thumbnailPath.value
        : this.thumbnailPath,
    mimeType: mimeType.present ? mimeType.value : this.mimeType,
    fileSizeBytes: fileSizeBytes.present
        ? fileSizeBytes.value
        : this.fileSizeBytes,
    caption: caption.present ? caption.value : this.caption,
    createdAt: createdAt ?? this.createdAt,
  );
  MediaAttachmentRow copyWithCompanion(MediaAttachmentsCompanion data) {
    return MediaAttachmentRow(
      id: data.id.present ? data.id.value : this.id,
      catId: data.catId.present ? data.catId.value : this.catId,
      ownerType: data.ownerType.present ? data.ownerType.value : this.ownerType,
      ownerId: data.ownerId.present ? data.ownerId.value : this.ownerId,
      originalPath: data.originalPath.present
          ? data.originalPath.value
          : this.originalPath,
      thumbnailPath: data.thumbnailPath.present
          ? data.thumbnailPath.value
          : this.thumbnailPath,
      mimeType: data.mimeType.present ? data.mimeType.value : this.mimeType,
      fileSizeBytes: data.fileSizeBytes.present
          ? data.fileSizeBytes.value
          : this.fileSizeBytes,
      caption: data.caption.present ? data.caption.value : this.caption,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MediaAttachmentRow(')
          ..write('id: $id, ')
          ..write('catId: $catId, ')
          ..write('ownerType: $ownerType, ')
          ..write('ownerId: $ownerId, ')
          ..write('originalPath: $originalPath, ')
          ..write('thumbnailPath: $thumbnailPath, ')
          ..write('mimeType: $mimeType, ')
          ..write('fileSizeBytes: $fileSizeBytes, ')
          ..write('caption: $caption, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    catId,
    ownerType,
    ownerId,
    originalPath,
    thumbnailPath,
    mimeType,
    fileSizeBytes,
    caption,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MediaAttachmentRow &&
          other.id == this.id &&
          other.catId == this.catId &&
          other.ownerType == this.ownerType &&
          other.ownerId == this.ownerId &&
          other.originalPath == this.originalPath &&
          other.thumbnailPath == this.thumbnailPath &&
          other.mimeType == this.mimeType &&
          other.fileSizeBytes == this.fileSizeBytes &&
          other.caption == this.caption &&
          other.createdAt == this.createdAt);
}

class MediaAttachmentsCompanion extends UpdateCompanion<MediaAttachmentRow> {
  final Value<int> id;
  final Value<int> catId;
  final Value<String> ownerType;
  final Value<int> ownerId;
  final Value<String> originalPath;
  final Value<String?> thumbnailPath;
  final Value<String?> mimeType;
  final Value<int?> fileSizeBytes;
  final Value<String?> caption;
  final Value<int> createdAt;
  const MediaAttachmentsCompanion({
    this.id = const Value.absent(),
    this.catId = const Value.absent(),
    this.ownerType = const Value.absent(),
    this.ownerId = const Value.absent(),
    this.originalPath = const Value.absent(),
    this.thumbnailPath = const Value.absent(),
    this.mimeType = const Value.absent(),
    this.fileSizeBytes = const Value.absent(),
    this.caption = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  MediaAttachmentsCompanion.insert({
    this.id = const Value.absent(),
    required int catId,
    required String ownerType,
    required int ownerId,
    required String originalPath,
    this.thumbnailPath = const Value.absent(),
    this.mimeType = const Value.absent(),
    this.fileSizeBytes = const Value.absent(),
    this.caption = const Value.absent(),
    required int createdAt,
  }) : catId = Value(catId),
       ownerType = Value(ownerType),
       ownerId = Value(ownerId),
       originalPath = Value(originalPath),
       createdAt = Value(createdAt);
  static Insertable<MediaAttachmentRow> custom({
    Expression<int>? id,
    Expression<int>? catId,
    Expression<String>? ownerType,
    Expression<int>? ownerId,
    Expression<String>? originalPath,
    Expression<String>? thumbnailPath,
    Expression<String>? mimeType,
    Expression<int>? fileSizeBytes,
    Expression<String>? caption,
    Expression<int>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (catId != null) 'cat_id': catId,
      if (ownerType != null) 'owner_type': ownerType,
      if (ownerId != null) 'owner_id': ownerId,
      if (originalPath != null) 'original_path': originalPath,
      if (thumbnailPath != null) 'thumbnail_path': thumbnailPath,
      if (mimeType != null) 'mime_type': mimeType,
      if (fileSizeBytes != null) 'file_size_bytes': fileSizeBytes,
      if (caption != null) 'caption': caption,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  MediaAttachmentsCompanion copyWith({
    Value<int>? id,
    Value<int>? catId,
    Value<String>? ownerType,
    Value<int>? ownerId,
    Value<String>? originalPath,
    Value<String?>? thumbnailPath,
    Value<String?>? mimeType,
    Value<int?>? fileSizeBytes,
    Value<String?>? caption,
    Value<int>? createdAt,
  }) {
    return MediaAttachmentsCompanion(
      id: id ?? this.id,
      catId: catId ?? this.catId,
      ownerType: ownerType ?? this.ownerType,
      ownerId: ownerId ?? this.ownerId,
      originalPath: originalPath ?? this.originalPath,
      thumbnailPath: thumbnailPath ?? this.thumbnailPath,
      mimeType: mimeType ?? this.mimeType,
      fileSizeBytes: fileSizeBytes ?? this.fileSizeBytes,
      caption: caption ?? this.caption,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (catId.present) {
      map['cat_id'] = Variable<int>(catId.value);
    }
    if (ownerType.present) {
      map['owner_type'] = Variable<String>(ownerType.value);
    }
    if (ownerId.present) {
      map['owner_id'] = Variable<int>(ownerId.value);
    }
    if (originalPath.present) {
      map['original_path'] = Variable<String>(originalPath.value);
    }
    if (thumbnailPath.present) {
      map['thumbnail_path'] = Variable<String>(thumbnailPath.value);
    }
    if (mimeType.present) {
      map['mime_type'] = Variable<String>(mimeType.value);
    }
    if (fileSizeBytes.present) {
      map['file_size_bytes'] = Variable<int>(fileSizeBytes.value);
    }
    if (caption.present) {
      map['caption'] = Variable<String>(caption.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MediaAttachmentsCompanion(')
          ..write('id: $id, ')
          ..write('catId: $catId, ')
          ..write('ownerType: $ownerType, ')
          ..write('ownerId: $ownerId, ')
          ..write('originalPath: $originalPath, ')
          ..write('thumbnailPath: $thumbnailPath, ')
          ..write('mimeType: $mimeType, ')
          ..write('fileSizeBytes: $fileSizeBytes, ')
          ..write('caption: $caption, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $MedicalRecordsTable extends MedicalRecords
    with TableInfo<$MedicalRecordsTable, MedicalRecordRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MedicalRecordsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _catIdMeta = const VerificationMeta('catId');
  @override
  late final GeneratedColumn<int> catId = GeneratedColumn<int>(
    'cat_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES cats (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _visitAtMeta = const VerificationMeta(
    'visitAt',
  );
  @override
  late final GeneratedColumn<int> visitAt = GeneratedColumn<int>(
    'visit_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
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
  static const VerificationMeta _clinicMeta = const VerificationMeta('clinic');
  @override
  late final GeneratedColumn<String> clinic = GeneratedColumn<String>(
    'clinic',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _veterinarianMeta = const VerificationMeta(
    'veterinarian',
  );
  @override
  late final GeneratedColumn<String> veterinarian = GeneratedColumn<String>(
    'veterinarian',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _diagnosisMeta = const VerificationMeta(
    'diagnosis',
  );
  @override
  late final GeneratedColumn<String> diagnosis = GeneratedColumn<String>(
    'diagnosis',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _treatmentMeta = const VerificationMeta(
    'treatment',
  );
  @override
  late final GeneratedColumn<String> treatment = GeneratedColumn<String>(
    'treatment',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _medicationsTextMeta = const VerificationMeta(
    'medicationsText',
  );
  @override
  late final GeneratedColumn<String> medicationsText = GeneratedColumn<String>(
    'medications_text',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _followUpAtMeta = const VerificationMeta(
    'followUpAt',
  );
  @override
  late final GeneratedColumn<int> followUpAt = GeneratedColumn<int>(
    'follow_up_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    catId,
    visitAt,
    title,
    clinic,
    veterinarian,
    diagnosis,
    treatment,
    medicationsText,
    followUpAt,
    note,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'medical_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<MedicalRecordRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('cat_id')) {
      context.handle(
        _catIdMeta,
        catId.isAcceptableOrUnknown(data['cat_id']!, _catIdMeta),
      );
    } else if (isInserting) {
      context.missing(_catIdMeta);
    }
    if (data.containsKey('visit_at')) {
      context.handle(
        _visitAtMeta,
        visitAt.isAcceptableOrUnknown(data['visit_at']!, _visitAtMeta),
      );
    } else if (isInserting) {
      context.missing(_visitAtMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('clinic')) {
      context.handle(
        _clinicMeta,
        clinic.isAcceptableOrUnknown(data['clinic']!, _clinicMeta),
      );
    }
    if (data.containsKey('veterinarian')) {
      context.handle(
        _veterinarianMeta,
        veterinarian.isAcceptableOrUnknown(
          data['veterinarian']!,
          _veterinarianMeta,
        ),
      );
    }
    if (data.containsKey('diagnosis')) {
      context.handle(
        _diagnosisMeta,
        diagnosis.isAcceptableOrUnknown(data['diagnosis']!, _diagnosisMeta),
      );
    }
    if (data.containsKey('treatment')) {
      context.handle(
        _treatmentMeta,
        treatment.isAcceptableOrUnknown(data['treatment']!, _treatmentMeta),
      );
    }
    if (data.containsKey('medications_text')) {
      context.handle(
        _medicationsTextMeta,
        medicationsText.isAcceptableOrUnknown(
          data['medications_text']!,
          _medicationsTextMeta,
        ),
      );
    }
    if (data.containsKey('follow_up_at')) {
      context.handle(
        _followUpAtMeta,
        followUpAt.isAcceptableOrUnknown(
          data['follow_up_at']!,
          _followUpAtMeta,
        ),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MedicalRecordRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MedicalRecordRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      catId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cat_id'],
      )!,
      visitAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}visit_at'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      clinic: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}clinic'],
      ),
      veterinarian: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}veterinarian'],
      ),
      diagnosis: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}diagnosis'],
      ),
      treatment: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}treatment'],
      ),
      medicationsText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}medications_text'],
      ),
      followUpAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}follow_up_at'],
      ),
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $MedicalRecordsTable createAlias(String alias) {
    return $MedicalRecordsTable(attachedDatabase, alias);
  }
}

class MedicalRecordRow extends DataClass
    implements Insertable<MedicalRecordRow> {
  final int id;
  final int catId;
  final int visitAt;
  final String title;
  final String? clinic;
  final String? veterinarian;
  final String? diagnosis;
  final String? treatment;
  final String? medicationsText;
  final int? followUpAt;
  final String? note;
  final int createdAt;
  final int updatedAt;
  const MedicalRecordRow({
    required this.id,
    required this.catId,
    required this.visitAt,
    required this.title,
    this.clinic,
    this.veterinarian,
    this.diagnosis,
    this.treatment,
    this.medicationsText,
    this.followUpAt,
    this.note,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['cat_id'] = Variable<int>(catId);
    map['visit_at'] = Variable<int>(visitAt);
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || clinic != null) {
      map['clinic'] = Variable<String>(clinic);
    }
    if (!nullToAbsent || veterinarian != null) {
      map['veterinarian'] = Variable<String>(veterinarian);
    }
    if (!nullToAbsent || diagnosis != null) {
      map['diagnosis'] = Variable<String>(diagnosis);
    }
    if (!nullToAbsent || treatment != null) {
      map['treatment'] = Variable<String>(treatment);
    }
    if (!nullToAbsent || medicationsText != null) {
      map['medications_text'] = Variable<String>(medicationsText);
    }
    if (!nullToAbsent || followUpAt != null) {
      map['follow_up_at'] = Variable<int>(followUpAt);
    }
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  MedicalRecordsCompanion toCompanion(bool nullToAbsent) {
    return MedicalRecordsCompanion(
      id: Value(id),
      catId: Value(catId),
      visitAt: Value(visitAt),
      title: Value(title),
      clinic: clinic == null && nullToAbsent
          ? const Value.absent()
          : Value(clinic),
      veterinarian: veterinarian == null && nullToAbsent
          ? const Value.absent()
          : Value(veterinarian),
      diagnosis: diagnosis == null && nullToAbsent
          ? const Value.absent()
          : Value(diagnosis),
      treatment: treatment == null && nullToAbsent
          ? const Value.absent()
          : Value(treatment),
      medicationsText: medicationsText == null && nullToAbsent
          ? const Value.absent()
          : Value(medicationsText),
      followUpAt: followUpAt == null && nullToAbsent
          ? const Value.absent()
          : Value(followUpAt),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory MedicalRecordRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MedicalRecordRow(
      id: serializer.fromJson<int>(json['id']),
      catId: serializer.fromJson<int>(json['catId']),
      visitAt: serializer.fromJson<int>(json['visitAt']),
      title: serializer.fromJson<String>(json['title']),
      clinic: serializer.fromJson<String?>(json['clinic']),
      veterinarian: serializer.fromJson<String?>(json['veterinarian']),
      diagnosis: serializer.fromJson<String?>(json['diagnosis']),
      treatment: serializer.fromJson<String?>(json['treatment']),
      medicationsText: serializer.fromJson<String?>(json['medicationsText']),
      followUpAt: serializer.fromJson<int?>(json['followUpAt']),
      note: serializer.fromJson<String?>(json['note']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'catId': serializer.toJson<int>(catId),
      'visitAt': serializer.toJson<int>(visitAt),
      'title': serializer.toJson<String>(title),
      'clinic': serializer.toJson<String?>(clinic),
      'veterinarian': serializer.toJson<String?>(veterinarian),
      'diagnosis': serializer.toJson<String?>(diagnosis),
      'treatment': serializer.toJson<String?>(treatment),
      'medicationsText': serializer.toJson<String?>(medicationsText),
      'followUpAt': serializer.toJson<int?>(followUpAt),
      'note': serializer.toJson<String?>(note),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  MedicalRecordRow copyWith({
    int? id,
    int? catId,
    int? visitAt,
    String? title,
    Value<String?> clinic = const Value.absent(),
    Value<String?> veterinarian = const Value.absent(),
    Value<String?> diagnosis = const Value.absent(),
    Value<String?> treatment = const Value.absent(),
    Value<String?> medicationsText = const Value.absent(),
    Value<int?> followUpAt = const Value.absent(),
    Value<String?> note = const Value.absent(),
    int? createdAt,
    int? updatedAt,
  }) => MedicalRecordRow(
    id: id ?? this.id,
    catId: catId ?? this.catId,
    visitAt: visitAt ?? this.visitAt,
    title: title ?? this.title,
    clinic: clinic.present ? clinic.value : this.clinic,
    veterinarian: veterinarian.present ? veterinarian.value : this.veterinarian,
    diagnosis: diagnosis.present ? diagnosis.value : this.diagnosis,
    treatment: treatment.present ? treatment.value : this.treatment,
    medicationsText: medicationsText.present
        ? medicationsText.value
        : this.medicationsText,
    followUpAt: followUpAt.present ? followUpAt.value : this.followUpAt,
    note: note.present ? note.value : this.note,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  MedicalRecordRow copyWithCompanion(MedicalRecordsCompanion data) {
    return MedicalRecordRow(
      id: data.id.present ? data.id.value : this.id,
      catId: data.catId.present ? data.catId.value : this.catId,
      visitAt: data.visitAt.present ? data.visitAt.value : this.visitAt,
      title: data.title.present ? data.title.value : this.title,
      clinic: data.clinic.present ? data.clinic.value : this.clinic,
      veterinarian: data.veterinarian.present
          ? data.veterinarian.value
          : this.veterinarian,
      diagnosis: data.diagnosis.present ? data.diagnosis.value : this.diagnosis,
      treatment: data.treatment.present ? data.treatment.value : this.treatment,
      medicationsText: data.medicationsText.present
          ? data.medicationsText.value
          : this.medicationsText,
      followUpAt: data.followUpAt.present
          ? data.followUpAt.value
          : this.followUpAt,
      note: data.note.present ? data.note.value : this.note,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MedicalRecordRow(')
          ..write('id: $id, ')
          ..write('catId: $catId, ')
          ..write('visitAt: $visitAt, ')
          ..write('title: $title, ')
          ..write('clinic: $clinic, ')
          ..write('veterinarian: $veterinarian, ')
          ..write('diagnosis: $diagnosis, ')
          ..write('treatment: $treatment, ')
          ..write('medicationsText: $medicationsText, ')
          ..write('followUpAt: $followUpAt, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    catId,
    visitAt,
    title,
    clinic,
    veterinarian,
    diagnosis,
    treatment,
    medicationsText,
    followUpAt,
    note,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MedicalRecordRow &&
          other.id == this.id &&
          other.catId == this.catId &&
          other.visitAt == this.visitAt &&
          other.title == this.title &&
          other.clinic == this.clinic &&
          other.veterinarian == this.veterinarian &&
          other.diagnosis == this.diagnosis &&
          other.treatment == this.treatment &&
          other.medicationsText == this.medicationsText &&
          other.followUpAt == this.followUpAt &&
          other.note == this.note &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class MedicalRecordsCompanion extends UpdateCompanion<MedicalRecordRow> {
  final Value<int> id;
  final Value<int> catId;
  final Value<int> visitAt;
  final Value<String> title;
  final Value<String?> clinic;
  final Value<String?> veterinarian;
  final Value<String?> diagnosis;
  final Value<String?> treatment;
  final Value<String?> medicationsText;
  final Value<int?> followUpAt;
  final Value<String?> note;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  const MedicalRecordsCompanion({
    this.id = const Value.absent(),
    this.catId = const Value.absent(),
    this.visitAt = const Value.absent(),
    this.title = const Value.absent(),
    this.clinic = const Value.absent(),
    this.veterinarian = const Value.absent(),
    this.diagnosis = const Value.absent(),
    this.treatment = const Value.absent(),
    this.medicationsText = const Value.absent(),
    this.followUpAt = const Value.absent(),
    this.note = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  MedicalRecordsCompanion.insert({
    this.id = const Value.absent(),
    required int catId,
    required int visitAt,
    required String title,
    this.clinic = const Value.absent(),
    this.veterinarian = const Value.absent(),
    this.diagnosis = const Value.absent(),
    this.treatment = const Value.absent(),
    this.medicationsText = const Value.absent(),
    this.followUpAt = const Value.absent(),
    this.note = const Value.absent(),
    required int createdAt,
    required int updatedAt,
  }) : catId = Value(catId),
       visitAt = Value(visitAt),
       title = Value(title),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<MedicalRecordRow> custom({
    Expression<int>? id,
    Expression<int>? catId,
    Expression<int>? visitAt,
    Expression<String>? title,
    Expression<String>? clinic,
    Expression<String>? veterinarian,
    Expression<String>? diagnosis,
    Expression<String>? treatment,
    Expression<String>? medicationsText,
    Expression<int>? followUpAt,
    Expression<String>? note,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (catId != null) 'cat_id': catId,
      if (visitAt != null) 'visit_at': visitAt,
      if (title != null) 'title': title,
      if (clinic != null) 'clinic': clinic,
      if (veterinarian != null) 'veterinarian': veterinarian,
      if (diagnosis != null) 'diagnosis': diagnosis,
      if (treatment != null) 'treatment': treatment,
      if (medicationsText != null) 'medications_text': medicationsText,
      if (followUpAt != null) 'follow_up_at': followUpAt,
      if (note != null) 'note': note,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  MedicalRecordsCompanion copyWith({
    Value<int>? id,
    Value<int>? catId,
    Value<int>? visitAt,
    Value<String>? title,
    Value<String?>? clinic,
    Value<String?>? veterinarian,
    Value<String?>? diagnosis,
    Value<String?>? treatment,
    Value<String?>? medicationsText,
    Value<int?>? followUpAt,
    Value<String?>? note,
    Value<int>? createdAt,
    Value<int>? updatedAt,
  }) {
    return MedicalRecordsCompanion(
      id: id ?? this.id,
      catId: catId ?? this.catId,
      visitAt: visitAt ?? this.visitAt,
      title: title ?? this.title,
      clinic: clinic ?? this.clinic,
      veterinarian: veterinarian ?? this.veterinarian,
      diagnosis: diagnosis ?? this.diagnosis,
      treatment: treatment ?? this.treatment,
      medicationsText: medicationsText ?? this.medicationsText,
      followUpAt: followUpAt ?? this.followUpAt,
      note: note ?? this.note,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (catId.present) {
      map['cat_id'] = Variable<int>(catId.value);
    }
    if (visitAt.present) {
      map['visit_at'] = Variable<int>(visitAt.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (clinic.present) {
      map['clinic'] = Variable<String>(clinic.value);
    }
    if (veterinarian.present) {
      map['veterinarian'] = Variable<String>(veterinarian.value);
    }
    if (diagnosis.present) {
      map['diagnosis'] = Variable<String>(diagnosis.value);
    }
    if (treatment.present) {
      map['treatment'] = Variable<String>(treatment.value);
    }
    if (medicationsText.present) {
      map['medications_text'] = Variable<String>(medicationsText.value);
    }
    if (followUpAt.present) {
      map['follow_up_at'] = Variable<int>(followUpAt.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MedicalRecordsCompanion(')
          ..write('id: $id, ')
          ..write('catId: $catId, ')
          ..write('visitAt: $visitAt, ')
          ..write('title: $title, ')
          ..write('clinic: $clinic, ')
          ..write('veterinarian: $veterinarian, ')
          ..write('diagnosis: $diagnosis, ')
          ..write('treatment: $treatment, ')
          ..write('medicationsText: $medicationsText, ')
          ..write('followUpAt: $followUpAt, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $PhotoRecordsTable extends PhotoRecords
    with TableInfo<$PhotoRecordsTable, PhotoRecordRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PhotoRecordsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _catIdMeta = const VerificationMeta('catId');
  @override
  late final GeneratedColumn<int> catId = GeneratedColumn<int>(
    'cat_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES cats (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _recordedAtMeta = const VerificationMeta(
    'recordedAt',
  );
  @override
  late final GeneratedColumn<int> recordedAt = GeneratedColumn<int>(
    'recorded_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    catId,
    recordedAt,
    note,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'photo_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<PhotoRecordRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('cat_id')) {
      context.handle(
        _catIdMeta,
        catId.isAcceptableOrUnknown(data['cat_id']!, _catIdMeta),
      );
    } else if (isInserting) {
      context.missing(_catIdMeta);
    }
    if (data.containsKey('recorded_at')) {
      context.handle(
        _recordedAtMeta,
        recordedAt.isAcceptableOrUnknown(data['recorded_at']!, _recordedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_recordedAtMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PhotoRecordRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PhotoRecordRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      catId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cat_id'],
      )!,
      recordedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}recorded_at'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $PhotoRecordsTable createAlias(String alias) {
    return $PhotoRecordsTable(attachedDatabase, alias);
  }
}

class PhotoRecordRow extends DataClass implements Insertable<PhotoRecordRow> {
  final int id;
  final int catId;
  final int recordedAt;
  final String? note;
  final int createdAt;
  final int updatedAt;
  const PhotoRecordRow({
    required this.id,
    required this.catId,
    required this.recordedAt,
    this.note,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['cat_id'] = Variable<int>(catId);
    map['recorded_at'] = Variable<int>(recordedAt);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  PhotoRecordsCompanion toCompanion(bool nullToAbsent) {
    return PhotoRecordsCompanion(
      id: Value(id),
      catId: Value(catId),
      recordedAt: Value(recordedAt),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory PhotoRecordRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PhotoRecordRow(
      id: serializer.fromJson<int>(json['id']),
      catId: serializer.fromJson<int>(json['catId']),
      recordedAt: serializer.fromJson<int>(json['recordedAt']),
      note: serializer.fromJson<String?>(json['note']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'catId': serializer.toJson<int>(catId),
      'recordedAt': serializer.toJson<int>(recordedAt),
      'note': serializer.toJson<String?>(note),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  PhotoRecordRow copyWith({
    int? id,
    int? catId,
    int? recordedAt,
    Value<String?> note = const Value.absent(),
    int? createdAt,
    int? updatedAt,
  }) => PhotoRecordRow(
    id: id ?? this.id,
    catId: catId ?? this.catId,
    recordedAt: recordedAt ?? this.recordedAt,
    note: note.present ? note.value : this.note,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  PhotoRecordRow copyWithCompanion(PhotoRecordsCompanion data) {
    return PhotoRecordRow(
      id: data.id.present ? data.id.value : this.id,
      catId: data.catId.present ? data.catId.value : this.catId,
      recordedAt: data.recordedAt.present
          ? data.recordedAt.value
          : this.recordedAt,
      note: data.note.present ? data.note.value : this.note,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PhotoRecordRow(')
          ..write('id: $id, ')
          ..write('catId: $catId, ')
          ..write('recordedAt: $recordedAt, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, catId, recordedAt, note, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PhotoRecordRow &&
          other.id == this.id &&
          other.catId == this.catId &&
          other.recordedAt == this.recordedAt &&
          other.note == this.note &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class PhotoRecordsCompanion extends UpdateCompanion<PhotoRecordRow> {
  final Value<int> id;
  final Value<int> catId;
  final Value<int> recordedAt;
  final Value<String?> note;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  const PhotoRecordsCompanion({
    this.id = const Value.absent(),
    this.catId = const Value.absent(),
    this.recordedAt = const Value.absent(),
    this.note = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  PhotoRecordsCompanion.insert({
    this.id = const Value.absent(),
    required int catId,
    required int recordedAt,
    this.note = const Value.absent(),
    required int createdAt,
    required int updatedAt,
  }) : catId = Value(catId),
       recordedAt = Value(recordedAt),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<PhotoRecordRow> custom({
    Expression<int>? id,
    Expression<int>? catId,
    Expression<int>? recordedAt,
    Expression<String>? note,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (catId != null) 'cat_id': catId,
      if (recordedAt != null) 'recorded_at': recordedAt,
      if (note != null) 'note': note,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  PhotoRecordsCompanion copyWith({
    Value<int>? id,
    Value<int>? catId,
    Value<int>? recordedAt,
    Value<String?>? note,
    Value<int>? createdAt,
    Value<int>? updatedAt,
  }) {
    return PhotoRecordsCompanion(
      id: id ?? this.id,
      catId: catId ?? this.catId,
      recordedAt: recordedAt ?? this.recordedAt,
      note: note ?? this.note,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (catId.present) {
      map['cat_id'] = Variable<int>(catId.value);
    }
    if (recordedAt.present) {
      map['recorded_at'] = Variable<int>(recordedAt.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PhotoRecordsCompanion(')
          ..write('id: $id, ')
          ..write('catId: $catId, ')
          ..write('recordedAt: $recordedAt, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $DailyNotesTable extends DailyNotes
    with TableInfo<$DailyNotesTable, DailyNoteRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DailyNotesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _catIdMeta = const VerificationMeta('catId');
  @override
  late final GeneratedColumn<int> catId = GeneratedColumn<int>(
    'cat_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES cats (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _localDateMeta = const VerificationMeta(
    'localDate',
  );
  @override
  late final GeneratedColumn<String> localDate = GeneratedColumn<String>(
    'local_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _generalNoteMeta = const VerificationMeta(
    'generalNote',
  );
  @override
  late final GeneratedColumn<String> generalNote = GeneratedColumn<String>(
    'general_note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    catId,
    localDate,
    generalNote,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'daily_notes';
  @override
  VerificationContext validateIntegrity(
    Insertable<DailyNoteRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('cat_id')) {
      context.handle(
        _catIdMeta,
        catId.isAcceptableOrUnknown(data['cat_id']!, _catIdMeta),
      );
    } else if (isInserting) {
      context.missing(_catIdMeta);
    }
    if (data.containsKey('local_date')) {
      context.handle(
        _localDateMeta,
        localDate.isAcceptableOrUnknown(data['local_date']!, _localDateMeta),
      );
    } else if (isInserting) {
      context.missing(_localDateMeta);
    }
    if (data.containsKey('general_note')) {
      context.handle(
        _generalNoteMeta,
        generalNote.isAcceptableOrUnknown(
          data['general_note']!,
          _generalNoteMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DailyNoteRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DailyNoteRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      catId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cat_id'],
      )!,
      localDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_date'],
      )!,
      generalNote: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}general_note'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $DailyNotesTable createAlias(String alias) {
    return $DailyNotesTable(attachedDatabase, alias);
  }
}

class DailyNoteRow extends DataClass implements Insertable<DailyNoteRow> {
  final int id;
  final int catId;

  /// 本地日期 YYYY-MM-DD。
  final String localDate;
  final String? generalNote;
  final int createdAt;
  final int updatedAt;
  const DailyNoteRow({
    required this.id,
    required this.catId,
    required this.localDate,
    this.generalNote,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['cat_id'] = Variable<int>(catId);
    map['local_date'] = Variable<String>(localDate);
    if (!nullToAbsent || generalNote != null) {
      map['general_note'] = Variable<String>(generalNote);
    }
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  DailyNotesCompanion toCompanion(bool nullToAbsent) {
    return DailyNotesCompanion(
      id: Value(id),
      catId: Value(catId),
      localDate: Value(localDate),
      generalNote: generalNote == null && nullToAbsent
          ? const Value.absent()
          : Value(generalNote),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory DailyNoteRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DailyNoteRow(
      id: serializer.fromJson<int>(json['id']),
      catId: serializer.fromJson<int>(json['catId']),
      localDate: serializer.fromJson<String>(json['localDate']),
      generalNote: serializer.fromJson<String?>(json['generalNote']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'catId': serializer.toJson<int>(catId),
      'localDate': serializer.toJson<String>(localDate),
      'generalNote': serializer.toJson<String?>(generalNote),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  DailyNoteRow copyWith({
    int? id,
    int? catId,
    String? localDate,
    Value<String?> generalNote = const Value.absent(),
    int? createdAt,
    int? updatedAt,
  }) => DailyNoteRow(
    id: id ?? this.id,
    catId: catId ?? this.catId,
    localDate: localDate ?? this.localDate,
    generalNote: generalNote.present ? generalNote.value : this.generalNote,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  DailyNoteRow copyWithCompanion(DailyNotesCompanion data) {
    return DailyNoteRow(
      id: data.id.present ? data.id.value : this.id,
      catId: data.catId.present ? data.catId.value : this.catId,
      localDate: data.localDate.present ? data.localDate.value : this.localDate,
      generalNote: data.generalNote.present
          ? data.generalNote.value
          : this.generalNote,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DailyNoteRow(')
          ..write('id: $id, ')
          ..write('catId: $catId, ')
          ..write('localDate: $localDate, ')
          ..write('generalNote: $generalNote, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, catId, localDate, generalNote, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DailyNoteRow &&
          other.id == this.id &&
          other.catId == this.catId &&
          other.localDate == this.localDate &&
          other.generalNote == this.generalNote &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class DailyNotesCompanion extends UpdateCompanion<DailyNoteRow> {
  final Value<int> id;
  final Value<int> catId;
  final Value<String> localDate;
  final Value<String?> generalNote;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  const DailyNotesCompanion({
    this.id = const Value.absent(),
    this.catId = const Value.absent(),
    this.localDate = const Value.absent(),
    this.generalNote = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  DailyNotesCompanion.insert({
    this.id = const Value.absent(),
    required int catId,
    required String localDate,
    this.generalNote = const Value.absent(),
    required int createdAt,
    required int updatedAt,
  }) : catId = Value(catId),
       localDate = Value(localDate),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<DailyNoteRow> custom({
    Expression<int>? id,
    Expression<int>? catId,
    Expression<String>? localDate,
    Expression<String>? generalNote,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (catId != null) 'cat_id': catId,
      if (localDate != null) 'local_date': localDate,
      if (generalNote != null) 'general_note': generalNote,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  DailyNotesCompanion copyWith({
    Value<int>? id,
    Value<int>? catId,
    Value<String>? localDate,
    Value<String?>? generalNote,
    Value<int>? createdAt,
    Value<int>? updatedAt,
  }) {
    return DailyNotesCompanion(
      id: id ?? this.id,
      catId: catId ?? this.catId,
      localDate: localDate ?? this.localDate,
      generalNote: generalNote ?? this.generalNote,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (catId.present) {
      map['cat_id'] = Variable<int>(catId.value);
    }
    if (localDate.present) {
      map['local_date'] = Variable<String>(localDate.value);
    }
    if (generalNote.present) {
      map['general_note'] = Variable<String>(generalNote.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DailyNotesCompanion(')
          ..write('id: $id, ')
          ..write('catId: $catId, ')
          ..write('localDate: $localDate, ')
          ..write('generalNote: $generalNote, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $RemindersTable extends Reminders
    with TableInfo<$RemindersTable, ReminderRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RemindersTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _catIdMeta = const VerificationMeta('catId');
  @override
  late final GeneratedColumn<int> catId = GeneratedColumn<int>(
    'cat_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES cats (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _reminderTypeMeta = const VerificationMeta(
    'reminderType',
  );
  @override
  late final GeneratedColumn<String> reminderType = GeneratedColumn<String>(
    'reminder_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  static const VerificationMeta _detailMeta = const VerificationMeta('detail');
  @override
  late final GeneratedColumn<String> detail = GeneratedColumn<String>(
    'detail',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _hourMeta = const VerificationMeta('hour');
  @override
  late final GeneratedColumn<int> hour = GeneratedColumn<int>(
    'hour',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _minuteMeta = const VerificationMeta('minute');
  @override
  late final GeneratedColumn<int> minute = GeneratedColumn<int>(
    'minute',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _weekdaysMaskMeta = const VerificationMeta(
    'weekdaysMask',
  );
  @override
  late final GeneratedColumn<int> weekdaysMask = GeneratedColumn<int>(
    'weekdays_mask',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(127),
  );
  static const VerificationMeta _enabledMeta = const VerificationMeta(
    'enabled',
  );
  @override
  late final GeneratedColumn<bool> enabled = GeneratedColumn<bool>(
    'enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    catId,
    reminderType,
    title,
    detail,
    hour,
    minute,
    weekdaysMask,
    enabled,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'reminders';
  @override
  VerificationContext validateIntegrity(
    Insertable<ReminderRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('cat_id')) {
      context.handle(
        _catIdMeta,
        catId.isAcceptableOrUnknown(data['cat_id']!, _catIdMeta),
      );
    } else if (isInserting) {
      context.missing(_catIdMeta);
    }
    if (data.containsKey('reminder_type')) {
      context.handle(
        _reminderTypeMeta,
        reminderType.isAcceptableOrUnknown(
          data['reminder_type']!,
          _reminderTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_reminderTypeMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('detail')) {
      context.handle(
        _detailMeta,
        detail.isAcceptableOrUnknown(data['detail']!, _detailMeta),
      );
    }
    if (data.containsKey('hour')) {
      context.handle(
        _hourMeta,
        hour.isAcceptableOrUnknown(data['hour']!, _hourMeta),
      );
    } else if (isInserting) {
      context.missing(_hourMeta);
    }
    if (data.containsKey('minute')) {
      context.handle(
        _minuteMeta,
        minute.isAcceptableOrUnknown(data['minute']!, _minuteMeta),
      );
    } else if (isInserting) {
      context.missing(_minuteMeta);
    }
    if (data.containsKey('weekdays_mask')) {
      context.handle(
        _weekdaysMaskMeta,
        weekdaysMask.isAcceptableOrUnknown(
          data['weekdays_mask']!,
          _weekdaysMaskMeta,
        ),
      );
    }
    if (data.containsKey('enabled')) {
      context.handle(
        _enabledMeta,
        enabled.isAcceptableOrUnknown(data['enabled']!, _enabledMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ReminderRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReminderRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      catId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cat_id'],
      )!,
      reminderType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reminder_type'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      detail: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}detail'],
      ),
      hour: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}hour'],
      )!,
      minute: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}minute'],
      )!,
      weekdaysMask: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}weekdays_mask'],
      )!,
      enabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}enabled'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $RemindersTable createAlias(String alias) {
    return $RemindersTable(attachedDatabase, alias);
  }
}

class ReminderRow extends DataClass implements Insertable<ReminderRow> {
  final int id;
  final int catId;
  final String reminderType;
  final String title;
  final String? detail;
  final int hour;
  final int minute;

  /// 位掩码，默认 127（星期一到星期日全选）。
  final int weekdaysMask;
  final bool enabled;
  final int createdAt;
  const ReminderRow({
    required this.id,
    required this.catId,
    required this.reminderType,
    required this.title,
    this.detail,
    required this.hour,
    required this.minute,
    required this.weekdaysMask,
    required this.enabled,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['cat_id'] = Variable<int>(catId);
    map['reminder_type'] = Variable<String>(reminderType);
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || detail != null) {
      map['detail'] = Variable<String>(detail);
    }
    map['hour'] = Variable<int>(hour);
    map['minute'] = Variable<int>(minute);
    map['weekdays_mask'] = Variable<int>(weekdaysMask);
    map['enabled'] = Variable<bool>(enabled);
    map['created_at'] = Variable<int>(createdAt);
    return map;
  }

  RemindersCompanion toCompanion(bool nullToAbsent) {
    return RemindersCompanion(
      id: Value(id),
      catId: Value(catId),
      reminderType: Value(reminderType),
      title: Value(title),
      detail: detail == null && nullToAbsent
          ? const Value.absent()
          : Value(detail),
      hour: Value(hour),
      minute: Value(minute),
      weekdaysMask: Value(weekdaysMask),
      enabled: Value(enabled),
      createdAt: Value(createdAt),
    );
  }

  factory ReminderRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReminderRow(
      id: serializer.fromJson<int>(json['id']),
      catId: serializer.fromJson<int>(json['catId']),
      reminderType: serializer.fromJson<String>(json['reminderType']),
      title: serializer.fromJson<String>(json['title']),
      detail: serializer.fromJson<String?>(json['detail']),
      hour: serializer.fromJson<int>(json['hour']),
      minute: serializer.fromJson<int>(json['minute']),
      weekdaysMask: serializer.fromJson<int>(json['weekdaysMask']),
      enabled: serializer.fromJson<bool>(json['enabled']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'catId': serializer.toJson<int>(catId),
      'reminderType': serializer.toJson<String>(reminderType),
      'title': serializer.toJson<String>(title),
      'detail': serializer.toJson<String?>(detail),
      'hour': serializer.toJson<int>(hour),
      'minute': serializer.toJson<int>(minute),
      'weekdaysMask': serializer.toJson<int>(weekdaysMask),
      'enabled': serializer.toJson<bool>(enabled),
      'createdAt': serializer.toJson<int>(createdAt),
    };
  }

  ReminderRow copyWith({
    int? id,
    int? catId,
    String? reminderType,
    String? title,
    Value<String?> detail = const Value.absent(),
    int? hour,
    int? minute,
    int? weekdaysMask,
    bool? enabled,
    int? createdAt,
  }) => ReminderRow(
    id: id ?? this.id,
    catId: catId ?? this.catId,
    reminderType: reminderType ?? this.reminderType,
    title: title ?? this.title,
    detail: detail.present ? detail.value : this.detail,
    hour: hour ?? this.hour,
    minute: minute ?? this.minute,
    weekdaysMask: weekdaysMask ?? this.weekdaysMask,
    enabled: enabled ?? this.enabled,
    createdAt: createdAt ?? this.createdAt,
  );
  ReminderRow copyWithCompanion(RemindersCompanion data) {
    return ReminderRow(
      id: data.id.present ? data.id.value : this.id,
      catId: data.catId.present ? data.catId.value : this.catId,
      reminderType: data.reminderType.present
          ? data.reminderType.value
          : this.reminderType,
      title: data.title.present ? data.title.value : this.title,
      detail: data.detail.present ? data.detail.value : this.detail,
      hour: data.hour.present ? data.hour.value : this.hour,
      minute: data.minute.present ? data.minute.value : this.minute,
      weekdaysMask: data.weekdaysMask.present
          ? data.weekdaysMask.value
          : this.weekdaysMask,
      enabled: data.enabled.present ? data.enabled.value : this.enabled,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReminderRow(')
          ..write('id: $id, ')
          ..write('catId: $catId, ')
          ..write('reminderType: $reminderType, ')
          ..write('title: $title, ')
          ..write('detail: $detail, ')
          ..write('hour: $hour, ')
          ..write('minute: $minute, ')
          ..write('weekdaysMask: $weekdaysMask, ')
          ..write('enabled: $enabled, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    catId,
    reminderType,
    title,
    detail,
    hour,
    minute,
    weekdaysMask,
    enabled,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReminderRow &&
          other.id == this.id &&
          other.catId == this.catId &&
          other.reminderType == this.reminderType &&
          other.title == this.title &&
          other.detail == this.detail &&
          other.hour == this.hour &&
          other.minute == this.minute &&
          other.weekdaysMask == this.weekdaysMask &&
          other.enabled == this.enabled &&
          other.createdAt == this.createdAt);
}

class RemindersCompanion extends UpdateCompanion<ReminderRow> {
  final Value<int> id;
  final Value<int> catId;
  final Value<String> reminderType;
  final Value<String> title;
  final Value<String?> detail;
  final Value<int> hour;
  final Value<int> minute;
  final Value<int> weekdaysMask;
  final Value<bool> enabled;
  final Value<int> createdAt;
  const RemindersCompanion({
    this.id = const Value.absent(),
    this.catId = const Value.absent(),
    this.reminderType = const Value.absent(),
    this.title = const Value.absent(),
    this.detail = const Value.absent(),
    this.hour = const Value.absent(),
    this.minute = const Value.absent(),
    this.weekdaysMask = const Value.absent(),
    this.enabled = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  RemindersCompanion.insert({
    this.id = const Value.absent(),
    required int catId,
    required String reminderType,
    required String title,
    this.detail = const Value.absent(),
    required int hour,
    required int minute,
    this.weekdaysMask = const Value.absent(),
    this.enabled = const Value.absent(),
    required int createdAt,
  }) : catId = Value(catId),
       reminderType = Value(reminderType),
       title = Value(title),
       hour = Value(hour),
       minute = Value(minute),
       createdAt = Value(createdAt);
  static Insertable<ReminderRow> custom({
    Expression<int>? id,
    Expression<int>? catId,
    Expression<String>? reminderType,
    Expression<String>? title,
    Expression<String>? detail,
    Expression<int>? hour,
    Expression<int>? minute,
    Expression<int>? weekdaysMask,
    Expression<bool>? enabled,
    Expression<int>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (catId != null) 'cat_id': catId,
      if (reminderType != null) 'reminder_type': reminderType,
      if (title != null) 'title': title,
      if (detail != null) 'detail': detail,
      if (hour != null) 'hour': hour,
      if (minute != null) 'minute': minute,
      if (weekdaysMask != null) 'weekdays_mask': weekdaysMask,
      if (enabled != null) 'enabled': enabled,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  RemindersCompanion copyWith({
    Value<int>? id,
    Value<int>? catId,
    Value<String>? reminderType,
    Value<String>? title,
    Value<String?>? detail,
    Value<int>? hour,
    Value<int>? minute,
    Value<int>? weekdaysMask,
    Value<bool>? enabled,
    Value<int>? createdAt,
  }) {
    return RemindersCompanion(
      id: id ?? this.id,
      catId: catId ?? this.catId,
      reminderType: reminderType ?? this.reminderType,
      title: title ?? this.title,
      detail: detail ?? this.detail,
      hour: hour ?? this.hour,
      minute: minute ?? this.minute,
      weekdaysMask: weekdaysMask ?? this.weekdaysMask,
      enabled: enabled ?? this.enabled,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (catId.present) {
      map['cat_id'] = Variable<int>(catId.value);
    }
    if (reminderType.present) {
      map['reminder_type'] = Variable<String>(reminderType.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (detail.present) {
      map['detail'] = Variable<String>(detail.value);
    }
    if (hour.present) {
      map['hour'] = Variable<int>(hour.value);
    }
    if (minute.present) {
      map['minute'] = Variable<int>(minute.value);
    }
    if (weekdaysMask.present) {
      map['weekdays_mask'] = Variable<int>(weekdaysMask.value);
    }
    if (enabled.present) {
      map['enabled'] = Variable<bool>(enabled.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RemindersCompanion(')
          ..write('id: $id, ')
          ..write('catId: $catId, ')
          ..write('reminderType: $reminderType, ')
          ..write('title: $title, ')
          ..write('detail: $detail, ')
          ..write('hour: $hour, ')
          ..write('minute: $minute, ')
          ..write('weekdaysMask: $weekdaysMask, ')
          ..write('enabled: $enabled, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $CatsTable cats = $CatsTable(this);
  late final $FoodCatalogTable foodCatalog = $FoodCatalogTable(this);
  late final $FeedingRecordsTable feedingRecords = $FeedingRecordsTable(this);
  late final $WaterRecordsTable waterRecords = $WaterRecordsTable(this);
  late final $LitterRecordsTable litterRecords = $LitterRecordsTable(this);
  late final $WeightRecordsTable weightRecords = $WeightRecordsTable(this);
  late final $MedicationsTable medications = $MedicationsTable(this);
  late final $MedicationRecordsTable medicationRecords =
      $MedicationRecordsTable(this);
  late final $MoodRecordsTable moodRecords = $MoodRecordsTable(this);
  late final $EnvironmentRecordsTable environmentRecords =
      $EnvironmentRecordsTable(this);
  late final $MediaAttachmentsTable mediaAttachments = $MediaAttachmentsTable(
    this,
  );
  late final $MedicalRecordsTable medicalRecords = $MedicalRecordsTable(this);
  late final $PhotoRecordsTable photoRecords = $PhotoRecordsTable(this);
  late final $DailyNotesTable dailyNotes = $DailyNotesTable(this);
  late final $RemindersTable reminders = $RemindersTable(this);
  late final Index idxFeedingCatTime = Index(
    'idx_feeding_cat_time',
    'CREATE INDEX idx_feeding_cat_time ON feeding_records (cat_id, recorded_at)',
  );
  late final Index idxWaterCatTime = Index(
    'idx_water_cat_time',
    'CREATE INDEX idx_water_cat_time ON water_records (cat_id, recorded_at)',
  );
  late final Index idxLitterCatTime = Index(
    'idx_litter_cat_time',
    'CREATE INDEX idx_litter_cat_time ON litter_records (cat_id, recorded_at)',
  );
  late final Index idxWeightCatTime = Index(
    'idx_weight_cat_time',
    'CREATE INDEX idx_weight_cat_time ON weight_records (cat_id, recorded_at)',
  );
  late final Index idxMedicineCatTime = Index(
    'idx_medicine_cat_time',
    'CREATE INDEX idx_medicine_cat_time ON medication_records (cat_id, recorded_at)',
  );
  late final Index idxMoodCatTime = Index(
    'idx_mood_cat_time',
    'CREATE INDEX idx_mood_cat_time ON mood_records (cat_id, recorded_at)',
  );
  late final Index idxEnvironmentCatTime = Index(
    'idx_environment_cat_time',
    'CREATE INDEX idx_environment_cat_time ON environment_records (cat_id, recorded_at)',
  );
  late final Index idxMediaOwner = Index(
    'idx_media_owner',
    'CREATE INDEX idx_media_owner ON media_attachments (owner_type, owner_id)',
  );
  late final Index idxMedicalCatTime = Index(
    'idx_medical_cat_time',
    'CREATE INDEX idx_medical_cat_time ON medical_records (cat_id, visit_at)',
  );
  late final Index idxPhotoCatTime = Index(
    'idx_photo_cat_time',
    'CREATE INDEX idx_photo_cat_time ON photo_records (cat_id, recorded_at)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    cats,
    foodCatalog,
    feedingRecords,
    waterRecords,
    litterRecords,
    weightRecords,
    medications,
    medicationRecords,
    moodRecords,
    environmentRecords,
    mediaAttachments,
    medicalRecords,
    photoRecords,
    dailyNotes,
    reminders,
    idxFeedingCatTime,
    idxWaterCatTime,
    idxLitterCatTime,
    idxWeightCatTime,
    idxMedicineCatTime,
    idxMoodCatTime,
    idxEnvironmentCatTime,
    idxMediaOwner,
    idxMedicalCatTime,
    idxPhotoCatTime,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'cats',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('food_catalog', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'cats',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('feeding_records', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'food_catalog',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('feeding_records', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'cats',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('water_records', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'cats',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('litter_records', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'cats',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('weight_records', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'cats',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('medications', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'cats',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('medication_records', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'medications',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('medication_records', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'cats',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('mood_records', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'cats',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('environment_records', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'cats',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('media_attachments', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'cats',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('medical_records', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'cats',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('photo_records', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'cats',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('daily_notes', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'cats',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('reminders', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$CatsTableCreateCompanionBuilder =
    CatsCompanion Function({
      Value<int> id,
      required String name,
      Value<String?> avatarPath,
      Value<String?> birthday,
      Value<String?> gender,
      Value<String?> breed,
      Value<bool?> neutered,
      Value<String?> memo,
      required int createdAt,
      required int updatedAt,
      Value<bool> isArchived,
    });
typedef $$CatsTableUpdateCompanionBuilder =
    CatsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String?> avatarPath,
      Value<String?> birthday,
      Value<String?> gender,
      Value<String?> breed,
      Value<bool?> neutered,
      Value<String?> memo,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<bool> isArchived,
    });

final class $$CatsTableReferences
    extends BaseReferences<_$AppDatabase, $CatsTable, CatRow> {
  $$CatsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$FoodCatalogTable, List<FoodCatalogRow>>
  _foodCatalogRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.foodCatalog,
    aliasName: 'cats__id__food_catalog__cat_id',
  );

  $$FoodCatalogTableProcessedTableManager get foodCatalogRefs {
    final manager = $$FoodCatalogTableTableManager(
      $_db,
      $_db.foodCatalog,
    ).filter((f) => f.catId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_foodCatalogRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$FeedingRecordsTable, List<FeedingRecordRow>>
  _feedingRecordsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.feedingRecords,
    aliasName: 'cats__id__feeding_records__cat_id',
  );

  $$FeedingRecordsTableProcessedTableManager get feedingRecordsRefs {
    final manager = $$FeedingRecordsTableTableManager(
      $_db,
      $_db.feedingRecords,
    ).filter((f) => f.catId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_feedingRecordsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$WaterRecordsTable, List<WaterRecordRow>>
  _waterRecordsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.waterRecords,
    aliasName: 'cats__id__water_records__cat_id',
  );

  $$WaterRecordsTableProcessedTableManager get waterRecordsRefs {
    final manager = $$WaterRecordsTableTableManager(
      $_db,
      $_db.waterRecords,
    ).filter((f) => f.catId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_waterRecordsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$LitterRecordsTable, List<LitterRecordRow>>
  _litterRecordsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.litterRecords,
    aliasName: 'cats__id__litter_records__cat_id',
  );

  $$LitterRecordsTableProcessedTableManager get litterRecordsRefs {
    final manager = $$LitterRecordsTableTableManager(
      $_db,
      $_db.litterRecords,
    ).filter((f) => f.catId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_litterRecordsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$WeightRecordsTable, List<WeightRecordRow>>
  _weightRecordsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.weightRecords,
    aliasName: 'cats__id__weight_records__cat_id',
  );

  $$WeightRecordsTableProcessedTableManager get weightRecordsRefs {
    final manager = $$WeightRecordsTableTableManager(
      $_db,
      $_db.weightRecords,
    ).filter((f) => f.catId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_weightRecordsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$MedicationsTable, List<MedicationRow>>
  _medicationsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.medications,
    aliasName: 'cats__id__medications__cat_id',
  );

  $$MedicationsTableProcessedTableManager get medicationsRefs {
    final manager = $$MedicationsTableTableManager(
      $_db,
      $_db.medications,
    ).filter((f) => f.catId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_medicationsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$MedicationRecordsTable, List<MedicationRecordRow>>
  _medicationRecordsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.medicationRecords,
        aliasName: 'cats__id__medication_records__cat_id',
      );

  $$MedicationRecordsTableProcessedTableManager get medicationRecordsRefs {
    final manager = $$MedicationRecordsTableTableManager(
      $_db,
      $_db.medicationRecords,
    ).filter((f) => f.catId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _medicationRecordsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$MoodRecordsTable, List<MoodRecordRow>>
  _moodRecordsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.moodRecords,
    aliasName: 'cats__id__mood_records__cat_id',
  );

  $$MoodRecordsTableProcessedTableManager get moodRecordsRefs {
    final manager = $$MoodRecordsTableTableManager(
      $_db,
      $_db.moodRecords,
    ).filter((f) => f.catId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_moodRecordsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $EnvironmentRecordsTable,
    List<EnvironmentRecordRow>
  >
  _environmentRecordsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.environmentRecords,
        aliasName: 'cats__id__environment_records__cat_id',
      );

  $$EnvironmentRecordsTableProcessedTableManager get environmentRecordsRefs {
    final manager = $$EnvironmentRecordsTableTableManager(
      $_db,
      $_db.environmentRecords,
    ).filter((f) => f.catId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _environmentRecordsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$MediaAttachmentsTable, List<MediaAttachmentRow>>
  _mediaAttachmentsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.mediaAttachments,
    aliasName: 'cats__id__media_attachments__cat_id',
  );

  $$MediaAttachmentsTableProcessedTableManager get mediaAttachmentsRefs {
    final manager = $$MediaAttachmentsTableTableManager(
      $_db,
      $_db.mediaAttachments,
    ).filter((f) => f.catId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _mediaAttachmentsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$MedicalRecordsTable, List<MedicalRecordRow>>
  _medicalRecordsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.medicalRecords,
    aliasName: 'cats__id__medical_records__cat_id',
  );

  $$MedicalRecordsTableProcessedTableManager get medicalRecordsRefs {
    final manager = $$MedicalRecordsTableTableManager(
      $_db,
      $_db.medicalRecords,
    ).filter((f) => f.catId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_medicalRecordsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PhotoRecordsTable, List<PhotoRecordRow>>
  _photoRecordsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.photoRecords,
    aliasName: 'cats__id__photo_records__cat_id',
  );

  $$PhotoRecordsTableProcessedTableManager get photoRecordsRefs {
    final manager = $$PhotoRecordsTableTableManager(
      $_db,
      $_db.photoRecords,
    ).filter((f) => f.catId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_photoRecordsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$DailyNotesTable, List<DailyNoteRow>>
  _dailyNotesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.dailyNotes,
    aliasName: 'cats__id__daily_notes__cat_id',
  );

  $$DailyNotesTableProcessedTableManager get dailyNotesRefs {
    final manager = $$DailyNotesTableTableManager(
      $_db,
      $_db.dailyNotes,
    ).filter((f) => f.catId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_dailyNotesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$RemindersTable, List<ReminderRow>>
  _remindersRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.reminders,
    aliasName: 'cats__id__reminders__cat_id',
  );

  $$RemindersTableProcessedTableManager get remindersRefs {
    final manager = $$RemindersTableTableManager(
      $_db,
      $_db.reminders,
    ).filter((f) => f.catId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_remindersRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$CatsTableFilterComposer extends Composer<_$AppDatabase, $CatsTable> {
  $$CatsTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get avatarPath => $composableBuilder(
    column: $table.avatarPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get birthday => $composableBuilder(
    column: $table.birthday,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get gender => $composableBuilder(
    column: $table.gender,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get breed => $composableBuilder(
    column: $table.breed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get neutered => $composableBuilder(
    column: $table.neutered,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get memo => $composableBuilder(
    column: $table.memo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isArchived => $composableBuilder(
    column: $table.isArchived,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> foodCatalogRefs(
    Expression<bool> Function($$FoodCatalogTableFilterComposer f) f,
  ) {
    final $$FoodCatalogTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.foodCatalog,
      getReferencedColumn: (t) => t.catId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FoodCatalogTableFilterComposer(
            $db: $db,
            $table: $db.foodCatalog,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> feedingRecordsRefs(
    Expression<bool> Function($$FeedingRecordsTableFilterComposer f) f,
  ) {
    final $$FeedingRecordsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.feedingRecords,
      getReferencedColumn: (t) => t.catId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FeedingRecordsTableFilterComposer(
            $db: $db,
            $table: $db.feedingRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> waterRecordsRefs(
    Expression<bool> Function($$WaterRecordsTableFilterComposer f) f,
  ) {
    final $$WaterRecordsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.waterRecords,
      getReferencedColumn: (t) => t.catId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WaterRecordsTableFilterComposer(
            $db: $db,
            $table: $db.waterRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> litterRecordsRefs(
    Expression<bool> Function($$LitterRecordsTableFilterComposer f) f,
  ) {
    final $$LitterRecordsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.litterRecords,
      getReferencedColumn: (t) => t.catId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LitterRecordsTableFilterComposer(
            $db: $db,
            $table: $db.litterRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> weightRecordsRefs(
    Expression<bool> Function($$WeightRecordsTableFilterComposer f) f,
  ) {
    final $$WeightRecordsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.weightRecords,
      getReferencedColumn: (t) => t.catId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WeightRecordsTableFilterComposer(
            $db: $db,
            $table: $db.weightRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> medicationsRefs(
    Expression<bool> Function($$MedicationsTableFilterComposer f) f,
  ) {
    final $$MedicationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.medications,
      getReferencedColumn: (t) => t.catId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MedicationsTableFilterComposer(
            $db: $db,
            $table: $db.medications,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> medicationRecordsRefs(
    Expression<bool> Function($$MedicationRecordsTableFilterComposer f) f,
  ) {
    final $$MedicationRecordsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.medicationRecords,
      getReferencedColumn: (t) => t.catId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MedicationRecordsTableFilterComposer(
            $db: $db,
            $table: $db.medicationRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> moodRecordsRefs(
    Expression<bool> Function($$MoodRecordsTableFilterComposer f) f,
  ) {
    final $$MoodRecordsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.moodRecords,
      getReferencedColumn: (t) => t.catId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MoodRecordsTableFilterComposer(
            $db: $db,
            $table: $db.moodRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> environmentRecordsRefs(
    Expression<bool> Function($$EnvironmentRecordsTableFilterComposer f) f,
  ) {
    final $$EnvironmentRecordsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.environmentRecords,
      getReferencedColumn: (t) => t.catId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EnvironmentRecordsTableFilterComposer(
            $db: $db,
            $table: $db.environmentRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> mediaAttachmentsRefs(
    Expression<bool> Function($$MediaAttachmentsTableFilterComposer f) f,
  ) {
    final $$MediaAttachmentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.mediaAttachments,
      getReferencedColumn: (t) => t.catId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MediaAttachmentsTableFilterComposer(
            $db: $db,
            $table: $db.mediaAttachments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> medicalRecordsRefs(
    Expression<bool> Function($$MedicalRecordsTableFilterComposer f) f,
  ) {
    final $$MedicalRecordsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.medicalRecords,
      getReferencedColumn: (t) => t.catId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MedicalRecordsTableFilterComposer(
            $db: $db,
            $table: $db.medicalRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> photoRecordsRefs(
    Expression<bool> Function($$PhotoRecordsTableFilterComposer f) f,
  ) {
    final $$PhotoRecordsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.photoRecords,
      getReferencedColumn: (t) => t.catId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PhotoRecordsTableFilterComposer(
            $db: $db,
            $table: $db.photoRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> dailyNotesRefs(
    Expression<bool> Function($$DailyNotesTableFilterComposer f) f,
  ) {
    final $$DailyNotesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.dailyNotes,
      getReferencedColumn: (t) => t.catId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DailyNotesTableFilterComposer(
            $db: $db,
            $table: $db.dailyNotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> remindersRefs(
    Expression<bool> Function($$RemindersTableFilterComposer f) f,
  ) {
    final $$RemindersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.reminders,
      getReferencedColumn: (t) => t.catId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RemindersTableFilterComposer(
            $db: $db,
            $table: $db.reminders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CatsTableOrderingComposer extends Composer<_$AppDatabase, $CatsTable> {
  $$CatsTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get avatarPath => $composableBuilder(
    column: $table.avatarPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get birthday => $composableBuilder(
    column: $table.birthday,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get gender => $composableBuilder(
    column: $table.gender,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get breed => $composableBuilder(
    column: $table.breed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get neutered => $composableBuilder(
    column: $table.neutered,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get memo => $composableBuilder(
    column: $table.memo,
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

  ColumnOrderings<bool> get isArchived => $composableBuilder(
    column: $table.isArchived,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CatsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CatsTable> {
  $$CatsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get avatarPath => $composableBuilder(
    column: $table.avatarPath,
    builder: (column) => column,
  );

  GeneratedColumn<String> get birthday =>
      $composableBuilder(column: $table.birthday, builder: (column) => column);

  GeneratedColumn<String> get gender =>
      $composableBuilder(column: $table.gender, builder: (column) => column);

  GeneratedColumn<String> get breed =>
      $composableBuilder(column: $table.breed, builder: (column) => column);

  GeneratedColumn<bool> get neutered =>
      $composableBuilder(column: $table.neutered, builder: (column) => column);

  GeneratedColumn<String> get memo =>
      $composableBuilder(column: $table.memo, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<bool> get isArchived => $composableBuilder(
    column: $table.isArchived,
    builder: (column) => column,
  );

  Expression<T> foodCatalogRefs<T extends Object>(
    Expression<T> Function($$FoodCatalogTableAnnotationComposer a) f,
  ) {
    final $$FoodCatalogTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.foodCatalog,
      getReferencedColumn: (t) => t.catId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FoodCatalogTableAnnotationComposer(
            $db: $db,
            $table: $db.foodCatalog,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> feedingRecordsRefs<T extends Object>(
    Expression<T> Function($$FeedingRecordsTableAnnotationComposer a) f,
  ) {
    final $$FeedingRecordsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.feedingRecords,
      getReferencedColumn: (t) => t.catId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FeedingRecordsTableAnnotationComposer(
            $db: $db,
            $table: $db.feedingRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> waterRecordsRefs<T extends Object>(
    Expression<T> Function($$WaterRecordsTableAnnotationComposer a) f,
  ) {
    final $$WaterRecordsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.waterRecords,
      getReferencedColumn: (t) => t.catId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WaterRecordsTableAnnotationComposer(
            $db: $db,
            $table: $db.waterRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> litterRecordsRefs<T extends Object>(
    Expression<T> Function($$LitterRecordsTableAnnotationComposer a) f,
  ) {
    final $$LitterRecordsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.litterRecords,
      getReferencedColumn: (t) => t.catId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LitterRecordsTableAnnotationComposer(
            $db: $db,
            $table: $db.litterRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> weightRecordsRefs<T extends Object>(
    Expression<T> Function($$WeightRecordsTableAnnotationComposer a) f,
  ) {
    final $$WeightRecordsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.weightRecords,
      getReferencedColumn: (t) => t.catId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WeightRecordsTableAnnotationComposer(
            $db: $db,
            $table: $db.weightRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> medicationsRefs<T extends Object>(
    Expression<T> Function($$MedicationsTableAnnotationComposer a) f,
  ) {
    final $$MedicationsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.medications,
      getReferencedColumn: (t) => t.catId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MedicationsTableAnnotationComposer(
            $db: $db,
            $table: $db.medications,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> medicationRecordsRefs<T extends Object>(
    Expression<T> Function($$MedicationRecordsTableAnnotationComposer a) f,
  ) {
    final $$MedicationRecordsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.medicationRecords,
          getReferencedColumn: (t) => t.catId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MedicationRecordsTableAnnotationComposer(
                $db: $db,
                $table: $db.medicationRecords,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> moodRecordsRefs<T extends Object>(
    Expression<T> Function($$MoodRecordsTableAnnotationComposer a) f,
  ) {
    final $$MoodRecordsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.moodRecords,
      getReferencedColumn: (t) => t.catId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MoodRecordsTableAnnotationComposer(
            $db: $db,
            $table: $db.moodRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> environmentRecordsRefs<T extends Object>(
    Expression<T> Function($$EnvironmentRecordsTableAnnotationComposer a) f,
  ) {
    final $$EnvironmentRecordsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.environmentRecords,
          getReferencedColumn: (t) => t.catId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$EnvironmentRecordsTableAnnotationComposer(
                $db: $db,
                $table: $db.environmentRecords,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> mediaAttachmentsRefs<T extends Object>(
    Expression<T> Function($$MediaAttachmentsTableAnnotationComposer a) f,
  ) {
    final $$MediaAttachmentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.mediaAttachments,
      getReferencedColumn: (t) => t.catId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MediaAttachmentsTableAnnotationComposer(
            $db: $db,
            $table: $db.mediaAttachments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> medicalRecordsRefs<T extends Object>(
    Expression<T> Function($$MedicalRecordsTableAnnotationComposer a) f,
  ) {
    final $$MedicalRecordsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.medicalRecords,
      getReferencedColumn: (t) => t.catId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MedicalRecordsTableAnnotationComposer(
            $db: $db,
            $table: $db.medicalRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> photoRecordsRefs<T extends Object>(
    Expression<T> Function($$PhotoRecordsTableAnnotationComposer a) f,
  ) {
    final $$PhotoRecordsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.photoRecords,
      getReferencedColumn: (t) => t.catId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PhotoRecordsTableAnnotationComposer(
            $db: $db,
            $table: $db.photoRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> dailyNotesRefs<T extends Object>(
    Expression<T> Function($$DailyNotesTableAnnotationComposer a) f,
  ) {
    final $$DailyNotesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.dailyNotes,
      getReferencedColumn: (t) => t.catId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DailyNotesTableAnnotationComposer(
            $db: $db,
            $table: $db.dailyNotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> remindersRefs<T extends Object>(
    Expression<T> Function($$RemindersTableAnnotationComposer a) f,
  ) {
    final $$RemindersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.reminders,
      getReferencedColumn: (t) => t.catId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RemindersTableAnnotationComposer(
            $db: $db,
            $table: $db.reminders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CatsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CatsTable,
          CatRow,
          $$CatsTableFilterComposer,
          $$CatsTableOrderingComposer,
          $$CatsTableAnnotationComposer,
          $$CatsTableCreateCompanionBuilder,
          $$CatsTableUpdateCompanionBuilder,
          (CatRow, $$CatsTableReferences),
          CatRow,
          PrefetchHooks Function({
            bool foodCatalogRefs,
            bool feedingRecordsRefs,
            bool waterRecordsRefs,
            bool litterRecordsRefs,
            bool weightRecordsRefs,
            bool medicationsRefs,
            bool medicationRecordsRefs,
            bool moodRecordsRefs,
            bool environmentRecordsRefs,
            bool mediaAttachmentsRefs,
            bool medicalRecordsRefs,
            bool photoRecordsRefs,
            bool dailyNotesRefs,
            bool remindersRefs,
          })
        > {
  $$CatsTableTableManager(_$AppDatabase db, $CatsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CatsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CatsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CatsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> avatarPath = const Value.absent(),
                Value<String?> birthday = const Value.absent(),
                Value<String?> gender = const Value.absent(),
                Value<String?> breed = const Value.absent(),
                Value<bool?> neutered = const Value.absent(),
                Value<String?> memo = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<bool> isArchived = const Value.absent(),
              }) => CatsCompanion(
                id: id,
                name: name,
                avatarPath: avatarPath,
                birthday: birthday,
                gender: gender,
                breed: breed,
                neutered: neutered,
                memo: memo,
                createdAt: createdAt,
                updatedAt: updatedAt,
                isArchived: isArchived,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<String?> avatarPath = const Value.absent(),
                Value<String?> birthday = const Value.absent(),
                Value<String?> gender = const Value.absent(),
                Value<String?> breed = const Value.absent(),
                Value<bool?> neutered = const Value.absent(),
                Value<String?> memo = const Value.absent(),
                required int createdAt,
                required int updatedAt,
                Value<bool> isArchived = const Value.absent(),
              }) => CatsCompanion.insert(
                id: id,
                name: name,
                avatarPath: avatarPath,
                birthday: birthday,
                gender: gender,
                breed: breed,
                neutered: neutered,
                memo: memo,
                createdAt: createdAt,
                updatedAt: updatedAt,
                isArchived: isArchived,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CatsTable, CatRow>(table),
                  $$CatsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                foodCatalogRefs = false,
                feedingRecordsRefs = false,
                waterRecordsRefs = false,
                litterRecordsRefs = false,
                weightRecordsRefs = false,
                medicationsRefs = false,
                medicationRecordsRefs = false,
                moodRecordsRefs = false,
                environmentRecordsRefs = false,
                mediaAttachmentsRefs = false,
                medicalRecordsRefs = false,
                photoRecordsRefs = false,
                dailyNotesRefs = false,
                remindersRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (foodCatalogRefs) db.foodCatalog,
                    if (feedingRecordsRefs) db.feedingRecords,
                    if (waterRecordsRefs) db.waterRecords,
                    if (litterRecordsRefs) db.litterRecords,
                    if (weightRecordsRefs) db.weightRecords,
                    if (medicationsRefs) db.medications,
                    if (medicationRecordsRefs) db.medicationRecords,
                    if (moodRecordsRefs) db.moodRecords,
                    if (environmentRecordsRefs) db.environmentRecords,
                    if (mediaAttachmentsRefs) db.mediaAttachments,
                    if (medicalRecordsRefs) db.medicalRecords,
                    if (photoRecordsRefs) db.photoRecords,
                    if (dailyNotesRefs) db.dailyNotes,
                    if (remindersRefs) db.reminders,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (foodCatalogRefs)
                        await $_getPrefetchedDataByColumns<
                          CatRow,
                          $CatsTable,
                          FoodCatalogRow,
                          $FoodCatalogTable
                        >(
                          currentTable: table,
                          referencedTable: $$CatsTableReferences
                              ._foodCatalogRefsTable(db),
                          managerFromTypedResult: (p0) => $$CatsTableReferences(
                            db,
                            table,
                            p0,
                          ).foodCatalogRefs,
                          currentColumn: 'id',
                          referencedColumn: 'cat_id',
                          typedResults: items,
                        ),
                      if (feedingRecordsRefs)
                        await $_getPrefetchedDataByColumns<
                          CatRow,
                          $CatsTable,
                          FeedingRecordRow,
                          $FeedingRecordsTable
                        >(
                          currentTable: table,
                          referencedTable: $$CatsTableReferences
                              ._feedingRecordsRefsTable(db),
                          managerFromTypedResult: (p0) => $$CatsTableReferences(
                            db,
                            table,
                            p0,
                          ).feedingRecordsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'cat_id',
                          typedResults: items,
                        ),
                      if (waterRecordsRefs)
                        await $_getPrefetchedDataByColumns<
                          CatRow,
                          $CatsTable,
                          WaterRecordRow,
                          $WaterRecordsTable
                        >(
                          currentTable: table,
                          referencedTable: $$CatsTableReferences
                              ._waterRecordsRefsTable(db),
                          managerFromTypedResult: (p0) => $$CatsTableReferences(
                            db,
                            table,
                            p0,
                          ).waterRecordsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'cat_id',
                          typedResults: items,
                        ),
                      if (litterRecordsRefs)
                        await $_getPrefetchedDataByColumns<
                          CatRow,
                          $CatsTable,
                          LitterRecordRow,
                          $LitterRecordsTable
                        >(
                          currentTable: table,
                          referencedTable: $$CatsTableReferences
                              ._litterRecordsRefsTable(db),
                          managerFromTypedResult: (p0) => $$CatsTableReferences(
                            db,
                            table,
                            p0,
                          ).litterRecordsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'cat_id',
                          typedResults: items,
                        ),
                      if (weightRecordsRefs)
                        await $_getPrefetchedDataByColumns<
                          CatRow,
                          $CatsTable,
                          WeightRecordRow,
                          $WeightRecordsTable
                        >(
                          currentTable: table,
                          referencedTable: $$CatsTableReferences
                              ._weightRecordsRefsTable(db),
                          managerFromTypedResult: (p0) => $$CatsTableReferences(
                            db,
                            table,
                            p0,
                          ).weightRecordsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'cat_id',
                          typedResults: items,
                        ),
                      if (medicationsRefs)
                        await $_getPrefetchedDataByColumns<
                          CatRow,
                          $CatsTable,
                          MedicationRow,
                          $MedicationsTable
                        >(
                          currentTable: table,
                          referencedTable: $$CatsTableReferences
                              ._medicationsRefsTable(db),
                          managerFromTypedResult: (p0) => $$CatsTableReferences(
                            db,
                            table,
                            p0,
                          ).medicationsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'cat_id',
                          typedResults: items,
                        ),
                      if (medicationRecordsRefs)
                        await $_getPrefetchedDataByColumns<
                          CatRow,
                          $CatsTable,
                          MedicationRecordRow,
                          $MedicationRecordsTable
                        >(
                          currentTable: table,
                          referencedTable: $$CatsTableReferences
                              ._medicationRecordsRefsTable(db),
                          managerFromTypedResult: (p0) => $$CatsTableReferences(
                            db,
                            table,
                            p0,
                          ).medicationRecordsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'cat_id',
                          typedResults: items,
                        ),
                      if (moodRecordsRefs)
                        await $_getPrefetchedDataByColumns<
                          CatRow,
                          $CatsTable,
                          MoodRecordRow,
                          $MoodRecordsTable
                        >(
                          currentTable: table,
                          referencedTable: $$CatsTableReferences
                              ._moodRecordsRefsTable(db),
                          managerFromTypedResult: (p0) => $$CatsTableReferences(
                            db,
                            table,
                            p0,
                          ).moodRecordsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'cat_id',
                          typedResults: items,
                        ),
                      if (environmentRecordsRefs)
                        await $_getPrefetchedDataByColumns<
                          CatRow,
                          $CatsTable,
                          EnvironmentRecordRow,
                          $EnvironmentRecordsTable
                        >(
                          currentTable: table,
                          referencedTable: $$CatsTableReferences
                              ._environmentRecordsRefsTable(db),
                          managerFromTypedResult: (p0) => $$CatsTableReferences(
                            db,
                            table,
                            p0,
                          ).environmentRecordsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'cat_id',
                          typedResults: items,
                        ),
                      if (mediaAttachmentsRefs)
                        await $_getPrefetchedDataByColumns<
                          CatRow,
                          $CatsTable,
                          MediaAttachmentRow,
                          $MediaAttachmentsTable
                        >(
                          currentTable: table,
                          referencedTable: $$CatsTableReferences
                              ._mediaAttachmentsRefsTable(db),
                          managerFromTypedResult: (p0) => $$CatsTableReferences(
                            db,
                            table,
                            p0,
                          ).mediaAttachmentsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'cat_id',
                          typedResults: items,
                        ),
                      if (medicalRecordsRefs)
                        await $_getPrefetchedDataByColumns<
                          CatRow,
                          $CatsTable,
                          MedicalRecordRow,
                          $MedicalRecordsTable
                        >(
                          currentTable: table,
                          referencedTable: $$CatsTableReferences
                              ._medicalRecordsRefsTable(db),
                          managerFromTypedResult: (p0) => $$CatsTableReferences(
                            db,
                            table,
                            p0,
                          ).medicalRecordsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'cat_id',
                          typedResults: items,
                        ),
                      if (photoRecordsRefs)
                        await $_getPrefetchedDataByColumns<
                          CatRow,
                          $CatsTable,
                          PhotoRecordRow,
                          $PhotoRecordsTable
                        >(
                          currentTable: table,
                          referencedTable: $$CatsTableReferences
                              ._photoRecordsRefsTable(db),
                          managerFromTypedResult: (p0) => $$CatsTableReferences(
                            db,
                            table,
                            p0,
                          ).photoRecordsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'cat_id',
                          typedResults: items,
                        ),
                      if (dailyNotesRefs)
                        await $_getPrefetchedDataByColumns<
                          CatRow,
                          $CatsTable,
                          DailyNoteRow,
                          $DailyNotesTable
                        >(
                          currentTable: table,
                          referencedTable: $$CatsTableReferences
                              ._dailyNotesRefsTable(db),
                          managerFromTypedResult: (p0) => $$CatsTableReferences(
                            db,
                            table,
                            p0,
                          ).dailyNotesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'cat_id',
                          typedResults: items,
                        ),
                      if (remindersRefs)
                        await $_getPrefetchedDataByColumns<
                          CatRow,
                          $CatsTable,
                          ReminderRow,
                          $RemindersTable
                        >(
                          currentTable: table,
                          referencedTable: $$CatsTableReferences
                              ._remindersRefsTable(db),
                          managerFromTypedResult: (p0) => $$CatsTableReferences(
                            db,
                            table,
                            p0,
                          ).remindersRefs,
                          currentColumn: 'id',
                          referencedColumn: 'cat_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$CatsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CatsTable,
      CatRow,
      $$CatsTableFilterComposer,
      $$CatsTableOrderingComposer,
      $$CatsTableAnnotationComposer,
      $$CatsTableCreateCompanionBuilder,
      $$CatsTableUpdateCompanionBuilder,
      (CatRow, $$CatsTableReferences),
      CatRow,
      PrefetchHooks Function({
        bool foodCatalogRefs,
        bool feedingRecordsRefs,
        bool waterRecordsRefs,
        bool litterRecordsRefs,
        bool weightRecordsRefs,
        bool medicationsRefs,
        bool medicationRecordsRefs,
        bool moodRecordsRefs,
        bool environmentRecordsRefs,
        bool mediaAttachmentsRefs,
        bool medicalRecordsRefs,
        bool photoRecordsRefs,
        bool dailyNotesRefs,
        bool remindersRefs,
      })
    >;
typedef $$FoodCatalogTableCreateCompanionBuilder =
    FoodCatalogCompanion Function({
      Value<int> id,
      required int catId,
      required String foodType,
      Value<String?> brand,
      required String name,
      Value<String?> flavor,
      Value<double?> packageSizeG,
      Value<String?> memo,
      required int createdAt,
    });
typedef $$FoodCatalogTableUpdateCompanionBuilder =
    FoodCatalogCompanion Function({
      Value<int> id,
      Value<int> catId,
      Value<String> foodType,
      Value<String?> brand,
      Value<String> name,
      Value<String?> flavor,
      Value<double?> packageSizeG,
      Value<String?> memo,
      Value<int> createdAt,
    });

final class $$FoodCatalogTableReferences
    extends BaseReferences<_$AppDatabase, $FoodCatalogTable, FoodCatalogRow> {
  $$FoodCatalogTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $CatsTable _catIdTable(_$AppDatabase db) =>
      db.cats.createAlias('food_catalog__cat_id__cats__id');

  $$CatsTableProcessedTableManager get catId {
    final $_column = $_itemColumn<int>('cat_id')!;

    final manager = $$CatsTableTableManager(
      $_db,
      $_db.cats,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_catIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$FeedingRecordsTable, List<FeedingRecordRow>>
  _feedingRecordsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.feedingRecords,
    aliasName: 'food_catalog__id__feeding_records__food_id',
  );

  $$FeedingRecordsTableProcessedTableManager get feedingRecordsRefs {
    final manager = $$FeedingRecordsTableTableManager(
      $_db,
      $_db.feedingRecords,
    ).filter((f) => f.foodId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_feedingRecordsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$FoodCatalogTableFilterComposer
    extends Composer<_$AppDatabase, $FoodCatalogTable> {
  $$FoodCatalogTableFilterComposer({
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

  ColumnFilters<String> get foodType => $composableBuilder(
    column: $table.foodType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get brand => $composableBuilder(
    column: $table.brand,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get flavor => $composableBuilder(
    column: $table.flavor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get packageSizeG => $composableBuilder(
    column: $table.packageSizeG,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get memo => $composableBuilder(
    column: $table.memo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$CatsTableFilterComposer get catId {
    final $$CatsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.catId,
      referencedTable: $db.cats,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatsTableFilterComposer(
            $db: $db,
            $table: $db.cats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> feedingRecordsRefs(
    Expression<bool> Function($$FeedingRecordsTableFilterComposer f) f,
  ) {
    final $$FeedingRecordsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.feedingRecords,
      getReferencedColumn: (t) => t.foodId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FeedingRecordsTableFilterComposer(
            $db: $db,
            $table: $db.feedingRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$FoodCatalogTableOrderingComposer
    extends Composer<_$AppDatabase, $FoodCatalogTable> {
  $$FoodCatalogTableOrderingComposer({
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

  ColumnOrderings<String> get foodType => $composableBuilder(
    column: $table.foodType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get brand => $composableBuilder(
    column: $table.brand,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get flavor => $composableBuilder(
    column: $table.flavor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get packageSizeG => $composableBuilder(
    column: $table.packageSizeG,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get memo => $composableBuilder(
    column: $table.memo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$CatsTableOrderingComposer get catId {
    final $$CatsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.catId,
      referencedTable: $db.cats,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatsTableOrderingComposer(
            $db: $db,
            $table: $db.cats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FoodCatalogTableAnnotationComposer
    extends Composer<_$AppDatabase, $FoodCatalogTable> {
  $$FoodCatalogTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get foodType =>
      $composableBuilder(column: $table.foodType, builder: (column) => column);

  GeneratedColumn<String> get brand =>
      $composableBuilder(column: $table.brand, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get flavor =>
      $composableBuilder(column: $table.flavor, builder: (column) => column);

  GeneratedColumn<double> get packageSizeG => $composableBuilder(
    column: $table.packageSizeG,
    builder: (column) => column,
  );

  GeneratedColumn<String> get memo =>
      $composableBuilder(column: $table.memo, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$CatsTableAnnotationComposer get catId {
    final $$CatsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.catId,
      referencedTable: $db.cats,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatsTableAnnotationComposer(
            $db: $db,
            $table: $db.cats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> feedingRecordsRefs<T extends Object>(
    Expression<T> Function($$FeedingRecordsTableAnnotationComposer a) f,
  ) {
    final $$FeedingRecordsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.feedingRecords,
      getReferencedColumn: (t) => t.foodId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FeedingRecordsTableAnnotationComposer(
            $db: $db,
            $table: $db.feedingRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$FoodCatalogTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FoodCatalogTable,
          FoodCatalogRow,
          $$FoodCatalogTableFilterComposer,
          $$FoodCatalogTableOrderingComposer,
          $$FoodCatalogTableAnnotationComposer,
          $$FoodCatalogTableCreateCompanionBuilder,
          $$FoodCatalogTableUpdateCompanionBuilder,
          (FoodCatalogRow, $$FoodCatalogTableReferences),
          FoodCatalogRow,
          PrefetchHooks Function({bool catId, bool feedingRecordsRefs})
        > {
  $$FoodCatalogTableTableManager(_$AppDatabase db, $FoodCatalogTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FoodCatalogTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FoodCatalogTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FoodCatalogTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> catId = const Value.absent(),
                Value<String> foodType = const Value.absent(),
                Value<String?> brand = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> flavor = const Value.absent(),
                Value<double?> packageSizeG = const Value.absent(),
                Value<String?> memo = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
              }) => FoodCatalogCompanion(
                id: id,
                catId: catId,
                foodType: foodType,
                brand: brand,
                name: name,
                flavor: flavor,
                packageSizeG: packageSizeG,
                memo: memo,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int catId,
                required String foodType,
                Value<String?> brand = const Value.absent(),
                required String name,
                Value<String?> flavor = const Value.absent(),
                Value<double?> packageSizeG = const Value.absent(),
                Value<String?> memo = const Value.absent(),
                required int createdAt,
              }) => FoodCatalogCompanion.insert(
                id: id,
                catId: catId,
                foodType: foodType,
                brand: brand,
                name: name,
                flavor: flavor,
                packageSizeG: packageSizeG,
                memo: memo,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FoodCatalogTable, FoodCatalogRow>(table),
                  $$FoodCatalogTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({catId = false, feedingRecordsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (feedingRecordsRefs) db.feedingRecords,
              ],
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
                    if (catId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.catId,
                                referencedTable: $$FoodCatalogTableReferences
                                    ._catIdTable(db),
                                referencedColumn: $$FoodCatalogTableReferences
                                    ._catIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (feedingRecordsRefs)
                    await $_getPrefetchedDataByColumns<
                      FoodCatalogRow,
                      $FoodCatalogTable,
                      FeedingRecordRow,
                      $FeedingRecordsTable
                    >(
                      currentTable: table,
                      referencedTable: $$FoodCatalogTableReferences
                          ._feedingRecordsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$FoodCatalogTableReferences(
                            db,
                            table,
                            p0,
                          ).feedingRecordsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'food_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$FoodCatalogTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FoodCatalogTable,
      FoodCatalogRow,
      $$FoodCatalogTableFilterComposer,
      $$FoodCatalogTableOrderingComposer,
      $$FoodCatalogTableAnnotationComposer,
      $$FoodCatalogTableCreateCompanionBuilder,
      $$FoodCatalogTableUpdateCompanionBuilder,
      (FoodCatalogRow, $$FoodCatalogTableReferences),
      FoodCatalogRow,
      PrefetchHooks Function({bool catId, bool feedingRecordsRefs})
    >;
typedef $$FeedingRecordsTableCreateCompanionBuilder =
    FeedingRecordsCompanion Function({
      Value<int> id,
      required int catId,
      Value<int?> foodId,
      required String foodType,
      Value<String?> brandSnapshot,
      Value<String?> foodNameSnapshot,
      Value<double?> offeredG,
      Value<double?> leftoverG,
      Value<double?> consumedG,
      Value<bool> consumedKnown,
      required int recordedAt,
      Value<String?> note,
      required int createdAt,
      required int updatedAt,
    });
typedef $$FeedingRecordsTableUpdateCompanionBuilder =
    FeedingRecordsCompanion Function({
      Value<int> id,
      Value<int> catId,
      Value<int?> foodId,
      Value<String> foodType,
      Value<String?> brandSnapshot,
      Value<String?> foodNameSnapshot,
      Value<double?> offeredG,
      Value<double?> leftoverG,
      Value<double?> consumedG,
      Value<bool> consumedKnown,
      Value<int> recordedAt,
      Value<String?> note,
      Value<int> createdAt,
      Value<int> updatedAt,
    });

final class $$FeedingRecordsTableReferences
    extends
        BaseReferences<_$AppDatabase, $FeedingRecordsTable, FeedingRecordRow> {
  $$FeedingRecordsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $CatsTable _catIdTable(_$AppDatabase db) =>
      db.cats.createAlias('feeding_records__cat_id__cats__id');

  $$CatsTableProcessedTableManager get catId {
    final $_column = $_itemColumn<int>('cat_id')!;

    final manager = $$CatsTableTableManager(
      $_db,
      $_db.cats,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_catIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $FoodCatalogTable _foodIdTable(_$AppDatabase db) =>
      db.foodCatalog.createAlias('feeding_records__food_id__food_catalog__id');

  $$FoodCatalogTableProcessedTableManager? get foodId {
    final $_column = $_itemColumn<int>('food_id');
    if ($_column == null) return null;
    final manager = $$FoodCatalogTableTableManager(
      $_db,
      $_db.foodCatalog,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_foodIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$FeedingRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $FeedingRecordsTable> {
  $$FeedingRecordsTableFilterComposer({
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

  ColumnFilters<String> get foodType => $composableBuilder(
    column: $table.foodType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get brandSnapshot => $composableBuilder(
    column: $table.brandSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get foodNameSnapshot => $composableBuilder(
    column: $table.foodNameSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get offeredG => $composableBuilder(
    column: $table.offeredG,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get leftoverG => $composableBuilder(
    column: $table.leftoverG,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get consumedG => $composableBuilder(
    column: $table.consumedG,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get consumedKnown => $composableBuilder(
    column: $table.consumedKnown,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$CatsTableFilterComposer get catId {
    final $$CatsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.catId,
      referencedTable: $db.cats,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatsTableFilterComposer(
            $db: $db,
            $table: $db.cats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$FoodCatalogTableFilterComposer get foodId {
    final $$FoodCatalogTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.foodId,
      referencedTable: $db.foodCatalog,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FoodCatalogTableFilterComposer(
            $db: $db,
            $table: $db.foodCatalog,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FeedingRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $FeedingRecordsTable> {
  $$FeedingRecordsTableOrderingComposer({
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

  ColumnOrderings<String> get foodType => $composableBuilder(
    column: $table.foodType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get brandSnapshot => $composableBuilder(
    column: $table.brandSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get foodNameSnapshot => $composableBuilder(
    column: $table.foodNameSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get offeredG => $composableBuilder(
    column: $table.offeredG,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get leftoverG => $composableBuilder(
    column: $table.leftoverG,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get consumedG => $composableBuilder(
    column: $table.consumedG,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get consumedKnown => $composableBuilder(
    column: $table.consumedKnown,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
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

  $$CatsTableOrderingComposer get catId {
    final $$CatsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.catId,
      referencedTable: $db.cats,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatsTableOrderingComposer(
            $db: $db,
            $table: $db.cats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$FoodCatalogTableOrderingComposer get foodId {
    final $$FoodCatalogTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.foodId,
      referencedTable: $db.foodCatalog,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FoodCatalogTableOrderingComposer(
            $db: $db,
            $table: $db.foodCatalog,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FeedingRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $FeedingRecordsTable> {
  $$FeedingRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get foodType =>
      $composableBuilder(column: $table.foodType, builder: (column) => column);

  GeneratedColumn<String> get brandSnapshot => $composableBuilder(
    column: $table.brandSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<String> get foodNameSnapshot => $composableBuilder(
    column: $table.foodNameSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<double> get offeredG =>
      $composableBuilder(column: $table.offeredG, builder: (column) => column);

  GeneratedColumn<double> get leftoverG =>
      $composableBuilder(column: $table.leftoverG, builder: (column) => column);

  GeneratedColumn<double> get consumedG =>
      $composableBuilder(column: $table.consumedG, builder: (column) => column);

  GeneratedColumn<bool> get consumedKnown => $composableBuilder(
    column: $table.consumedKnown,
    builder: (column) => column,
  );

  GeneratedColumn<int> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$CatsTableAnnotationComposer get catId {
    final $$CatsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.catId,
      referencedTable: $db.cats,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatsTableAnnotationComposer(
            $db: $db,
            $table: $db.cats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$FoodCatalogTableAnnotationComposer get foodId {
    final $$FoodCatalogTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.foodId,
      referencedTable: $db.foodCatalog,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FoodCatalogTableAnnotationComposer(
            $db: $db,
            $table: $db.foodCatalog,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FeedingRecordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FeedingRecordsTable,
          FeedingRecordRow,
          $$FeedingRecordsTableFilterComposer,
          $$FeedingRecordsTableOrderingComposer,
          $$FeedingRecordsTableAnnotationComposer,
          $$FeedingRecordsTableCreateCompanionBuilder,
          $$FeedingRecordsTableUpdateCompanionBuilder,
          (FeedingRecordRow, $$FeedingRecordsTableReferences),
          FeedingRecordRow,
          PrefetchHooks Function({bool catId, bool foodId})
        > {
  $$FeedingRecordsTableTableManager(
    _$AppDatabase db,
    $FeedingRecordsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FeedingRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FeedingRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FeedingRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> catId = const Value.absent(),
                Value<int?> foodId = const Value.absent(),
                Value<String> foodType = const Value.absent(),
                Value<String?> brandSnapshot = const Value.absent(),
                Value<String?> foodNameSnapshot = const Value.absent(),
                Value<double?> offeredG = const Value.absent(),
                Value<double?> leftoverG = const Value.absent(),
                Value<double?> consumedG = const Value.absent(),
                Value<bool> consumedKnown = const Value.absent(),
                Value<int> recordedAt = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
              }) => FeedingRecordsCompanion(
                id: id,
                catId: catId,
                foodId: foodId,
                foodType: foodType,
                brandSnapshot: brandSnapshot,
                foodNameSnapshot: foodNameSnapshot,
                offeredG: offeredG,
                leftoverG: leftoverG,
                consumedG: consumedG,
                consumedKnown: consumedKnown,
                recordedAt: recordedAt,
                note: note,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int catId,
                Value<int?> foodId = const Value.absent(),
                required String foodType,
                Value<String?> brandSnapshot = const Value.absent(),
                Value<String?> foodNameSnapshot = const Value.absent(),
                Value<double?> offeredG = const Value.absent(),
                Value<double?> leftoverG = const Value.absent(),
                Value<double?> consumedG = const Value.absent(),
                Value<bool> consumedKnown = const Value.absent(),
                required int recordedAt,
                Value<String?> note = const Value.absent(),
                required int createdAt,
                required int updatedAt,
              }) => FeedingRecordsCompanion.insert(
                id: id,
                catId: catId,
                foodId: foodId,
                foodType: foodType,
                brandSnapshot: brandSnapshot,
                foodNameSnapshot: foodNameSnapshot,
                offeredG: offeredG,
                leftoverG: leftoverG,
                consumedG: consumedG,
                consumedKnown: consumedKnown,
                recordedAt: recordedAt,
                note: note,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FeedingRecordsTable, FeedingRecordRow>(table),
                  $$FeedingRecordsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({catId = false, foodId = false}) {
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
                    if (catId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.catId,
                                referencedTable: $$FeedingRecordsTableReferences
                                    ._catIdTable(db),
                                referencedColumn:
                                    $$FeedingRecordsTableReferences
                                        ._catIdTable(db)
                                        .id,
                              )
                              as T;
                    }
                    if (foodId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.foodId,
                                referencedTable: $$FeedingRecordsTableReferences
                                    ._foodIdTable(db),
                                referencedColumn:
                                    $$FeedingRecordsTableReferences
                                        ._foodIdTable(db)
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

typedef $$FeedingRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FeedingRecordsTable,
      FeedingRecordRow,
      $$FeedingRecordsTableFilterComposer,
      $$FeedingRecordsTableOrderingComposer,
      $$FeedingRecordsTableAnnotationComposer,
      $$FeedingRecordsTableCreateCompanionBuilder,
      $$FeedingRecordsTableUpdateCompanionBuilder,
      (FeedingRecordRow, $$FeedingRecordsTableReferences),
      FeedingRecordRow,
      PrefetchHooks Function({bool catId, bool foodId})
    >;
typedef $$WaterRecordsTableCreateCompanionBuilder =
    WaterRecordsCompanion Function({
      Value<int> id,
      required int catId,
      Value<double?> amountMl,
      Value<String> source,
      Value<bool> measured,
      required int recordedAt,
      Value<String?> note,
      required int createdAt,
    });
typedef $$WaterRecordsTableUpdateCompanionBuilder =
    WaterRecordsCompanion Function({
      Value<int> id,
      Value<int> catId,
      Value<double?> amountMl,
      Value<String> source,
      Value<bool> measured,
      Value<int> recordedAt,
      Value<String?> note,
      Value<int> createdAt,
    });

final class $$WaterRecordsTableReferences
    extends BaseReferences<_$AppDatabase, $WaterRecordsTable, WaterRecordRow> {
  $$WaterRecordsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $CatsTable _catIdTable(_$AppDatabase db) =>
      db.cats.createAlias('water_records__cat_id__cats__id');

  $$CatsTableProcessedTableManager get catId {
    final $_column = $_itemColumn<int>('cat_id')!;

    final manager = $$CatsTableTableManager(
      $_db,
      $_db.cats,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_catIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$WaterRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $WaterRecordsTable> {
  $$WaterRecordsTableFilterComposer({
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

  ColumnFilters<double> get amountMl => $composableBuilder(
    column: $table.amountMl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get measured => $composableBuilder(
    column: $table.measured,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$CatsTableFilterComposer get catId {
    final $$CatsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.catId,
      referencedTable: $db.cats,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatsTableFilterComposer(
            $db: $db,
            $table: $db.cats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$WaterRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $WaterRecordsTable> {
  $$WaterRecordsTableOrderingComposer({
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

  ColumnOrderings<double> get amountMl => $composableBuilder(
    column: $table.amountMl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get measured => $composableBuilder(
    column: $table.measured,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$CatsTableOrderingComposer get catId {
    final $$CatsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.catId,
      referencedTable: $db.cats,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatsTableOrderingComposer(
            $db: $db,
            $table: $db.cats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$WaterRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $WaterRecordsTable> {
  $$WaterRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get amountMl =>
      $composableBuilder(column: $table.amountMl, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<bool> get measured =>
      $composableBuilder(column: $table.measured, builder: (column) => column);

  GeneratedColumn<int> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$CatsTableAnnotationComposer get catId {
    final $$CatsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.catId,
      referencedTable: $db.cats,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatsTableAnnotationComposer(
            $db: $db,
            $table: $db.cats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$WaterRecordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WaterRecordsTable,
          WaterRecordRow,
          $$WaterRecordsTableFilterComposer,
          $$WaterRecordsTableOrderingComposer,
          $$WaterRecordsTableAnnotationComposer,
          $$WaterRecordsTableCreateCompanionBuilder,
          $$WaterRecordsTableUpdateCompanionBuilder,
          (WaterRecordRow, $$WaterRecordsTableReferences),
          WaterRecordRow,
          PrefetchHooks Function({bool catId})
        > {
  $$WaterRecordsTableTableManager(_$AppDatabase db, $WaterRecordsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WaterRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WaterRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WaterRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> catId = const Value.absent(),
                Value<double?> amountMl = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<bool> measured = const Value.absent(),
                Value<int> recordedAt = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
              }) => WaterRecordsCompanion(
                id: id,
                catId: catId,
                amountMl: amountMl,
                source: source,
                measured: measured,
                recordedAt: recordedAt,
                note: note,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int catId,
                Value<double?> amountMl = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<bool> measured = const Value.absent(),
                required int recordedAt,
                Value<String?> note = const Value.absent(),
                required int createdAt,
              }) => WaterRecordsCompanion.insert(
                id: id,
                catId: catId,
                amountMl: amountMl,
                source: source,
                measured: measured,
                recordedAt: recordedAt,
                note: note,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$WaterRecordsTable, WaterRecordRow>(table),
                  $$WaterRecordsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({catId = false}) {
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
                    if (catId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.catId,
                                referencedTable: $$WaterRecordsTableReferences
                                    ._catIdTable(db),
                                referencedColumn: $$WaterRecordsTableReferences
                                    ._catIdTable(db)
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

typedef $$WaterRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WaterRecordsTable,
      WaterRecordRow,
      $$WaterRecordsTableFilterComposer,
      $$WaterRecordsTableOrderingComposer,
      $$WaterRecordsTableAnnotationComposer,
      $$WaterRecordsTableCreateCompanionBuilder,
      $$WaterRecordsTableUpdateCompanionBuilder,
      (WaterRecordRow, $$WaterRecordsTableReferences),
      WaterRecordRow,
      PrefetchHooks Function({bool catId})
    >;
typedef $$LitterRecordsTableCreateCompanionBuilder =
    LitterRecordsCompanion Function({
      Value<int> id,
      required int catId,
      required String litterType,
      Value<String?> amountLevel,
      Value<String?> color,
      Value<String?> consistency,
      Value<String?> abnormalFlagsJson,
      required int recordedAt,
      Value<String?> note,
      required int createdAt,
    });
typedef $$LitterRecordsTableUpdateCompanionBuilder =
    LitterRecordsCompanion Function({
      Value<int> id,
      Value<int> catId,
      Value<String> litterType,
      Value<String?> amountLevel,
      Value<String?> color,
      Value<String?> consistency,
      Value<String?> abnormalFlagsJson,
      Value<int> recordedAt,
      Value<String?> note,
      Value<int> createdAt,
    });

final class $$LitterRecordsTableReferences
    extends
        BaseReferences<_$AppDatabase, $LitterRecordsTable, LitterRecordRow> {
  $$LitterRecordsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $CatsTable _catIdTable(_$AppDatabase db) =>
      db.cats.createAlias('litter_records__cat_id__cats__id');

  $$CatsTableProcessedTableManager get catId {
    final $_column = $_itemColumn<int>('cat_id')!;

    final manager = $$CatsTableTableManager(
      $_db,
      $_db.cats,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_catIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$LitterRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $LitterRecordsTable> {
  $$LitterRecordsTableFilterComposer({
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

  ColumnFilters<String> get litterType => $composableBuilder(
    column: $table.litterType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get amountLevel => $composableBuilder(
    column: $table.amountLevel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get consistency => $composableBuilder(
    column: $table.consistency,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get abnormalFlagsJson => $composableBuilder(
    column: $table.abnormalFlagsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$CatsTableFilterComposer get catId {
    final $$CatsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.catId,
      referencedTable: $db.cats,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatsTableFilterComposer(
            $db: $db,
            $table: $db.cats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LitterRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $LitterRecordsTable> {
  $$LitterRecordsTableOrderingComposer({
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

  ColumnOrderings<String> get litterType => $composableBuilder(
    column: $table.litterType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get amountLevel => $composableBuilder(
    column: $table.amountLevel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get consistency => $composableBuilder(
    column: $table.consistency,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get abnormalFlagsJson => $composableBuilder(
    column: $table.abnormalFlagsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$CatsTableOrderingComposer get catId {
    final $$CatsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.catId,
      referencedTable: $db.cats,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatsTableOrderingComposer(
            $db: $db,
            $table: $db.cats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LitterRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LitterRecordsTable> {
  $$LitterRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get litterType => $composableBuilder(
    column: $table.litterType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get amountLevel => $composableBuilder(
    column: $table.amountLevel,
    builder: (column) => column,
  );

  GeneratedColumn<String> get color =>
      $composableBuilder(column: $table.color, builder: (column) => column);

  GeneratedColumn<String> get consistency => $composableBuilder(
    column: $table.consistency,
    builder: (column) => column,
  );

  GeneratedColumn<String> get abnormalFlagsJson => $composableBuilder(
    column: $table.abnormalFlagsJson,
    builder: (column) => column,
  );

  GeneratedColumn<int> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$CatsTableAnnotationComposer get catId {
    final $$CatsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.catId,
      referencedTable: $db.cats,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatsTableAnnotationComposer(
            $db: $db,
            $table: $db.cats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LitterRecordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LitterRecordsTable,
          LitterRecordRow,
          $$LitterRecordsTableFilterComposer,
          $$LitterRecordsTableOrderingComposer,
          $$LitterRecordsTableAnnotationComposer,
          $$LitterRecordsTableCreateCompanionBuilder,
          $$LitterRecordsTableUpdateCompanionBuilder,
          (LitterRecordRow, $$LitterRecordsTableReferences),
          LitterRecordRow,
          PrefetchHooks Function({bool catId})
        > {
  $$LitterRecordsTableTableManager(_$AppDatabase db, $LitterRecordsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LitterRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LitterRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LitterRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> catId = const Value.absent(),
                Value<String> litterType = const Value.absent(),
                Value<String?> amountLevel = const Value.absent(),
                Value<String?> color = const Value.absent(),
                Value<String?> consistency = const Value.absent(),
                Value<String?> abnormalFlagsJson = const Value.absent(),
                Value<int> recordedAt = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
              }) => LitterRecordsCompanion(
                id: id,
                catId: catId,
                litterType: litterType,
                amountLevel: amountLevel,
                color: color,
                consistency: consistency,
                abnormalFlagsJson: abnormalFlagsJson,
                recordedAt: recordedAt,
                note: note,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int catId,
                required String litterType,
                Value<String?> amountLevel = const Value.absent(),
                Value<String?> color = const Value.absent(),
                Value<String?> consistency = const Value.absent(),
                Value<String?> abnormalFlagsJson = const Value.absent(),
                required int recordedAt,
                Value<String?> note = const Value.absent(),
                required int createdAt,
              }) => LitterRecordsCompanion.insert(
                id: id,
                catId: catId,
                litterType: litterType,
                amountLevel: amountLevel,
                color: color,
                consistency: consistency,
                abnormalFlagsJson: abnormalFlagsJson,
                recordedAt: recordedAt,
                note: note,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LitterRecordsTable, LitterRecordRow>(table),
                  $$LitterRecordsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({catId = false}) {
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
                    if (catId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.catId,
                                referencedTable: $$LitterRecordsTableReferences
                                    ._catIdTable(db),
                                referencedColumn: $$LitterRecordsTableReferences
                                    ._catIdTable(db)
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

typedef $$LitterRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LitterRecordsTable,
      LitterRecordRow,
      $$LitterRecordsTableFilterComposer,
      $$LitterRecordsTableOrderingComposer,
      $$LitterRecordsTableAnnotationComposer,
      $$LitterRecordsTableCreateCompanionBuilder,
      $$LitterRecordsTableUpdateCompanionBuilder,
      (LitterRecordRow, $$LitterRecordsTableReferences),
      LitterRecordRow,
      PrefetchHooks Function({bool catId})
    >;
typedef $$WeightRecordsTableCreateCompanionBuilder =
    WeightRecordsCompanion Function({
      Value<int> id,
      required int catId,
      required double weightKg,
      required int recordedAt,
      Value<String?> note,
      required int createdAt,
    });
typedef $$WeightRecordsTableUpdateCompanionBuilder =
    WeightRecordsCompanion Function({
      Value<int> id,
      Value<int> catId,
      Value<double> weightKg,
      Value<int> recordedAt,
      Value<String?> note,
      Value<int> createdAt,
    });

final class $$WeightRecordsTableReferences
    extends
        BaseReferences<_$AppDatabase, $WeightRecordsTable, WeightRecordRow> {
  $$WeightRecordsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $CatsTable _catIdTable(_$AppDatabase db) =>
      db.cats.createAlias('weight_records__cat_id__cats__id');

  $$CatsTableProcessedTableManager get catId {
    final $_column = $_itemColumn<int>('cat_id')!;

    final manager = $$CatsTableTableManager(
      $_db,
      $_db.cats,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_catIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$WeightRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $WeightRecordsTable> {
  $$WeightRecordsTableFilterComposer({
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

  ColumnFilters<double> get weightKg => $composableBuilder(
    column: $table.weightKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$CatsTableFilterComposer get catId {
    final $$CatsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.catId,
      referencedTable: $db.cats,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatsTableFilterComposer(
            $db: $db,
            $table: $db.cats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$WeightRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $WeightRecordsTable> {
  $$WeightRecordsTableOrderingComposer({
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

  ColumnOrderings<double> get weightKg => $composableBuilder(
    column: $table.weightKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$CatsTableOrderingComposer get catId {
    final $$CatsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.catId,
      referencedTable: $db.cats,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatsTableOrderingComposer(
            $db: $db,
            $table: $db.cats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$WeightRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $WeightRecordsTable> {
  $$WeightRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get weightKg =>
      $composableBuilder(column: $table.weightKg, builder: (column) => column);

  GeneratedColumn<int> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$CatsTableAnnotationComposer get catId {
    final $$CatsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.catId,
      referencedTable: $db.cats,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatsTableAnnotationComposer(
            $db: $db,
            $table: $db.cats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$WeightRecordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WeightRecordsTable,
          WeightRecordRow,
          $$WeightRecordsTableFilterComposer,
          $$WeightRecordsTableOrderingComposer,
          $$WeightRecordsTableAnnotationComposer,
          $$WeightRecordsTableCreateCompanionBuilder,
          $$WeightRecordsTableUpdateCompanionBuilder,
          (WeightRecordRow, $$WeightRecordsTableReferences),
          WeightRecordRow,
          PrefetchHooks Function({bool catId})
        > {
  $$WeightRecordsTableTableManager(_$AppDatabase db, $WeightRecordsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WeightRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WeightRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WeightRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> catId = const Value.absent(),
                Value<double> weightKg = const Value.absent(),
                Value<int> recordedAt = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
              }) => WeightRecordsCompanion(
                id: id,
                catId: catId,
                weightKg: weightKg,
                recordedAt: recordedAt,
                note: note,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int catId,
                required double weightKg,
                required int recordedAt,
                Value<String?> note = const Value.absent(),
                required int createdAt,
              }) => WeightRecordsCompanion.insert(
                id: id,
                catId: catId,
                weightKg: weightKg,
                recordedAt: recordedAt,
                note: note,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$WeightRecordsTable, WeightRecordRow>(table),
                  $$WeightRecordsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({catId = false}) {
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
                    if (catId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.catId,
                                referencedTable: $$WeightRecordsTableReferences
                                    ._catIdTable(db),
                                referencedColumn: $$WeightRecordsTableReferences
                                    ._catIdTable(db)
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

typedef $$WeightRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WeightRecordsTable,
      WeightRecordRow,
      $$WeightRecordsTableFilterComposer,
      $$WeightRecordsTableOrderingComposer,
      $$WeightRecordsTableAnnotationComposer,
      $$WeightRecordsTableCreateCompanionBuilder,
      $$WeightRecordsTableUpdateCompanionBuilder,
      (WeightRecordRow, $$WeightRecordsTableReferences),
      WeightRecordRow,
      PrefetchHooks Function({bool catId})
    >;
typedef $$MedicationsTableCreateCompanionBuilder =
    MedicationsCompanion Function({
      Value<int> id,
      required int catId,
      required String name,
      Value<String?> strength,
      Value<String?> defaultDose,
      Value<String?> route,
      Value<String?> instructions,
      Value<String?> prescribingVet,
      required int createdAt,
    });
typedef $$MedicationsTableUpdateCompanionBuilder =
    MedicationsCompanion Function({
      Value<int> id,
      Value<int> catId,
      Value<String> name,
      Value<String?> strength,
      Value<String?> defaultDose,
      Value<String?> route,
      Value<String?> instructions,
      Value<String?> prescribingVet,
      Value<int> createdAt,
    });

final class $$MedicationsTableReferences
    extends BaseReferences<_$AppDatabase, $MedicationsTable, MedicationRow> {
  $$MedicationsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $CatsTable _catIdTable(_$AppDatabase db) =>
      db.cats.createAlias('medications__cat_id__cats__id');

  $$CatsTableProcessedTableManager get catId {
    final $_column = $_itemColumn<int>('cat_id')!;

    final manager = $$CatsTableTableManager(
      $_db,
      $_db.cats,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_catIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$MedicationRecordsTable, List<MedicationRecordRow>>
  _medicationRecordsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.medicationRecords,
        aliasName: 'medications__id__medication_records__medication_id',
      );

  $$MedicationRecordsTableProcessedTableManager get medicationRecordsRefs {
    final manager = $$MedicationRecordsTableTableManager(
      $_db,
      $_db.medicationRecords,
    ).filter((f) => f.medicationId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _medicationRecordsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$MedicationsTableFilterComposer
    extends Composer<_$AppDatabase, $MedicationsTable> {
  $$MedicationsTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get strength => $composableBuilder(
    column: $table.strength,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get defaultDose => $composableBuilder(
    column: $table.defaultDose,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get route => $composableBuilder(
    column: $table.route,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get instructions => $composableBuilder(
    column: $table.instructions,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get prescribingVet => $composableBuilder(
    column: $table.prescribingVet,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$CatsTableFilterComposer get catId {
    final $$CatsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.catId,
      referencedTable: $db.cats,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatsTableFilterComposer(
            $db: $db,
            $table: $db.cats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> medicationRecordsRefs(
    Expression<bool> Function($$MedicationRecordsTableFilterComposer f) f,
  ) {
    final $$MedicationRecordsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.medicationRecords,
      getReferencedColumn: (t) => t.medicationId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MedicationRecordsTableFilterComposer(
            $db: $db,
            $table: $db.medicationRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MedicationsTableOrderingComposer
    extends Composer<_$AppDatabase, $MedicationsTable> {
  $$MedicationsTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get strength => $composableBuilder(
    column: $table.strength,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get defaultDose => $composableBuilder(
    column: $table.defaultDose,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get route => $composableBuilder(
    column: $table.route,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get instructions => $composableBuilder(
    column: $table.instructions,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get prescribingVet => $composableBuilder(
    column: $table.prescribingVet,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$CatsTableOrderingComposer get catId {
    final $$CatsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.catId,
      referencedTable: $db.cats,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatsTableOrderingComposer(
            $db: $db,
            $table: $db.cats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MedicationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $MedicationsTable> {
  $$MedicationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get strength =>
      $composableBuilder(column: $table.strength, builder: (column) => column);

  GeneratedColumn<String> get defaultDose => $composableBuilder(
    column: $table.defaultDose,
    builder: (column) => column,
  );

  GeneratedColumn<String> get route =>
      $composableBuilder(column: $table.route, builder: (column) => column);

  GeneratedColumn<String> get instructions => $composableBuilder(
    column: $table.instructions,
    builder: (column) => column,
  );

  GeneratedColumn<String> get prescribingVet => $composableBuilder(
    column: $table.prescribingVet,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$CatsTableAnnotationComposer get catId {
    final $$CatsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.catId,
      referencedTable: $db.cats,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatsTableAnnotationComposer(
            $db: $db,
            $table: $db.cats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> medicationRecordsRefs<T extends Object>(
    Expression<T> Function($$MedicationRecordsTableAnnotationComposer a) f,
  ) {
    final $$MedicationRecordsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.medicationRecords,
          getReferencedColumn: (t) => t.medicationId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MedicationRecordsTableAnnotationComposer(
                $db: $db,
                $table: $db.medicationRecords,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$MedicationsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MedicationsTable,
          MedicationRow,
          $$MedicationsTableFilterComposer,
          $$MedicationsTableOrderingComposer,
          $$MedicationsTableAnnotationComposer,
          $$MedicationsTableCreateCompanionBuilder,
          $$MedicationsTableUpdateCompanionBuilder,
          (MedicationRow, $$MedicationsTableReferences),
          MedicationRow,
          PrefetchHooks Function({bool catId, bool medicationRecordsRefs})
        > {
  $$MedicationsTableTableManager(_$AppDatabase db, $MedicationsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MedicationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MedicationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MedicationsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> catId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> strength = const Value.absent(),
                Value<String?> defaultDose = const Value.absent(),
                Value<String?> route = const Value.absent(),
                Value<String?> instructions = const Value.absent(),
                Value<String?> prescribingVet = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
              }) => MedicationsCompanion(
                id: id,
                catId: catId,
                name: name,
                strength: strength,
                defaultDose: defaultDose,
                route: route,
                instructions: instructions,
                prescribingVet: prescribingVet,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int catId,
                required String name,
                Value<String?> strength = const Value.absent(),
                Value<String?> defaultDose = const Value.absent(),
                Value<String?> route = const Value.absent(),
                Value<String?> instructions = const Value.absent(),
                Value<String?> prescribingVet = const Value.absent(),
                required int createdAt,
              }) => MedicationsCompanion.insert(
                id: id,
                catId: catId,
                name: name,
                strength: strength,
                defaultDose: defaultDose,
                route: route,
                instructions: instructions,
                prescribingVet: prescribingVet,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MedicationsTable, MedicationRow>(table),
                  $$MedicationsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({catId = false, medicationRecordsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (medicationRecordsRefs) db.medicationRecords,
                  ],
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
                        if (catId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.catId,
                                    referencedTable:
                                        $$MedicationsTableReferences
                                            ._catIdTable(db),
                                    referencedColumn:
                                        $$MedicationsTableReferences
                                            ._catIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (medicationRecordsRefs)
                        await $_getPrefetchedDataByColumns<
                          MedicationRow,
                          $MedicationsTable,
                          MedicationRecordRow,
                          $MedicationRecordsTable
                        >(
                          currentTable: table,
                          referencedTable: $$MedicationsTableReferences
                              ._medicationRecordsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$MedicationsTableReferences(
                                db,
                                table,
                                p0,
                              ).medicationRecordsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'medication_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$MedicationsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MedicationsTable,
      MedicationRow,
      $$MedicationsTableFilterComposer,
      $$MedicationsTableOrderingComposer,
      $$MedicationsTableAnnotationComposer,
      $$MedicationsTableCreateCompanionBuilder,
      $$MedicationsTableUpdateCompanionBuilder,
      (MedicationRow, $$MedicationsTableReferences),
      MedicationRow,
      PrefetchHooks Function({bool catId, bool medicationRecordsRefs})
    >;
typedef $$MedicationRecordsTableCreateCompanionBuilder =
    MedicationRecordsCompanion Function({
      Value<int> id,
      required int catId,
      Value<int?> medicationId,
      required String medicationNameSnapshot,
      Value<double?> doseValue,
      Value<String?> doseUnit,
      Value<String?> route,
      Value<String> status,
      required int recordedAt,
      Value<String?> note,
      required int createdAt,
    });
typedef $$MedicationRecordsTableUpdateCompanionBuilder =
    MedicationRecordsCompanion Function({
      Value<int> id,
      Value<int> catId,
      Value<int?> medicationId,
      Value<String> medicationNameSnapshot,
      Value<double?> doseValue,
      Value<String?> doseUnit,
      Value<String?> route,
      Value<String> status,
      Value<int> recordedAt,
      Value<String?> note,
      Value<int> createdAt,
    });

final class $$MedicationRecordsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $MedicationRecordsTable,
          MedicationRecordRow
        > {
  $$MedicationRecordsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $CatsTable _catIdTable(_$AppDatabase db) =>
      db.cats.createAlias('medication_records__cat_id__cats__id');

  $$CatsTableProcessedTableManager get catId {
    final $_column = $_itemColumn<int>('cat_id')!;

    final manager = $$CatsTableTableManager(
      $_db,
      $_db.cats,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_catIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $MedicationsTable _medicationIdTable(_$AppDatabase db) => db
      .medications
      .createAlias('medication_records__medication_id__medications__id');

  $$MedicationsTableProcessedTableManager? get medicationId {
    final $_column = $_itemColumn<int>('medication_id');
    if ($_column == null) return null;
    final manager = $$MedicationsTableTableManager(
      $_db,
      $_db.medications,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_medicationIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$MedicationRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $MedicationRecordsTable> {
  $$MedicationRecordsTableFilterComposer({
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

  ColumnFilters<String> get medicationNameSnapshot => $composableBuilder(
    column: $table.medicationNameSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get doseValue => $composableBuilder(
    column: $table.doseValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get doseUnit => $composableBuilder(
    column: $table.doseUnit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get route => $composableBuilder(
    column: $table.route,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$CatsTableFilterComposer get catId {
    final $$CatsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.catId,
      referencedTable: $db.cats,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatsTableFilterComposer(
            $db: $db,
            $table: $db.cats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MedicationsTableFilterComposer get medicationId {
    final $$MedicationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.medicationId,
      referencedTable: $db.medications,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MedicationsTableFilterComposer(
            $db: $db,
            $table: $db.medications,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MedicationRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $MedicationRecordsTable> {
  $$MedicationRecordsTableOrderingComposer({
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

  ColumnOrderings<String> get medicationNameSnapshot => $composableBuilder(
    column: $table.medicationNameSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get doseValue => $composableBuilder(
    column: $table.doseValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get doseUnit => $composableBuilder(
    column: $table.doseUnit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get route => $composableBuilder(
    column: $table.route,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$CatsTableOrderingComposer get catId {
    final $$CatsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.catId,
      referencedTable: $db.cats,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatsTableOrderingComposer(
            $db: $db,
            $table: $db.cats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MedicationsTableOrderingComposer get medicationId {
    final $$MedicationsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.medicationId,
      referencedTable: $db.medications,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MedicationsTableOrderingComposer(
            $db: $db,
            $table: $db.medications,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MedicationRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $MedicationRecordsTable> {
  $$MedicationRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get medicationNameSnapshot => $composableBuilder(
    column: $table.medicationNameSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<double> get doseValue =>
      $composableBuilder(column: $table.doseValue, builder: (column) => column);

  GeneratedColumn<String> get doseUnit =>
      $composableBuilder(column: $table.doseUnit, builder: (column) => column);

  GeneratedColumn<String> get route =>
      $composableBuilder(column: $table.route, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$CatsTableAnnotationComposer get catId {
    final $$CatsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.catId,
      referencedTable: $db.cats,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatsTableAnnotationComposer(
            $db: $db,
            $table: $db.cats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MedicationsTableAnnotationComposer get medicationId {
    final $$MedicationsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.medicationId,
      referencedTable: $db.medications,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MedicationsTableAnnotationComposer(
            $db: $db,
            $table: $db.medications,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MedicationRecordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MedicationRecordsTable,
          MedicationRecordRow,
          $$MedicationRecordsTableFilterComposer,
          $$MedicationRecordsTableOrderingComposer,
          $$MedicationRecordsTableAnnotationComposer,
          $$MedicationRecordsTableCreateCompanionBuilder,
          $$MedicationRecordsTableUpdateCompanionBuilder,
          (MedicationRecordRow, $$MedicationRecordsTableReferences),
          MedicationRecordRow,
          PrefetchHooks Function({bool catId, bool medicationId})
        > {
  $$MedicationRecordsTableTableManager(
    _$AppDatabase db,
    $MedicationRecordsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MedicationRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MedicationRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MedicationRecordsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> catId = const Value.absent(),
                Value<int?> medicationId = const Value.absent(),
                Value<String> medicationNameSnapshot = const Value.absent(),
                Value<double?> doseValue = const Value.absent(),
                Value<String?> doseUnit = const Value.absent(),
                Value<String?> route = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> recordedAt = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
              }) => MedicationRecordsCompanion(
                id: id,
                catId: catId,
                medicationId: medicationId,
                medicationNameSnapshot: medicationNameSnapshot,
                doseValue: doseValue,
                doseUnit: doseUnit,
                route: route,
                status: status,
                recordedAt: recordedAt,
                note: note,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int catId,
                Value<int?> medicationId = const Value.absent(),
                required String medicationNameSnapshot,
                Value<double?> doseValue = const Value.absent(),
                Value<String?> doseUnit = const Value.absent(),
                Value<String?> route = const Value.absent(),
                Value<String> status = const Value.absent(),
                required int recordedAt,
                Value<String?> note = const Value.absent(),
                required int createdAt,
              }) => MedicationRecordsCompanion.insert(
                id: id,
                catId: catId,
                medicationId: medicationId,
                medicationNameSnapshot: medicationNameSnapshot,
                doseValue: doseValue,
                doseUnit: doseUnit,
                route: route,
                status: status,
                recordedAt: recordedAt,
                note: note,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MedicationRecordsTable, MedicationRecordRow>(
                    table,
                  ),
                  $$MedicationRecordsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({catId = false, medicationId = false}) {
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
                    if (catId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.catId,
                                referencedTable:
                                    $$MedicationRecordsTableReferences
                                        ._catIdTable(db),
                                referencedColumn:
                                    $$MedicationRecordsTableReferences
                                        ._catIdTable(db)
                                        .id,
                              )
                              as T;
                    }
                    if (medicationId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.medicationId,
                                referencedTable:
                                    $$MedicationRecordsTableReferences
                                        ._medicationIdTable(db),
                                referencedColumn:
                                    $$MedicationRecordsTableReferences
                                        ._medicationIdTable(db)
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

typedef $$MedicationRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MedicationRecordsTable,
      MedicationRecordRow,
      $$MedicationRecordsTableFilterComposer,
      $$MedicationRecordsTableOrderingComposer,
      $$MedicationRecordsTableAnnotationComposer,
      $$MedicationRecordsTableCreateCompanionBuilder,
      $$MedicationRecordsTableUpdateCompanionBuilder,
      (MedicationRecordRow, $$MedicationRecordsTableReferences),
      MedicationRecordRow,
      PrefetchHooks Function({bool catId, bool medicationId})
    >;
typedef $$MoodRecordsTableCreateCompanionBuilder =
    MoodRecordsCompanion Function({
      Value<int> id,
      required int catId,
      Value<int?> moodLevel,
      Value<String?> appetiteLevel,
      Value<String?> activityLevel,
      Value<String?> symptomsJson,
      required int recordedAt,
      Value<String?> note,
      required int createdAt,
    });
typedef $$MoodRecordsTableUpdateCompanionBuilder =
    MoodRecordsCompanion Function({
      Value<int> id,
      Value<int> catId,
      Value<int?> moodLevel,
      Value<String?> appetiteLevel,
      Value<String?> activityLevel,
      Value<String?> symptomsJson,
      Value<int> recordedAt,
      Value<String?> note,
      Value<int> createdAt,
    });

final class $$MoodRecordsTableReferences
    extends BaseReferences<_$AppDatabase, $MoodRecordsTable, MoodRecordRow> {
  $$MoodRecordsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $CatsTable _catIdTable(_$AppDatabase db) =>
      db.cats.createAlias('mood_records__cat_id__cats__id');

  $$CatsTableProcessedTableManager get catId {
    final $_column = $_itemColumn<int>('cat_id')!;

    final manager = $$CatsTableTableManager(
      $_db,
      $_db.cats,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_catIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$MoodRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $MoodRecordsTable> {
  $$MoodRecordsTableFilterComposer({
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

  ColumnFilters<int> get moodLevel => $composableBuilder(
    column: $table.moodLevel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get appetiteLevel => $composableBuilder(
    column: $table.appetiteLevel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get activityLevel => $composableBuilder(
    column: $table.activityLevel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get symptomsJson => $composableBuilder(
    column: $table.symptomsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$CatsTableFilterComposer get catId {
    final $$CatsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.catId,
      referencedTable: $db.cats,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatsTableFilterComposer(
            $db: $db,
            $table: $db.cats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MoodRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $MoodRecordsTable> {
  $$MoodRecordsTableOrderingComposer({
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

  ColumnOrderings<int> get moodLevel => $composableBuilder(
    column: $table.moodLevel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get appetiteLevel => $composableBuilder(
    column: $table.appetiteLevel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get activityLevel => $composableBuilder(
    column: $table.activityLevel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get symptomsJson => $composableBuilder(
    column: $table.symptomsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$CatsTableOrderingComposer get catId {
    final $$CatsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.catId,
      referencedTable: $db.cats,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatsTableOrderingComposer(
            $db: $db,
            $table: $db.cats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MoodRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $MoodRecordsTable> {
  $$MoodRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get moodLevel =>
      $composableBuilder(column: $table.moodLevel, builder: (column) => column);

  GeneratedColumn<String> get appetiteLevel => $composableBuilder(
    column: $table.appetiteLevel,
    builder: (column) => column,
  );

  GeneratedColumn<String> get activityLevel => $composableBuilder(
    column: $table.activityLevel,
    builder: (column) => column,
  );

  GeneratedColumn<String> get symptomsJson => $composableBuilder(
    column: $table.symptomsJson,
    builder: (column) => column,
  );

  GeneratedColumn<int> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$CatsTableAnnotationComposer get catId {
    final $$CatsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.catId,
      referencedTable: $db.cats,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatsTableAnnotationComposer(
            $db: $db,
            $table: $db.cats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MoodRecordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MoodRecordsTable,
          MoodRecordRow,
          $$MoodRecordsTableFilterComposer,
          $$MoodRecordsTableOrderingComposer,
          $$MoodRecordsTableAnnotationComposer,
          $$MoodRecordsTableCreateCompanionBuilder,
          $$MoodRecordsTableUpdateCompanionBuilder,
          (MoodRecordRow, $$MoodRecordsTableReferences),
          MoodRecordRow,
          PrefetchHooks Function({bool catId})
        > {
  $$MoodRecordsTableTableManager(_$AppDatabase db, $MoodRecordsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MoodRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MoodRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MoodRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> catId = const Value.absent(),
                Value<int?> moodLevel = const Value.absent(),
                Value<String?> appetiteLevel = const Value.absent(),
                Value<String?> activityLevel = const Value.absent(),
                Value<String?> symptomsJson = const Value.absent(),
                Value<int> recordedAt = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
              }) => MoodRecordsCompanion(
                id: id,
                catId: catId,
                moodLevel: moodLevel,
                appetiteLevel: appetiteLevel,
                activityLevel: activityLevel,
                symptomsJson: symptomsJson,
                recordedAt: recordedAt,
                note: note,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int catId,
                Value<int?> moodLevel = const Value.absent(),
                Value<String?> appetiteLevel = const Value.absent(),
                Value<String?> activityLevel = const Value.absent(),
                Value<String?> symptomsJson = const Value.absent(),
                required int recordedAt,
                Value<String?> note = const Value.absent(),
                required int createdAt,
              }) => MoodRecordsCompanion.insert(
                id: id,
                catId: catId,
                moodLevel: moodLevel,
                appetiteLevel: appetiteLevel,
                activityLevel: activityLevel,
                symptomsJson: symptomsJson,
                recordedAt: recordedAt,
                note: note,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MoodRecordsTable, MoodRecordRow>(table),
                  $$MoodRecordsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({catId = false}) {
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
                    if (catId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.catId,
                                referencedTable: $$MoodRecordsTableReferences
                                    ._catIdTable(db),
                                referencedColumn: $$MoodRecordsTableReferences
                                    ._catIdTable(db)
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

typedef $$MoodRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MoodRecordsTable,
      MoodRecordRow,
      $$MoodRecordsTableFilterComposer,
      $$MoodRecordsTableOrderingComposer,
      $$MoodRecordsTableAnnotationComposer,
      $$MoodRecordsTableCreateCompanionBuilder,
      $$MoodRecordsTableUpdateCompanionBuilder,
      (MoodRecordRow, $$MoodRecordsTableReferences),
      MoodRecordRow,
      PrefetchHooks Function({bool catId})
    >;
typedef $$EnvironmentRecordsTableCreateCompanionBuilder =
    EnvironmentRecordsCompanion Function({
      Value<int> id,
      required int catId,
      Value<double?> temperatureC,
      Value<double?> humidityPct,
      Value<String> source,
      required int recordedAt,
      Value<String?> note,
      required int createdAt,
    });
typedef $$EnvironmentRecordsTableUpdateCompanionBuilder =
    EnvironmentRecordsCompanion Function({
      Value<int> id,
      Value<int> catId,
      Value<double?> temperatureC,
      Value<double?> humidityPct,
      Value<String> source,
      Value<int> recordedAt,
      Value<String?> note,
      Value<int> createdAt,
    });

final class $$EnvironmentRecordsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $EnvironmentRecordsTable,
          EnvironmentRecordRow
        > {
  $$EnvironmentRecordsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $CatsTable _catIdTable(_$AppDatabase db) =>
      db.cats.createAlias('environment_records__cat_id__cats__id');

  $$CatsTableProcessedTableManager get catId {
    final $_column = $_itemColumn<int>('cat_id')!;

    final manager = $$CatsTableTableManager(
      $_db,
      $_db.cats,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_catIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$EnvironmentRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $EnvironmentRecordsTable> {
  $$EnvironmentRecordsTableFilterComposer({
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

  ColumnFilters<double> get temperatureC => $composableBuilder(
    column: $table.temperatureC,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get humidityPct => $composableBuilder(
    column: $table.humidityPct,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$CatsTableFilterComposer get catId {
    final $$CatsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.catId,
      referencedTable: $db.cats,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatsTableFilterComposer(
            $db: $db,
            $table: $db.cats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$EnvironmentRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $EnvironmentRecordsTable> {
  $$EnvironmentRecordsTableOrderingComposer({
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

  ColumnOrderings<double> get temperatureC => $composableBuilder(
    column: $table.temperatureC,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get humidityPct => $composableBuilder(
    column: $table.humidityPct,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$CatsTableOrderingComposer get catId {
    final $$CatsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.catId,
      referencedTable: $db.cats,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatsTableOrderingComposer(
            $db: $db,
            $table: $db.cats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$EnvironmentRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $EnvironmentRecordsTable> {
  $$EnvironmentRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get temperatureC => $composableBuilder(
    column: $table.temperatureC,
    builder: (column) => column,
  );

  GeneratedColumn<double> get humidityPct => $composableBuilder(
    column: $table.humidityPct,
    builder: (column) => column,
  );

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<int> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$CatsTableAnnotationComposer get catId {
    final $$CatsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.catId,
      referencedTable: $db.cats,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatsTableAnnotationComposer(
            $db: $db,
            $table: $db.cats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$EnvironmentRecordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $EnvironmentRecordsTable,
          EnvironmentRecordRow,
          $$EnvironmentRecordsTableFilterComposer,
          $$EnvironmentRecordsTableOrderingComposer,
          $$EnvironmentRecordsTableAnnotationComposer,
          $$EnvironmentRecordsTableCreateCompanionBuilder,
          $$EnvironmentRecordsTableUpdateCompanionBuilder,
          (EnvironmentRecordRow, $$EnvironmentRecordsTableReferences),
          EnvironmentRecordRow,
          PrefetchHooks Function({bool catId})
        > {
  $$EnvironmentRecordsTableTableManager(
    _$AppDatabase db,
    $EnvironmentRecordsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EnvironmentRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EnvironmentRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EnvironmentRecordsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> catId = const Value.absent(),
                Value<double?> temperatureC = const Value.absent(),
                Value<double?> humidityPct = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<int> recordedAt = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
              }) => EnvironmentRecordsCompanion(
                id: id,
                catId: catId,
                temperatureC: temperatureC,
                humidityPct: humidityPct,
                source: source,
                recordedAt: recordedAt,
                note: note,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int catId,
                Value<double?> temperatureC = const Value.absent(),
                Value<double?> humidityPct = const Value.absent(),
                Value<String> source = const Value.absent(),
                required int recordedAt,
                Value<String?> note = const Value.absent(),
                required int createdAt,
              }) => EnvironmentRecordsCompanion.insert(
                id: id,
                catId: catId,
                temperatureC: temperatureC,
                humidityPct: humidityPct,
                source: source,
                recordedAt: recordedAt,
                note: note,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$EnvironmentRecordsTable, EnvironmentRecordRow>(
                    table,
                  ),
                  $$EnvironmentRecordsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({catId = false}) {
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
                    if (catId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.catId,
                                referencedTable:
                                    $$EnvironmentRecordsTableReferences
                                        ._catIdTable(db),
                                referencedColumn:
                                    $$EnvironmentRecordsTableReferences
                                        ._catIdTable(db)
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

typedef $$EnvironmentRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $EnvironmentRecordsTable,
      EnvironmentRecordRow,
      $$EnvironmentRecordsTableFilterComposer,
      $$EnvironmentRecordsTableOrderingComposer,
      $$EnvironmentRecordsTableAnnotationComposer,
      $$EnvironmentRecordsTableCreateCompanionBuilder,
      $$EnvironmentRecordsTableUpdateCompanionBuilder,
      (EnvironmentRecordRow, $$EnvironmentRecordsTableReferences),
      EnvironmentRecordRow,
      PrefetchHooks Function({bool catId})
    >;
typedef $$MediaAttachmentsTableCreateCompanionBuilder =
    MediaAttachmentsCompanion Function({
      Value<int> id,
      required int catId,
      required String ownerType,
      required int ownerId,
      required String originalPath,
      Value<String?> thumbnailPath,
      Value<String?> mimeType,
      Value<int?> fileSizeBytes,
      Value<String?> caption,
      required int createdAt,
    });
typedef $$MediaAttachmentsTableUpdateCompanionBuilder =
    MediaAttachmentsCompanion Function({
      Value<int> id,
      Value<int> catId,
      Value<String> ownerType,
      Value<int> ownerId,
      Value<String> originalPath,
      Value<String?> thumbnailPath,
      Value<String?> mimeType,
      Value<int?> fileSizeBytes,
      Value<String?> caption,
      Value<int> createdAt,
    });

final class $$MediaAttachmentsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $MediaAttachmentsTable,
          MediaAttachmentRow
        > {
  $$MediaAttachmentsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $CatsTable _catIdTable(_$AppDatabase db) =>
      db.cats.createAlias('media_attachments__cat_id__cats__id');

  $$CatsTableProcessedTableManager get catId {
    final $_column = $_itemColumn<int>('cat_id')!;

    final manager = $$CatsTableTableManager(
      $_db,
      $_db.cats,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_catIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$MediaAttachmentsTableFilterComposer
    extends Composer<_$AppDatabase, $MediaAttachmentsTable> {
  $$MediaAttachmentsTableFilterComposer({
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

  ColumnFilters<String> get ownerType => $composableBuilder(
    column: $table.ownerType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get ownerId => $composableBuilder(
    column: $table.ownerId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get originalPath => $composableBuilder(
    column: $table.originalPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get thumbnailPath => $composableBuilder(
    column: $table.thumbnailPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mimeType => $composableBuilder(
    column: $table.mimeType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get fileSizeBytes => $composableBuilder(
    column: $table.fileSizeBytes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get caption => $composableBuilder(
    column: $table.caption,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$CatsTableFilterComposer get catId {
    final $$CatsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.catId,
      referencedTable: $db.cats,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatsTableFilterComposer(
            $db: $db,
            $table: $db.cats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MediaAttachmentsTableOrderingComposer
    extends Composer<_$AppDatabase, $MediaAttachmentsTable> {
  $$MediaAttachmentsTableOrderingComposer({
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

  ColumnOrderings<String> get ownerType => $composableBuilder(
    column: $table.ownerType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ownerId => $composableBuilder(
    column: $table.ownerId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get originalPath => $composableBuilder(
    column: $table.originalPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get thumbnailPath => $composableBuilder(
    column: $table.thumbnailPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mimeType => $composableBuilder(
    column: $table.mimeType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get fileSizeBytes => $composableBuilder(
    column: $table.fileSizeBytes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get caption => $composableBuilder(
    column: $table.caption,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$CatsTableOrderingComposer get catId {
    final $$CatsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.catId,
      referencedTable: $db.cats,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatsTableOrderingComposer(
            $db: $db,
            $table: $db.cats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MediaAttachmentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $MediaAttachmentsTable> {
  $$MediaAttachmentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get ownerType =>
      $composableBuilder(column: $table.ownerType, builder: (column) => column);

  GeneratedColumn<int> get ownerId =>
      $composableBuilder(column: $table.ownerId, builder: (column) => column);

  GeneratedColumn<String> get originalPath => $composableBuilder(
    column: $table.originalPath,
    builder: (column) => column,
  );

  GeneratedColumn<String> get thumbnailPath => $composableBuilder(
    column: $table.thumbnailPath,
    builder: (column) => column,
  );

  GeneratedColumn<String> get mimeType =>
      $composableBuilder(column: $table.mimeType, builder: (column) => column);

  GeneratedColumn<int> get fileSizeBytes => $composableBuilder(
    column: $table.fileSizeBytes,
    builder: (column) => column,
  );

  GeneratedColumn<String> get caption =>
      $composableBuilder(column: $table.caption, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$CatsTableAnnotationComposer get catId {
    final $$CatsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.catId,
      referencedTable: $db.cats,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatsTableAnnotationComposer(
            $db: $db,
            $table: $db.cats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MediaAttachmentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MediaAttachmentsTable,
          MediaAttachmentRow,
          $$MediaAttachmentsTableFilterComposer,
          $$MediaAttachmentsTableOrderingComposer,
          $$MediaAttachmentsTableAnnotationComposer,
          $$MediaAttachmentsTableCreateCompanionBuilder,
          $$MediaAttachmentsTableUpdateCompanionBuilder,
          (MediaAttachmentRow, $$MediaAttachmentsTableReferences),
          MediaAttachmentRow,
          PrefetchHooks Function({bool catId})
        > {
  $$MediaAttachmentsTableTableManager(
    _$AppDatabase db,
    $MediaAttachmentsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MediaAttachmentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MediaAttachmentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MediaAttachmentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> catId = const Value.absent(),
                Value<String> ownerType = const Value.absent(),
                Value<int> ownerId = const Value.absent(),
                Value<String> originalPath = const Value.absent(),
                Value<String?> thumbnailPath = const Value.absent(),
                Value<String?> mimeType = const Value.absent(),
                Value<int?> fileSizeBytes = const Value.absent(),
                Value<String?> caption = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
              }) => MediaAttachmentsCompanion(
                id: id,
                catId: catId,
                ownerType: ownerType,
                ownerId: ownerId,
                originalPath: originalPath,
                thumbnailPath: thumbnailPath,
                mimeType: mimeType,
                fileSizeBytes: fileSizeBytes,
                caption: caption,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int catId,
                required String ownerType,
                required int ownerId,
                required String originalPath,
                Value<String?> thumbnailPath = const Value.absent(),
                Value<String?> mimeType = const Value.absent(),
                Value<int?> fileSizeBytes = const Value.absent(),
                Value<String?> caption = const Value.absent(),
                required int createdAt,
              }) => MediaAttachmentsCompanion.insert(
                id: id,
                catId: catId,
                ownerType: ownerType,
                ownerId: ownerId,
                originalPath: originalPath,
                thumbnailPath: thumbnailPath,
                mimeType: mimeType,
                fileSizeBytes: fileSizeBytes,
                caption: caption,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MediaAttachmentsTable, MediaAttachmentRow>(
                    table,
                  ),
                  $$MediaAttachmentsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({catId = false}) {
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
                    if (catId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.catId,
                                referencedTable:
                                    $$MediaAttachmentsTableReferences
                                        ._catIdTable(db),
                                referencedColumn:
                                    $$MediaAttachmentsTableReferences
                                        ._catIdTable(db)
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

typedef $$MediaAttachmentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MediaAttachmentsTable,
      MediaAttachmentRow,
      $$MediaAttachmentsTableFilterComposer,
      $$MediaAttachmentsTableOrderingComposer,
      $$MediaAttachmentsTableAnnotationComposer,
      $$MediaAttachmentsTableCreateCompanionBuilder,
      $$MediaAttachmentsTableUpdateCompanionBuilder,
      (MediaAttachmentRow, $$MediaAttachmentsTableReferences),
      MediaAttachmentRow,
      PrefetchHooks Function({bool catId})
    >;
typedef $$MedicalRecordsTableCreateCompanionBuilder =
    MedicalRecordsCompanion Function({
      Value<int> id,
      required int catId,
      required int visitAt,
      required String title,
      Value<String?> clinic,
      Value<String?> veterinarian,
      Value<String?> diagnosis,
      Value<String?> treatment,
      Value<String?> medicationsText,
      Value<int?> followUpAt,
      Value<String?> note,
      required int createdAt,
      required int updatedAt,
    });
typedef $$MedicalRecordsTableUpdateCompanionBuilder =
    MedicalRecordsCompanion Function({
      Value<int> id,
      Value<int> catId,
      Value<int> visitAt,
      Value<String> title,
      Value<String?> clinic,
      Value<String?> veterinarian,
      Value<String?> diagnosis,
      Value<String?> treatment,
      Value<String?> medicationsText,
      Value<int?> followUpAt,
      Value<String?> note,
      Value<int> createdAt,
      Value<int> updatedAt,
    });

final class $$MedicalRecordsTableReferences
    extends
        BaseReferences<_$AppDatabase, $MedicalRecordsTable, MedicalRecordRow> {
  $$MedicalRecordsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $CatsTable _catIdTable(_$AppDatabase db) =>
      db.cats.createAlias('medical_records__cat_id__cats__id');

  $$CatsTableProcessedTableManager get catId {
    final $_column = $_itemColumn<int>('cat_id')!;

    final manager = $$CatsTableTableManager(
      $_db,
      $_db.cats,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_catIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$MedicalRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $MedicalRecordsTable> {
  $$MedicalRecordsTableFilterComposer({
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

  ColumnFilters<int> get visitAt => $composableBuilder(
    column: $table.visitAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get clinic => $composableBuilder(
    column: $table.clinic,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get veterinarian => $composableBuilder(
    column: $table.veterinarian,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get diagnosis => $composableBuilder(
    column: $table.diagnosis,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get treatment => $composableBuilder(
    column: $table.treatment,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get medicationsText => $composableBuilder(
    column: $table.medicationsText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get followUpAt => $composableBuilder(
    column: $table.followUpAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$CatsTableFilterComposer get catId {
    final $$CatsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.catId,
      referencedTable: $db.cats,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatsTableFilterComposer(
            $db: $db,
            $table: $db.cats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MedicalRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $MedicalRecordsTable> {
  $$MedicalRecordsTableOrderingComposer({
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

  ColumnOrderings<int> get visitAt => $composableBuilder(
    column: $table.visitAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get clinic => $composableBuilder(
    column: $table.clinic,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get veterinarian => $composableBuilder(
    column: $table.veterinarian,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get diagnosis => $composableBuilder(
    column: $table.diagnosis,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get treatment => $composableBuilder(
    column: $table.treatment,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get medicationsText => $composableBuilder(
    column: $table.medicationsText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get followUpAt => $composableBuilder(
    column: $table.followUpAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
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

  $$CatsTableOrderingComposer get catId {
    final $$CatsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.catId,
      referencedTable: $db.cats,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatsTableOrderingComposer(
            $db: $db,
            $table: $db.cats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MedicalRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $MedicalRecordsTable> {
  $$MedicalRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get visitAt =>
      $composableBuilder(column: $table.visitAt, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get clinic =>
      $composableBuilder(column: $table.clinic, builder: (column) => column);

  GeneratedColumn<String> get veterinarian => $composableBuilder(
    column: $table.veterinarian,
    builder: (column) => column,
  );

  GeneratedColumn<String> get diagnosis =>
      $composableBuilder(column: $table.diagnosis, builder: (column) => column);

  GeneratedColumn<String> get treatment =>
      $composableBuilder(column: $table.treatment, builder: (column) => column);

  GeneratedColumn<String> get medicationsText => $composableBuilder(
    column: $table.medicationsText,
    builder: (column) => column,
  );

  GeneratedColumn<int> get followUpAt => $composableBuilder(
    column: $table.followUpAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$CatsTableAnnotationComposer get catId {
    final $$CatsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.catId,
      referencedTable: $db.cats,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatsTableAnnotationComposer(
            $db: $db,
            $table: $db.cats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MedicalRecordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MedicalRecordsTable,
          MedicalRecordRow,
          $$MedicalRecordsTableFilterComposer,
          $$MedicalRecordsTableOrderingComposer,
          $$MedicalRecordsTableAnnotationComposer,
          $$MedicalRecordsTableCreateCompanionBuilder,
          $$MedicalRecordsTableUpdateCompanionBuilder,
          (MedicalRecordRow, $$MedicalRecordsTableReferences),
          MedicalRecordRow,
          PrefetchHooks Function({bool catId})
        > {
  $$MedicalRecordsTableTableManager(
    _$AppDatabase db,
    $MedicalRecordsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MedicalRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MedicalRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MedicalRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> catId = const Value.absent(),
                Value<int> visitAt = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String?> clinic = const Value.absent(),
                Value<String?> veterinarian = const Value.absent(),
                Value<String?> diagnosis = const Value.absent(),
                Value<String?> treatment = const Value.absent(),
                Value<String?> medicationsText = const Value.absent(),
                Value<int?> followUpAt = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
              }) => MedicalRecordsCompanion(
                id: id,
                catId: catId,
                visitAt: visitAt,
                title: title,
                clinic: clinic,
                veterinarian: veterinarian,
                diagnosis: diagnosis,
                treatment: treatment,
                medicationsText: medicationsText,
                followUpAt: followUpAt,
                note: note,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int catId,
                required int visitAt,
                required String title,
                Value<String?> clinic = const Value.absent(),
                Value<String?> veterinarian = const Value.absent(),
                Value<String?> diagnosis = const Value.absent(),
                Value<String?> treatment = const Value.absent(),
                Value<String?> medicationsText = const Value.absent(),
                Value<int?> followUpAt = const Value.absent(),
                Value<String?> note = const Value.absent(),
                required int createdAt,
                required int updatedAt,
              }) => MedicalRecordsCompanion.insert(
                id: id,
                catId: catId,
                visitAt: visitAt,
                title: title,
                clinic: clinic,
                veterinarian: veterinarian,
                diagnosis: diagnosis,
                treatment: treatment,
                medicationsText: medicationsText,
                followUpAt: followUpAt,
                note: note,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MedicalRecordsTable, MedicalRecordRow>(table),
                  $$MedicalRecordsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({catId = false}) {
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
                    if (catId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.catId,
                                referencedTable: $$MedicalRecordsTableReferences
                                    ._catIdTable(db),
                                referencedColumn:
                                    $$MedicalRecordsTableReferences
                                        ._catIdTable(db)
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

typedef $$MedicalRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MedicalRecordsTable,
      MedicalRecordRow,
      $$MedicalRecordsTableFilterComposer,
      $$MedicalRecordsTableOrderingComposer,
      $$MedicalRecordsTableAnnotationComposer,
      $$MedicalRecordsTableCreateCompanionBuilder,
      $$MedicalRecordsTableUpdateCompanionBuilder,
      (MedicalRecordRow, $$MedicalRecordsTableReferences),
      MedicalRecordRow,
      PrefetchHooks Function({bool catId})
    >;
typedef $$PhotoRecordsTableCreateCompanionBuilder =
    PhotoRecordsCompanion Function({
      Value<int> id,
      required int catId,
      required int recordedAt,
      Value<String?> note,
      required int createdAt,
      required int updatedAt,
    });
typedef $$PhotoRecordsTableUpdateCompanionBuilder =
    PhotoRecordsCompanion Function({
      Value<int> id,
      Value<int> catId,
      Value<int> recordedAt,
      Value<String?> note,
      Value<int> createdAt,
      Value<int> updatedAt,
    });

final class $$PhotoRecordsTableReferences
    extends BaseReferences<_$AppDatabase, $PhotoRecordsTable, PhotoRecordRow> {
  $$PhotoRecordsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $CatsTable _catIdTable(_$AppDatabase db) =>
      db.cats.createAlias('photo_records__cat_id__cats__id');

  $$CatsTableProcessedTableManager get catId {
    final $_column = $_itemColumn<int>('cat_id')!;

    final manager = $$CatsTableTableManager(
      $_db,
      $_db.cats,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_catIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PhotoRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $PhotoRecordsTable> {
  $$PhotoRecordsTableFilterComposer({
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

  ColumnFilters<int> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$CatsTableFilterComposer get catId {
    final $$CatsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.catId,
      referencedTable: $db.cats,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatsTableFilterComposer(
            $db: $db,
            $table: $db.cats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PhotoRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $PhotoRecordsTable> {
  $$PhotoRecordsTableOrderingComposer({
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

  ColumnOrderings<int> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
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

  $$CatsTableOrderingComposer get catId {
    final $$CatsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.catId,
      referencedTable: $db.cats,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatsTableOrderingComposer(
            $db: $db,
            $table: $db.cats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PhotoRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PhotoRecordsTable> {
  $$PhotoRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$CatsTableAnnotationComposer get catId {
    final $$CatsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.catId,
      referencedTable: $db.cats,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatsTableAnnotationComposer(
            $db: $db,
            $table: $db.cats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PhotoRecordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PhotoRecordsTable,
          PhotoRecordRow,
          $$PhotoRecordsTableFilterComposer,
          $$PhotoRecordsTableOrderingComposer,
          $$PhotoRecordsTableAnnotationComposer,
          $$PhotoRecordsTableCreateCompanionBuilder,
          $$PhotoRecordsTableUpdateCompanionBuilder,
          (PhotoRecordRow, $$PhotoRecordsTableReferences),
          PhotoRecordRow,
          PrefetchHooks Function({bool catId})
        > {
  $$PhotoRecordsTableTableManager(_$AppDatabase db, $PhotoRecordsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PhotoRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PhotoRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PhotoRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> catId = const Value.absent(),
                Value<int> recordedAt = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
              }) => PhotoRecordsCompanion(
                id: id,
                catId: catId,
                recordedAt: recordedAt,
                note: note,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int catId,
                required int recordedAt,
                Value<String?> note = const Value.absent(),
                required int createdAt,
                required int updatedAt,
              }) => PhotoRecordsCompanion.insert(
                id: id,
                catId: catId,
                recordedAt: recordedAt,
                note: note,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PhotoRecordsTable, PhotoRecordRow>(table),
                  $$PhotoRecordsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({catId = false}) {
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
                    if (catId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.catId,
                                referencedTable: $$PhotoRecordsTableReferences
                                    ._catIdTable(db),
                                referencedColumn: $$PhotoRecordsTableReferences
                                    ._catIdTable(db)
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

typedef $$PhotoRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PhotoRecordsTable,
      PhotoRecordRow,
      $$PhotoRecordsTableFilterComposer,
      $$PhotoRecordsTableOrderingComposer,
      $$PhotoRecordsTableAnnotationComposer,
      $$PhotoRecordsTableCreateCompanionBuilder,
      $$PhotoRecordsTableUpdateCompanionBuilder,
      (PhotoRecordRow, $$PhotoRecordsTableReferences),
      PhotoRecordRow,
      PrefetchHooks Function({bool catId})
    >;
typedef $$DailyNotesTableCreateCompanionBuilder =
    DailyNotesCompanion Function({
      Value<int> id,
      required int catId,
      required String localDate,
      Value<String?> generalNote,
      required int createdAt,
      required int updatedAt,
    });
typedef $$DailyNotesTableUpdateCompanionBuilder =
    DailyNotesCompanion Function({
      Value<int> id,
      Value<int> catId,
      Value<String> localDate,
      Value<String?> generalNote,
      Value<int> createdAt,
      Value<int> updatedAt,
    });

final class $$DailyNotesTableReferences
    extends BaseReferences<_$AppDatabase, $DailyNotesTable, DailyNoteRow> {
  $$DailyNotesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $CatsTable _catIdTable(_$AppDatabase db) =>
      db.cats.createAlias('daily_notes__cat_id__cats__id');

  $$CatsTableProcessedTableManager get catId {
    final $_column = $_itemColumn<int>('cat_id')!;

    final manager = $$CatsTableTableManager(
      $_db,
      $_db.cats,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_catIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$DailyNotesTableFilterComposer
    extends Composer<_$AppDatabase, $DailyNotesTable> {
  $$DailyNotesTableFilterComposer({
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

  ColumnFilters<String> get localDate => $composableBuilder(
    column: $table.localDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get generalNote => $composableBuilder(
    column: $table.generalNote,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$CatsTableFilterComposer get catId {
    final $$CatsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.catId,
      referencedTable: $db.cats,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatsTableFilterComposer(
            $db: $db,
            $table: $db.cats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DailyNotesTableOrderingComposer
    extends Composer<_$AppDatabase, $DailyNotesTable> {
  $$DailyNotesTableOrderingComposer({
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

  ColumnOrderings<String> get localDate => $composableBuilder(
    column: $table.localDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get generalNote => $composableBuilder(
    column: $table.generalNote,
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

  $$CatsTableOrderingComposer get catId {
    final $$CatsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.catId,
      referencedTable: $db.cats,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatsTableOrderingComposer(
            $db: $db,
            $table: $db.cats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DailyNotesTableAnnotationComposer
    extends Composer<_$AppDatabase, $DailyNotesTable> {
  $$DailyNotesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get localDate =>
      $composableBuilder(column: $table.localDate, builder: (column) => column);

  GeneratedColumn<String> get generalNote => $composableBuilder(
    column: $table.generalNote,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$CatsTableAnnotationComposer get catId {
    final $$CatsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.catId,
      referencedTable: $db.cats,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatsTableAnnotationComposer(
            $db: $db,
            $table: $db.cats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DailyNotesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DailyNotesTable,
          DailyNoteRow,
          $$DailyNotesTableFilterComposer,
          $$DailyNotesTableOrderingComposer,
          $$DailyNotesTableAnnotationComposer,
          $$DailyNotesTableCreateCompanionBuilder,
          $$DailyNotesTableUpdateCompanionBuilder,
          (DailyNoteRow, $$DailyNotesTableReferences),
          DailyNoteRow,
          PrefetchHooks Function({bool catId})
        > {
  $$DailyNotesTableTableManager(_$AppDatabase db, $DailyNotesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DailyNotesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DailyNotesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DailyNotesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> catId = const Value.absent(),
                Value<String> localDate = const Value.absent(),
                Value<String?> generalNote = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
              }) => DailyNotesCompanion(
                id: id,
                catId: catId,
                localDate: localDate,
                generalNote: generalNote,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int catId,
                required String localDate,
                Value<String?> generalNote = const Value.absent(),
                required int createdAt,
                required int updatedAt,
              }) => DailyNotesCompanion.insert(
                id: id,
                catId: catId,
                localDate: localDate,
                generalNote: generalNote,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DailyNotesTable, DailyNoteRow>(table),
                  $$DailyNotesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({catId = false}) {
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
                    if (catId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.catId,
                                referencedTable: $$DailyNotesTableReferences
                                    ._catIdTable(db),
                                referencedColumn: $$DailyNotesTableReferences
                                    ._catIdTable(db)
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

typedef $$DailyNotesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DailyNotesTable,
      DailyNoteRow,
      $$DailyNotesTableFilterComposer,
      $$DailyNotesTableOrderingComposer,
      $$DailyNotesTableAnnotationComposer,
      $$DailyNotesTableCreateCompanionBuilder,
      $$DailyNotesTableUpdateCompanionBuilder,
      (DailyNoteRow, $$DailyNotesTableReferences),
      DailyNoteRow,
      PrefetchHooks Function({bool catId})
    >;
typedef $$RemindersTableCreateCompanionBuilder =
    RemindersCompanion Function({
      Value<int> id,
      required int catId,
      required String reminderType,
      required String title,
      Value<String?> detail,
      required int hour,
      required int minute,
      Value<int> weekdaysMask,
      Value<bool> enabled,
      required int createdAt,
    });
typedef $$RemindersTableUpdateCompanionBuilder =
    RemindersCompanion Function({
      Value<int> id,
      Value<int> catId,
      Value<String> reminderType,
      Value<String> title,
      Value<String?> detail,
      Value<int> hour,
      Value<int> minute,
      Value<int> weekdaysMask,
      Value<bool> enabled,
      Value<int> createdAt,
    });

final class $$RemindersTableReferences
    extends BaseReferences<_$AppDatabase, $RemindersTable, ReminderRow> {
  $$RemindersTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $CatsTable _catIdTable(_$AppDatabase db) =>
      db.cats.createAlias('reminders__cat_id__cats__id');

  $$CatsTableProcessedTableManager get catId {
    final $_column = $_itemColumn<int>('cat_id')!;

    final manager = $$CatsTableTableManager(
      $_db,
      $_db.cats,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_catIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$RemindersTableFilterComposer
    extends Composer<_$AppDatabase, $RemindersTable> {
  $$RemindersTableFilterComposer({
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

  ColumnFilters<String> get reminderType => $composableBuilder(
    column: $table.reminderType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get detail => $composableBuilder(
    column: $table.detail,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hour => $composableBuilder(
    column: $table.hour,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get minute => $composableBuilder(
    column: $table.minute,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get weekdaysMask => $composableBuilder(
    column: $table.weekdaysMask,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$CatsTableFilterComposer get catId {
    final $$CatsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.catId,
      referencedTable: $db.cats,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatsTableFilterComposer(
            $db: $db,
            $table: $db.cats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RemindersTableOrderingComposer
    extends Composer<_$AppDatabase, $RemindersTable> {
  $$RemindersTableOrderingComposer({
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

  ColumnOrderings<String> get reminderType => $composableBuilder(
    column: $table.reminderType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get detail => $composableBuilder(
    column: $table.detail,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hour => $composableBuilder(
    column: $table.hour,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get minute => $composableBuilder(
    column: $table.minute,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get weekdaysMask => $composableBuilder(
    column: $table.weekdaysMask,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$CatsTableOrderingComposer get catId {
    final $$CatsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.catId,
      referencedTable: $db.cats,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatsTableOrderingComposer(
            $db: $db,
            $table: $db.cats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RemindersTableAnnotationComposer
    extends Composer<_$AppDatabase, $RemindersTable> {
  $$RemindersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get reminderType => $composableBuilder(
    column: $table.reminderType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get detail =>
      $composableBuilder(column: $table.detail, builder: (column) => column);

  GeneratedColumn<int> get hour =>
      $composableBuilder(column: $table.hour, builder: (column) => column);

  GeneratedColumn<int> get minute =>
      $composableBuilder(column: $table.minute, builder: (column) => column);

  GeneratedColumn<int> get weekdaysMask => $composableBuilder(
    column: $table.weekdaysMask,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get enabled =>
      $composableBuilder(column: $table.enabled, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$CatsTableAnnotationComposer get catId {
    final $$CatsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.catId,
      referencedTable: $db.cats,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatsTableAnnotationComposer(
            $db: $db,
            $table: $db.cats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RemindersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RemindersTable,
          ReminderRow,
          $$RemindersTableFilterComposer,
          $$RemindersTableOrderingComposer,
          $$RemindersTableAnnotationComposer,
          $$RemindersTableCreateCompanionBuilder,
          $$RemindersTableUpdateCompanionBuilder,
          (ReminderRow, $$RemindersTableReferences),
          ReminderRow,
          PrefetchHooks Function({bool catId})
        > {
  $$RemindersTableTableManager(_$AppDatabase db, $RemindersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RemindersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RemindersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RemindersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> catId = const Value.absent(),
                Value<String> reminderType = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String?> detail = const Value.absent(),
                Value<int> hour = const Value.absent(),
                Value<int> minute = const Value.absent(),
                Value<int> weekdaysMask = const Value.absent(),
                Value<bool> enabled = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
              }) => RemindersCompanion(
                id: id,
                catId: catId,
                reminderType: reminderType,
                title: title,
                detail: detail,
                hour: hour,
                minute: minute,
                weekdaysMask: weekdaysMask,
                enabled: enabled,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int catId,
                required String reminderType,
                required String title,
                Value<String?> detail = const Value.absent(),
                required int hour,
                required int minute,
                Value<int> weekdaysMask = const Value.absent(),
                Value<bool> enabled = const Value.absent(),
                required int createdAt,
              }) => RemindersCompanion.insert(
                id: id,
                catId: catId,
                reminderType: reminderType,
                title: title,
                detail: detail,
                hour: hour,
                minute: minute,
                weekdaysMask: weekdaysMask,
                enabled: enabled,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RemindersTable, ReminderRow>(table),
                  $$RemindersTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({catId = false}) {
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
                    if (catId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.catId,
                                referencedTable: $$RemindersTableReferences
                                    ._catIdTable(db),
                                referencedColumn: $$RemindersTableReferences
                                    ._catIdTable(db)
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

typedef $$RemindersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RemindersTable,
      ReminderRow,
      $$RemindersTableFilterComposer,
      $$RemindersTableOrderingComposer,
      $$RemindersTableAnnotationComposer,
      $$RemindersTableCreateCompanionBuilder,
      $$RemindersTableUpdateCompanionBuilder,
      (ReminderRow, $$RemindersTableReferences),
      ReminderRow,
      PrefetchHooks Function({bool catId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$CatsTableTableManager get cats => $$CatsTableTableManager(_db, _db.cats);
  $$FoodCatalogTableTableManager get foodCatalog =>
      $$FoodCatalogTableTableManager(_db, _db.foodCatalog);
  $$FeedingRecordsTableTableManager get feedingRecords =>
      $$FeedingRecordsTableTableManager(_db, _db.feedingRecords);
  $$WaterRecordsTableTableManager get waterRecords =>
      $$WaterRecordsTableTableManager(_db, _db.waterRecords);
  $$LitterRecordsTableTableManager get litterRecords =>
      $$LitterRecordsTableTableManager(_db, _db.litterRecords);
  $$WeightRecordsTableTableManager get weightRecords =>
      $$WeightRecordsTableTableManager(_db, _db.weightRecords);
  $$MedicationsTableTableManager get medications =>
      $$MedicationsTableTableManager(_db, _db.medications);
  $$MedicationRecordsTableTableManager get medicationRecords =>
      $$MedicationRecordsTableTableManager(_db, _db.medicationRecords);
  $$MoodRecordsTableTableManager get moodRecords =>
      $$MoodRecordsTableTableManager(_db, _db.moodRecords);
  $$EnvironmentRecordsTableTableManager get environmentRecords =>
      $$EnvironmentRecordsTableTableManager(_db, _db.environmentRecords);
  $$MediaAttachmentsTableTableManager get mediaAttachments =>
      $$MediaAttachmentsTableTableManager(_db, _db.mediaAttachments);
  $$MedicalRecordsTableTableManager get medicalRecords =>
      $$MedicalRecordsTableTableManager(_db, _db.medicalRecords);
  $$PhotoRecordsTableTableManager get photoRecords =>
      $$PhotoRecordsTableTableManager(_db, _db.photoRecords);
  $$DailyNotesTableTableManager get dailyNotes =>
      $$DailyNotesTableTableManager(_db, _db.dailyNotes);
  $$RemindersTableTableManager get reminders =>
      $$RemindersTableTableManager(_db, _db.reminders);
}

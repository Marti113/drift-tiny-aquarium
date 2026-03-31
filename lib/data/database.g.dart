// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $PlayerStateTableTable extends PlayerStateTable
    with TableInfo<$PlayerStateTableTable, PlayerStateTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PlayerStateTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _goldCoinsMeta =
      const VerificationMeta('goldCoins');
  @override
  late final GeneratedColumn<int> goldCoins = GeneratedColumn<int>(
      'gold_coins', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(100));
  static const VerificationMeta _pearlsMeta = const VerificationMeta('pearls');
  @override
  late final GeneratedColumn<int> pearls = GeneratedColumn<int>(
      'pearls', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  @override
  List<GeneratedColumn> get $columns => [id, goldCoins, pearls];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'player_state';
  @override
  VerificationContext validateIntegrity(
      Insertable<PlayerStateTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('gold_coins')) {
      context.handle(_goldCoinsMeta,
          goldCoins.isAcceptableOrUnknown(data['gold_coins']!, _goldCoinsMeta));
    }
    if (data.containsKey('pearls')) {
      context.handle(_pearlsMeta,
          pearls.isAcceptableOrUnknown(data['pearls']!, _pearlsMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PlayerStateTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PlayerStateTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      goldCoins: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}gold_coins'])!,
      pearls: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}pearls'])!,
    );
  }

  @override
  $PlayerStateTableTable createAlias(String alias) {
    return $PlayerStateTableTable(attachedDatabase, alias);
  }
}

class PlayerStateTableData extends DataClass
    implements Insertable<PlayerStateTableData> {
  final int id;
  final int goldCoins;
  final int pearls;
  const PlayerStateTableData(
      {required this.id, required this.goldCoins, required this.pearls});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['gold_coins'] = Variable<int>(goldCoins);
    map['pearls'] = Variable<int>(pearls);
    return map;
  }

  PlayerStateTableCompanion toCompanion(bool nullToAbsent) {
    return PlayerStateTableCompanion(
      id: Value(id),
      goldCoins: Value(goldCoins),
      pearls: Value(pearls),
    );
  }

  factory PlayerStateTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PlayerStateTableData(
      id: serializer.fromJson<int>(json['id']),
      goldCoins: serializer.fromJson<int>(json['goldCoins']),
      pearls: serializer.fromJson<int>(json['pearls']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'goldCoins': serializer.toJson<int>(goldCoins),
      'pearls': serializer.toJson<int>(pearls),
    };
  }

  PlayerStateTableData copyWith({int? id, int? goldCoins, int? pearls}) =>
      PlayerStateTableData(
        id: id ?? this.id,
        goldCoins: goldCoins ?? this.goldCoins,
        pearls: pearls ?? this.pearls,
      );
  PlayerStateTableData copyWithCompanion(PlayerStateTableCompanion data) {
    return PlayerStateTableData(
      id: data.id.present ? data.id.value : this.id,
      goldCoins: data.goldCoins.present ? data.goldCoins.value : this.goldCoins,
      pearls: data.pearls.present ? data.pearls.value : this.pearls,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PlayerStateTableData(')
          ..write('id: $id, ')
          ..write('goldCoins: $goldCoins, ')
          ..write('pearls: $pearls')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, goldCoins, pearls);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PlayerStateTableData &&
          other.id == this.id &&
          other.goldCoins == this.goldCoins &&
          other.pearls == this.pearls);
}

class PlayerStateTableCompanion extends UpdateCompanion<PlayerStateTableData> {
  final Value<int> id;
  final Value<int> goldCoins;
  final Value<int> pearls;
  const PlayerStateTableCompanion({
    this.id = const Value.absent(),
    this.goldCoins = const Value.absent(),
    this.pearls = const Value.absent(),
  });
  PlayerStateTableCompanion.insert({
    this.id = const Value.absent(),
    this.goldCoins = const Value.absent(),
    this.pearls = const Value.absent(),
  });
  static Insertable<PlayerStateTableData> custom({
    Expression<int>? id,
    Expression<int>? goldCoins,
    Expression<int>? pearls,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (goldCoins != null) 'gold_coins': goldCoins,
      if (pearls != null) 'pearls': pearls,
    });
  }

  PlayerStateTableCompanion copyWith(
      {Value<int>? id, Value<int>? goldCoins, Value<int>? pearls}) {
    return PlayerStateTableCompanion(
      id: id ?? this.id,
      goldCoins: goldCoins ?? this.goldCoins,
      pearls: pearls ?? this.pearls,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (goldCoins.present) {
      map['gold_coins'] = Variable<int>(goldCoins.value);
    }
    if (pearls.present) {
      map['pearls'] = Variable<int>(pearls.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PlayerStateTableCompanion(')
          ..write('id: $id, ')
          ..write('goldCoins: $goldCoins, ')
          ..write('pearls: $pearls')
          ..write(')'))
        .toString();
  }
}

class $OwnedDecorationsTableTable extends OwnedDecorationsTable
    with TableInfo<$OwnedDecorationsTableTable, OwnedDecorationsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OwnedDecorationsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _decorationIdMeta =
      const VerificationMeta('decorationId');
  @override
  late final GeneratedColumn<String> decorationId = GeneratedColumn<String>(
      'decoration_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [decorationId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'owned_decorations';
  @override
  VerificationContext validateIntegrity(
      Insertable<OwnedDecorationsTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('decoration_id')) {
      context.handle(
          _decorationIdMeta,
          decorationId.isAcceptableOrUnknown(
              data['decoration_id']!, _decorationIdMeta));
    } else if (isInserting) {
      context.missing(_decorationIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {decorationId};
  @override
  OwnedDecorationsTableData map(Map<String, dynamic> data,
      {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OwnedDecorationsTableData(
      decorationId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}decoration_id'])!,
    );
  }

  @override
  $OwnedDecorationsTableTable createAlias(String alias) {
    return $OwnedDecorationsTableTable(attachedDatabase, alias);
  }
}

class OwnedDecorationsTableData extends DataClass
    implements Insertable<OwnedDecorationsTableData> {
  final String decorationId;
  const OwnedDecorationsTableData({required this.decorationId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['decoration_id'] = Variable<String>(decorationId);
    return map;
  }

  OwnedDecorationsTableCompanion toCompanion(bool nullToAbsent) {
    return OwnedDecorationsTableCompanion(
      decorationId: Value(decorationId),
    );
  }

  factory OwnedDecorationsTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OwnedDecorationsTableData(
      decorationId: serializer.fromJson<String>(json['decorationId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'decorationId': serializer.toJson<String>(decorationId),
    };
  }

  OwnedDecorationsTableData copyWith({String? decorationId}) =>
      OwnedDecorationsTableData(
        decorationId: decorationId ?? this.decorationId,
      );
  OwnedDecorationsTableData copyWithCompanion(
      OwnedDecorationsTableCompanion data) {
    return OwnedDecorationsTableData(
      decorationId: data.decorationId.present
          ? data.decorationId.value
          : this.decorationId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OwnedDecorationsTableData(')
          ..write('decorationId: $decorationId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => decorationId.hashCode;
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OwnedDecorationsTableData &&
          other.decorationId == this.decorationId);
}

class OwnedDecorationsTableCompanion
    extends UpdateCompanion<OwnedDecorationsTableData> {
  final Value<String> decorationId;
  final Value<int> rowid;
  const OwnedDecorationsTableCompanion({
    this.decorationId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  OwnedDecorationsTableCompanion.insert({
    required String decorationId,
    this.rowid = const Value.absent(),
  }) : decorationId = Value(decorationId);
  static Insertable<OwnedDecorationsTableData> custom({
    Expression<String>? decorationId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (decorationId != null) 'decoration_id': decorationId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  OwnedDecorationsTableCompanion copyWith(
      {Value<String>? decorationId, Value<int>? rowid}) {
    return OwnedDecorationsTableCompanion(
      decorationId: decorationId ?? this.decorationId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (decorationId.present) {
      map['decoration_id'] = Variable<String>(decorationId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OwnedDecorationsTableCompanion(')
          ..write('decorationId: $decorationId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PlacedDecorationsTableTable extends PlacedDecorationsTable
    with TableInfo<$PlacedDecorationsTableTable, PlacedDecorationsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PlacedDecorationsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _decorationIdMeta =
      const VerificationMeta('decorationId');
  @override
  late final GeneratedColumn<String> decorationId = GeneratedColumn<String>(
      'decoration_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _xPercentMeta =
      const VerificationMeta('xPercent');
  @override
  late final GeneratedColumn<double> xPercent = GeneratedColumn<double>(
      'x_percent', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _yPercentMeta =
      const VerificationMeta('yPercent');
  @override
  late final GeneratedColumn<double> yPercent = GeneratedColumn<double>(
      'y_percent', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [decorationId, xPercent, yPercent];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'placed_decorations';
  @override
  VerificationContext validateIntegrity(
      Insertable<PlacedDecorationsTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('decoration_id')) {
      context.handle(
          _decorationIdMeta,
          decorationId.isAcceptableOrUnknown(
              data['decoration_id']!, _decorationIdMeta));
    } else if (isInserting) {
      context.missing(_decorationIdMeta);
    }
    if (data.containsKey('x_percent')) {
      context.handle(_xPercentMeta,
          xPercent.isAcceptableOrUnknown(data['x_percent']!, _xPercentMeta));
    } else if (isInserting) {
      context.missing(_xPercentMeta);
    }
    if (data.containsKey('y_percent')) {
      context.handle(_yPercentMeta,
          yPercent.isAcceptableOrUnknown(data['y_percent']!, _yPercentMeta));
    } else if (isInserting) {
      context.missing(_yPercentMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {decorationId};
  @override
  PlacedDecorationsTableData map(Map<String, dynamic> data,
      {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PlacedDecorationsTableData(
      decorationId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}decoration_id'])!,
      xPercent: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}x_percent'])!,
      yPercent: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}y_percent'])!,
    );
  }

  @override
  $PlacedDecorationsTableTable createAlias(String alias) {
    return $PlacedDecorationsTableTable(attachedDatabase, alias);
  }
}

class PlacedDecorationsTableData extends DataClass
    implements Insertable<PlacedDecorationsTableData> {
  final String decorationId;
  final double xPercent;
  final double yPercent;
  const PlacedDecorationsTableData(
      {required this.decorationId,
      required this.xPercent,
      required this.yPercent});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['decoration_id'] = Variable<String>(decorationId);
    map['x_percent'] = Variable<double>(xPercent);
    map['y_percent'] = Variable<double>(yPercent);
    return map;
  }

  PlacedDecorationsTableCompanion toCompanion(bool nullToAbsent) {
    return PlacedDecorationsTableCompanion(
      decorationId: Value(decorationId),
      xPercent: Value(xPercent),
      yPercent: Value(yPercent),
    );
  }

  factory PlacedDecorationsTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PlacedDecorationsTableData(
      decorationId: serializer.fromJson<String>(json['decorationId']),
      xPercent: serializer.fromJson<double>(json['xPercent']),
      yPercent: serializer.fromJson<double>(json['yPercent']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'decorationId': serializer.toJson<String>(decorationId),
      'xPercent': serializer.toJson<double>(xPercent),
      'yPercent': serializer.toJson<double>(yPercent),
    };
  }

  PlacedDecorationsTableData copyWith(
          {String? decorationId, double? xPercent, double? yPercent}) =>
      PlacedDecorationsTableData(
        decorationId: decorationId ?? this.decorationId,
        xPercent: xPercent ?? this.xPercent,
        yPercent: yPercent ?? this.yPercent,
      );
  PlacedDecorationsTableData copyWithCompanion(
      PlacedDecorationsTableCompanion data) {
    return PlacedDecorationsTableData(
      decorationId: data.decorationId.present
          ? data.decorationId.value
          : this.decorationId,
      xPercent: data.xPercent.present ? data.xPercent.value : this.xPercent,
      yPercent: data.yPercent.present ? data.yPercent.value : this.yPercent,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PlacedDecorationsTableData(')
          ..write('decorationId: $decorationId, ')
          ..write('xPercent: $xPercent, ')
          ..write('yPercent: $yPercent')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(decorationId, xPercent, yPercent);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PlacedDecorationsTableData &&
          other.decorationId == this.decorationId &&
          other.xPercent == this.xPercent &&
          other.yPercent == this.yPercent);
}

class PlacedDecorationsTableCompanion
    extends UpdateCompanion<PlacedDecorationsTableData> {
  final Value<String> decorationId;
  final Value<double> xPercent;
  final Value<double> yPercent;
  final Value<int> rowid;
  const PlacedDecorationsTableCompanion({
    this.decorationId = const Value.absent(),
    this.xPercent = const Value.absent(),
    this.yPercent = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PlacedDecorationsTableCompanion.insert({
    required String decorationId,
    required double xPercent,
    required double yPercent,
    this.rowid = const Value.absent(),
  })  : decorationId = Value(decorationId),
        xPercent = Value(xPercent),
        yPercent = Value(yPercent);
  static Insertable<PlacedDecorationsTableData> custom({
    Expression<String>? decorationId,
    Expression<double>? xPercent,
    Expression<double>? yPercent,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (decorationId != null) 'decoration_id': decorationId,
      if (xPercent != null) 'x_percent': xPercent,
      if (yPercent != null) 'y_percent': yPercent,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PlacedDecorationsTableCompanion copyWith(
      {Value<String>? decorationId,
      Value<double>? xPercent,
      Value<double>? yPercent,
      Value<int>? rowid}) {
    return PlacedDecorationsTableCompanion(
      decorationId: decorationId ?? this.decorationId,
      xPercent: xPercent ?? this.xPercent,
      yPercent: yPercent ?? this.yPercent,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (decorationId.present) {
      map['decoration_id'] = Variable<String>(decorationId.value);
    }
    if (xPercent.present) {
      map['x_percent'] = Variable<double>(xPercent.value);
    }
    if (yPercent.present) {
      map['y_percent'] = Variable<double>(yPercent.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PlacedDecorationsTableCompanion(')
          ..write('decorationId: $decorationId, ')
          ..write('xPercent: $xPercent, ')
          ..write('yPercent: $yPercent, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $FishSightingsTableTable extends FishSightingsTable
    with TableInfo<$FishSightingsTableTable, FishSightingsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FishSightingsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _fishIdMeta = const VerificationMeta('fishId');
  @override
  late final GeneratedColumn<String> fishId = GeneratedColumn<String>(
      'fish_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _timesVisitedMeta =
      const VerificationMeta('timesVisited');
  @override
  late final GeneratedColumn<int> timesVisited = GeneratedColumn<int>(
      'times_visited', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _discoveredMeta =
      const VerificationMeta('discovered');
  @override
  late final GeneratedColumn<bool> discovered = GeneratedColumn<bool>(
      'discovered', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("discovered" IN (0, 1))'),
      defaultValue: const Constant(false));
  @override
  List<GeneratedColumn> get $columns => [fishId, timesVisited, discovered];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'fish_sightings';
  @override
  VerificationContext validateIntegrity(
      Insertable<FishSightingsTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('fish_id')) {
      context.handle(_fishIdMeta,
          fishId.isAcceptableOrUnknown(data['fish_id']!, _fishIdMeta));
    } else if (isInserting) {
      context.missing(_fishIdMeta);
    }
    if (data.containsKey('times_visited')) {
      context.handle(
          _timesVisitedMeta,
          timesVisited.isAcceptableOrUnknown(
              data['times_visited']!, _timesVisitedMeta));
    }
    if (data.containsKey('discovered')) {
      context.handle(
          _discoveredMeta,
          discovered.isAcceptableOrUnknown(
              data['discovered']!, _discoveredMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {fishId};
  @override
  FishSightingsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FishSightingsTableData(
      fishId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}fish_id'])!,
      timesVisited: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}times_visited'])!,
      discovered: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}discovered'])!,
    );
  }

  @override
  $FishSightingsTableTable createAlias(String alias) {
    return $FishSightingsTableTable(attachedDatabase, alias);
  }
}

class FishSightingsTableData extends DataClass
    implements Insertable<FishSightingsTableData> {
  final String fishId;
  final int timesVisited;
  final bool discovered;
  const FishSightingsTableData(
      {required this.fishId,
      required this.timesVisited,
      required this.discovered});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['fish_id'] = Variable<String>(fishId);
    map['times_visited'] = Variable<int>(timesVisited);
    map['discovered'] = Variable<bool>(discovered);
    return map;
  }

  FishSightingsTableCompanion toCompanion(bool nullToAbsent) {
    return FishSightingsTableCompanion(
      fishId: Value(fishId),
      timesVisited: Value(timesVisited),
      discovered: Value(discovered),
    );
  }

  factory FishSightingsTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FishSightingsTableData(
      fishId: serializer.fromJson<String>(json['fishId']),
      timesVisited: serializer.fromJson<int>(json['timesVisited']),
      discovered: serializer.fromJson<bool>(json['discovered']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'fishId': serializer.toJson<String>(fishId),
      'timesVisited': serializer.toJson<int>(timesVisited),
      'discovered': serializer.toJson<bool>(discovered),
    };
  }

  FishSightingsTableData copyWith(
          {String? fishId, int? timesVisited, bool? discovered}) =>
      FishSightingsTableData(
        fishId: fishId ?? this.fishId,
        timesVisited: timesVisited ?? this.timesVisited,
        discovered: discovered ?? this.discovered,
      );
  FishSightingsTableData copyWithCompanion(FishSightingsTableCompanion data) {
    return FishSightingsTableData(
      fishId: data.fishId.present ? data.fishId.value : this.fishId,
      timesVisited: data.timesVisited.present
          ? data.timesVisited.value
          : this.timesVisited,
      discovered:
          data.discovered.present ? data.discovered.value : this.discovered,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FishSightingsTableData(')
          ..write('fishId: $fishId, ')
          ..write('timesVisited: $timesVisited, ')
          ..write('discovered: $discovered')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(fishId, timesVisited, discovered);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FishSightingsTableData &&
          other.fishId == this.fishId &&
          other.timesVisited == this.timesVisited &&
          other.discovered == this.discovered);
}

class FishSightingsTableCompanion
    extends UpdateCompanion<FishSightingsTableData> {
  final Value<String> fishId;
  final Value<int> timesVisited;
  final Value<bool> discovered;
  final Value<int> rowid;
  const FishSightingsTableCompanion({
    this.fishId = const Value.absent(),
    this.timesVisited = const Value.absent(),
    this.discovered = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FishSightingsTableCompanion.insert({
    required String fishId,
    this.timesVisited = const Value.absent(),
    this.discovered = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : fishId = Value(fishId);
  static Insertable<FishSightingsTableData> custom({
    Expression<String>? fishId,
    Expression<int>? timesVisited,
    Expression<bool>? discovered,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (fishId != null) 'fish_id': fishId,
      if (timesVisited != null) 'times_visited': timesVisited,
      if (discovered != null) 'discovered': discovered,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FishSightingsTableCompanion copyWith(
      {Value<String>? fishId,
      Value<int>? timesVisited,
      Value<bool>? discovered,
      Value<int>? rowid}) {
    return FishSightingsTableCompanion(
      fishId: fishId ?? this.fishId,
      timesVisited: timesVisited ?? this.timesVisited,
      discovered: discovered ?? this.discovered,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (fishId.present) {
      map['fish_id'] = Variable<String>(fishId.value);
    }
    if (timesVisited.present) {
      map['times_visited'] = Variable<int>(timesVisited.value);
    }
    if (discovered.present) {
      map['discovered'] = Variable<bool>(discovered.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FishSightingsTableCompanion(')
          ..write('fishId: $fishId, ')
          ..write('timesVisited: $timesVisited, ')
          ..write('discovered: $discovered, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $PlayerStateTableTable playerStateTable =
      $PlayerStateTableTable(this);
  late final $OwnedDecorationsTableTable ownedDecorationsTable =
      $OwnedDecorationsTableTable(this);
  late final $PlacedDecorationsTableTable placedDecorationsTable =
      $PlacedDecorationsTableTable(this);
  late final $FishSightingsTableTable fishSightingsTable =
      $FishSightingsTableTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
        playerStateTable,
        ownedDecorationsTable,
        placedDecorationsTable,
        fishSightingsTable
      ];
}

typedef $$PlayerStateTableTableCreateCompanionBuilder
    = PlayerStateTableCompanion Function({
  Value<int> id,
  Value<int> goldCoins,
  Value<int> pearls,
});
typedef $$PlayerStateTableTableUpdateCompanionBuilder
    = PlayerStateTableCompanion Function({
  Value<int> id,
  Value<int> goldCoins,
  Value<int> pearls,
});

class $$PlayerStateTableTableFilterComposer
    extends Composer<_$AppDatabase, $PlayerStateTableTable> {
  $$PlayerStateTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get goldCoins => $composableBuilder(
      column: $table.goldCoins, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get pearls => $composableBuilder(
      column: $table.pearls, builder: (column) => ColumnFilters(column));
}

class $$PlayerStateTableTableOrderingComposer
    extends Composer<_$AppDatabase, $PlayerStateTableTable> {
  $$PlayerStateTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get goldCoins => $composableBuilder(
      column: $table.goldCoins, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get pearls => $composableBuilder(
      column: $table.pearls, builder: (column) => ColumnOrderings(column));
}

class $$PlayerStateTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $PlayerStateTableTable> {
  $$PlayerStateTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get goldCoins =>
      $composableBuilder(column: $table.goldCoins, builder: (column) => column);

  GeneratedColumn<int> get pearls =>
      $composableBuilder(column: $table.pearls, builder: (column) => column);
}

class $$PlayerStateTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $PlayerStateTableTable,
    PlayerStateTableData,
    $$PlayerStateTableTableFilterComposer,
    $$PlayerStateTableTableOrderingComposer,
    $$PlayerStateTableTableAnnotationComposer,
    $$PlayerStateTableTableCreateCompanionBuilder,
    $$PlayerStateTableTableUpdateCompanionBuilder,
    (
      PlayerStateTableData,
      BaseReferences<_$AppDatabase, $PlayerStateTableTable,
          PlayerStateTableData>
    ),
    PlayerStateTableData,
    PrefetchHooks Function()> {
  $$PlayerStateTableTableTableManager(
      _$AppDatabase db, $PlayerStateTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PlayerStateTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PlayerStateTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PlayerStateTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> goldCoins = const Value.absent(),
            Value<int> pearls = const Value.absent(),
          }) =>
              PlayerStateTableCompanion(
            id: id,
            goldCoins: goldCoins,
            pearls: pearls,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> goldCoins = const Value.absent(),
            Value<int> pearls = const Value.absent(),
          }) =>
              PlayerStateTableCompanion.insert(
            id: id,
            goldCoins: goldCoins,
            pearls: pearls,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$PlayerStateTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $PlayerStateTableTable,
    PlayerStateTableData,
    $$PlayerStateTableTableFilterComposer,
    $$PlayerStateTableTableOrderingComposer,
    $$PlayerStateTableTableAnnotationComposer,
    $$PlayerStateTableTableCreateCompanionBuilder,
    $$PlayerStateTableTableUpdateCompanionBuilder,
    (
      PlayerStateTableData,
      BaseReferences<_$AppDatabase, $PlayerStateTableTable,
          PlayerStateTableData>
    ),
    PlayerStateTableData,
    PrefetchHooks Function()>;
typedef $$OwnedDecorationsTableTableCreateCompanionBuilder
    = OwnedDecorationsTableCompanion Function({
  required String decorationId,
  Value<int> rowid,
});
typedef $$OwnedDecorationsTableTableUpdateCompanionBuilder
    = OwnedDecorationsTableCompanion Function({
  Value<String> decorationId,
  Value<int> rowid,
});

class $$OwnedDecorationsTableTableFilterComposer
    extends Composer<_$AppDatabase, $OwnedDecorationsTableTable> {
  $$OwnedDecorationsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get decorationId => $composableBuilder(
      column: $table.decorationId, builder: (column) => ColumnFilters(column));
}

class $$OwnedDecorationsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $OwnedDecorationsTableTable> {
  $$OwnedDecorationsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get decorationId => $composableBuilder(
      column: $table.decorationId,
      builder: (column) => ColumnOrderings(column));
}

class $$OwnedDecorationsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $OwnedDecorationsTableTable> {
  $$OwnedDecorationsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get decorationId => $composableBuilder(
      column: $table.decorationId, builder: (column) => column);
}

class $$OwnedDecorationsTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $OwnedDecorationsTableTable,
    OwnedDecorationsTableData,
    $$OwnedDecorationsTableTableFilterComposer,
    $$OwnedDecorationsTableTableOrderingComposer,
    $$OwnedDecorationsTableTableAnnotationComposer,
    $$OwnedDecorationsTableTableCreateCompanionBuilder,
    $$OwnedDecorationsTableTableUpdateCompanionBuilder,
    (
      OwnedDecorationsTableData,
      BaseReferences<_$AppDatabase, $OwnedDecorationsTableTable,
          OwnedDecorationsTableData>
    ),
    OwnedDecorationsTableData,
    PrefetchHooks Function()> {
  $$OwnedDecorationsTableTableTableManager(
      _$AppDatabase db, $OwnedDecorationsTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OwnedDecorationsTableTableFilterComposer(
                  $db: db, $table: table),
          createOrderingComposer: () =>
              $$OwnedDecorationsTableTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$OwnedDecorationsTableTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> decorationId = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              OwnedDecorationsTableCompanion(
            decorationId: decorationId,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String decorationId,
            Value<int> rowid = const Value.absent(),
          }) =>
              OwnedDecorationsTableCompanion.insert(
            decorationId: decorationId,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$OwnedDecorationsTableTableProcessedTableManager
    = ProcessedTableManager<
        _$AppDatabase,
        $OwnedDecorationsTableTable,
        OwnedDecorationsTableData,
        $$OwnedDecorationsTableTableFilterComposer,
        $$OwnedDecorationsTableTableOrderingComposer,
        $$OwnedDecorationsTableTableAnnotationComposer,
        $$OwnedDecorationsTableTableCreateCompanionBuilder,
        $$OwnedDecorationsTableTableUpdateCompanionBuilder,
        (
          OwnedDecorationsTableData,
          BaseReferences<_$AppDatabase, $OwnedDecorationsTableTable,
              OwnedDecorationsTableData>
        ),
        OwnedDecorationsTableData,
        PrefetchHooks Function()>;
typedef $$PlacedDecorationsTableTableCreateCompanionBuilder
    = PlacedDecorationsTableCompanion Function({
  required String decorationId,
  required double xPercent,
  required double yPercent,
  Value<int> rowid,
});
typedef $$PlacedDecorationsTableTableUpdateCompanionBuilder
    = PlacedDecorationsTableCompanion Function({
  Value<String> decorationId,
  Value<double> xPercent,
  Value<double> yPercent,
  Value<int> rowid,
});

class $$PlacedDecorationsTableTableFilterComposer
    extends Composer<_$AppDatabase, $PlacedDecorationsTableTable> {
  $$PlacedDecorationsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get decorationId => $composableBuilder(
      column: $table.decorationId, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get xPercent => $composableBuilder(
      column: $table.xPercent, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get yPercent => $composableBuilder(
      column: $table.yPercent, builder: (column) => ColumnFilters(column));
}

class $$PlacedDecorationsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $PlacedDecorationsTableTable> {
  $$PlacedDecorationsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get decorationId => $composableBuilder(
      column: $table.decorationId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get xPercent => $composableBuilder(
      column: $table.xPercent, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get yPercent => $composableBuilder(
      column: $table.yPercent, builder: (column) => ColumnOrderings(column));
}

class $$PlacedDecorationsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $PlacedDecorationsTableTable> {
  $$PlacedDecorationsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get decorationId => $composableBuilder(
      column: $table.decorationId, builder: (column) => column);

  GeneratedColumn<double> get xPercent =>
      $composableBuilder(column: $table.xPercent, builder: (column) => column);

  GeneratedColumn<double> get yPercent =>
      $composableBuilder(column: $table.yPercent, builder: (column) => column);
}

class $$PlacedDecorationsTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $PlacedDecorationsTableTable,
    PlacedDecorationsTableData,
    $$PlacedDecorationsTableTableFilterComposer,
    $$PlacedDecorationsTableTableOrderingComposer,
    $$PlacedDecorationsTableTableAnnotationComposer,
    $$PlacedDecorationsTableTableCreateCompanionBuilder,
    $$PlacedDecorationsTableTableUpdateCompanionBuilder,
    (
      PlacedDecorationsTableData,
      BaseReferences<_$AppDatabase, $PlacedDecorationsTableTable,
          PlacedDecorationsTableData>
    ),
    PlacedDecorationsTableData,
    PrefetchHooks Function()> {
  $$PlacedDecorationsTableTableTableManager(
      _$AppDatabase db, $PlacedDecorationsTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PlacedDecorationsTableTableFilterComposer(
                  $db: db, $table: table),
          createOrderingComposer: () =>
              $$PlacedDecorationsTableTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PlacedDecorationsTableTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> decorationId = const Value.absent(),
            Value<double> xPercent = const Value.absent(),
            Value<double> yPercent = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              PlacedDecorationsTableCompanion(
            decorationId: decorationId,
            xPercent: xPercent,
            yPercent: yPercent,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String decorationId,
            required double xPercent,
            required double yPercent,
            Value<int> rowid = const Value.absent(),
          }) =>
              PlacedDecorationsTableCompanion.insert(
            decorationId: decorationId,
            xPercent: xPercent,
            yPercent: yPercent,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$PlacedDecorationsTableTableProcessedTableManager
    = ProcessedTableManager<
        _$AppDatabase,
        $PlacedDecorationsTableTable,
        PlacedDecorationsTableData,
        $$PlacedDecorationsTableTableFilterComposer,
        $$PlacedDecorationsTableTableOrderingComposer,
        $$PlacedDecorationsTableTableAnnotationComposer,
        $$PlacedDecorationsTableTableCreateCompanionBuilder,
        $$PlacedDecorationsTableTableUpdateCompanionBuilder,
        (
          PlacedDecorationsTableData,
          BaseReferences<_$AppDatabase, $PlacedDecorationsTableTable,
              PlacedDecorationsTableData>
        ),
        PlacedDecorationsTableData,
        PrefetchHooks Function()>;
typedef $$FishSightingsTableTableCreateCompanionBuilder
    = FishSightingsTableCompanion Function({
  required String fishId,
  Value<int> timesVisited,
  Value<bool> discovered,
  Value<int> rowid,
});
typedef $$FishSightingsTableTableUpdateCompanionBuilder
    = FishSightingsTableCompanion Function({
  Value<String> fishId,
  Value<int> timesVisited,
  Value<bool> discovered,
  Value<int> rowid,
});

class $$FishSightingsTableTableFilterComposer
    extends Composer<_$AppDatabase, $FishSightingsTableTable> {
  $$FishSightingsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get fishId => $composableBuilder(
      column: $table.fishId, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get timesVisited => $composableBuilder(
      column: $table.timesVisited, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get discovered => $composableBuilder(
      column: $table.discovered, builder: (column) => ColumnFilters(column));
}

class $$FishSightingsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $FishSightingsTableTable> {
  $$FishSightingsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get fishId => $composableBuilder(
      column: $table.fishId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get timesVisited => $composableBuilder(
      column: $table.timesVisited,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get discovered => $composableBuilder(
      column: $table.discovered, builder: (column) => ColumnOrderings(column));
}

class $$FishSightingsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $FishSightingsTableTable> {
  $$FishSightingsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get fishId =>
      $composableBuilder(column: $table.fishId, builder: (column) => column);

  GeneratedColumn<int> get timesVisited => $composableBuilder(
      column: $table.timesVisited, builder: (column) => column);

  GeneratedColumn<bool> get discovered => $composableBuilder(
      column: $table.discovered, builder: (column) => column);
}

class $$FishSightingsTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $FishSightingsTableTable,
    FishSightingsTableData,
    $$FishSightingsTableTableFilterComposer,
    $$FishSightingsTableTableOrderingComposer,
    $$FishSightingsTableTableAnnotationComposer,
    $$FishSightingsTableTableCreateCompanionBuilder,
    $$FishSightingsTableTableUpdateCompanionBuilder,
    (
      FishSightingsTableData,
      BaseReferences<_$AppDatabase, $FishSightingsTableTable,
          FishSightingsTableData>
    ),
    FishSightingsTableData,
    PrefetchHooks Function()> {
  $$FishSightingsTableTableTableManager(
      _$AppDatabase db, $FishSightingsTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FishSightingsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FishSightingsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FishSightingsTableTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> fishId = const Value.absent(),
            Value<int> timesVisited = const Value.absent(),
            Value<bool> discovered = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              FishSightingsTableCompanion(
            fishId: fishId,
            timesVisited: timesVisited,
            discovered: discovered,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String fishId,
            Value<int> timesVisited = const Value.absent(),
            Value<bool> discovered = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              FishSightingsTableCompanion.insert(
            fishId: fishId,
            timesVisited: timesVisited,
            discovered: discovered,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$FishSightingsTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $FishSightingsTableTable,
    FishSightingsTableData,
    $$FishSightingsTableTableFilterComposer,
    $$FishSightingsTableTableOrderingComposer,
    $$FishSightingsTableTableAnnotationComposer,
    $$FishSightingsTableTableCreateCompanionBuilder,
    $$FishSightingsTableTableUpdateCompanionBuilder,
    (
      FishSightingsTableData,
      BaseReferences<_$AppDatabase, $FishSightingsTableTable,
          FishSightingsTableData>
    ),
    FishSightingsTableData,
    PrefetchHooks Function()>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$PlayerStateTableTableTableManager get playerStateTable =>
      $$PlayerStateTableTableTableManager(_db, _db.playerStateTable);
  $$OwnedDecorationsTableTableTableManager get ownedDecorationsTable =>
      $$OwnedDecorationsTableTableTableManager(_db, _db.ownedDecorationsTable);
  $$PlacedDecorationsTableTableTableManager get placedDecorationsTable =>
      $$PlacedDecorationsTableTableTableManager(
          _db, _db.placedDecorationsTable);
  $$FishSightingsTableTableTableManager get fishSightingsTable =>
      $$FishSightingsTableTableTableManager(_db, _db.fishSightingsTable);
}

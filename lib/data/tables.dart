import 'package:drift/drift.dart';

class PlayerStateTable extends Table {
  @override
  String get tableName => 'player_state';

  IntColumn get id => integer().autoIncrement()();
  IntColumn get goldCoins => integer().withDefault(const Constant(100))();
  IntColumn get pearls => integer().withDefault(const Constant(0))();
}

class OwnedDecorationsTable extends Table {
  @override
  String get tableName => 'owned_decorations';

  TextColumn get decorationId => text()();

  @override
  Set<Column> get primaryKey => {decorationId};
}

class PlacedDecorationsTable extends Table {
  @override
  String get tableName => 'placed_decorations';

  TextColumn get decorationId => text()();
  RealColumn get xPercent => real()();
  RealColumn get yPercent => real()();

  @override
  Set<Column> get primaryKey => {decorationId};
}

class FishSightingsTable extends Table {
  @override
  String get tableName => 'fish_sightings';

  TextColumn get fishId => text()();
  IntColumn get timesVisited => integer().withDefault(const Constant(0))();
  BoolColumn get discovered => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {fishId};
}

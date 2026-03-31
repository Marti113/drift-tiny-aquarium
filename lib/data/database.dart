import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'tables.dart';

part 'database.g.dart';

@DriftDatabase(tables: [
  PlayerStateTable,
  OwnedDecorationsTable,
  PlacedDecorationsTable,
  FishSightingsTable,
])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  AppDatabase.forTesting(QueryExecutor executor) : super(executor);

  @override
  int get schemaVersion => 1;

  Future<PlayerStateTableData> getPlayerState() async {
    final rows = await select(playerStateTable).get();
    if (rows.isEmpty) {
      final id = await into(playerStateTable)
          .insert(PlayerStateTableCompanion.insert());
      return (await select(playerStateTable)
            ..where((t) => t.id.equals(id)))
          .getSingle();
    }
    return rows.first;
  }

  Future<void> updateCoins(int amount) async {
    final state = await getPlayerState();
    await (update(playerStateTable)..where((t) => t.id.equals(state.id)))
        .write(PlayerStateTableCompanion(goldCoins: Value(amount)));
  }

  Future<void> updatePearls(int amount) async {
    final state = await getPlayerState();
    await (update(playerStateTable)..where((t) => t.id.equals(state.id)))
        .write(PlayerStateTableCompanion(pearls: Value(amount)));
  }

  Future<void> addOwnedDecoration(String id) async {
    await into(ownedDecorationsTable).insertOnConflictUpdate(
        OwnedDecorationsTableCompanion.insert(decorationId: id));
  }

  Future<List<String>> getOwnedDecorationIds() async {
    final rows = await select(ownedDecorationsTable).get();
    return rows.map((r) => r.decorationId).toList();
  }

  Future<void> placeDecoration(
      String id, double xPercent, double yPercent) async {
    await into(placedDecorationsTable).insertOnConflictUpdate(
        PlacedDecorationsTableCompanion.insert(
          decorationId: id,
          xPercent: xPercent,
          yPercent: yPercent,
        ));
  }

  Future<void> removeDecoration(String id) async {
    await (delete(placedDecorationsTable)
          ..where((t) => t.decorationId.equals(id)))
        .go();
  }

  Future<List<PlacedDecorationsTableData>> getPlacedDecorations() {
    return select(placedDecorationsTable).get();
  }

  Future<void> recordSighting(String fishId) async {
    final existing = await (select(fishSightingsTable)
          ..where((t) => t.fishId.equals(fishId)))
        .getSingleOrNull();

    if (existing == null) {
      await into(fishSightingsTable).insert(FishSightingsTableCompanion.insert(
        fishId: fishId,
        timesVisited: const Value(1),
        discovered: const Value(true),
      ));
    } else {
      await (update(fishSightingsTable)
            ..where((t) => t.fishId.equals(fishId)))
          .write(FishSightingsTableCompanion(
              timesVisited: Value(existing.timesVisited + 1)));
    }
  }

  Future<List<FishSightingsTableData>> getAllSightings() {
    return select(fishSightingsTable).get();
  }

  Future<void> resetAll() async {
    await delete(playerStateTable).go();
    await delete(ownedDecorationsTable).go();
    await delete(placedDecorationsTable).go();
    await delete(fishSightingsTable).go();
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'aqua_atsume.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}

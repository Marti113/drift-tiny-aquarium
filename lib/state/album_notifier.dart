import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/database.dart';

class AlbumNotifier extends StateNotifier<List<FishSightingsTableData>> {
  final AppDatabase _db;

  AlbumNotifier(this._db) : super([]);

  Future<void> load() async {
    state = await _db.getAllSightings();
  }

  Future<void> recordSighting(String fishId) async {
    await _db.recordSighting(fishId);
    state = await _db.getAllSightings();
  }

  bool isDiscovered(String fishId) =>
      state.any((s) => s.fishId == fishId && s.discovered);

  int timesVisited(String fishId) =>
      state
          .firstWhere((s) => s.fishId == fishId,
              orElse: () => FishSightingsTableData(
                  fishId: fishId, timesVisited: 0, discovered: false))
          .timesVisited;
}

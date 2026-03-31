import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/database.dart';
import 'game_notifier.dart';
import 'album_notifier.dart';

final databaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

final gameNotifierProvider =
    StateNotifierProvider<GameNotifier, GameState>((ref) {
  return GameNotifier(ref.watch(databaseProvider));
});

final albumNotifierProvider =
    StateNotifierProvider<AlbumNotifier, List<FishSightingsTableData>>((ref) {
  return AlbumNotifier(ref.watch(databaseProvider));
});

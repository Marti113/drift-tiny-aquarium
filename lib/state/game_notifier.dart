import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/database.dart';

class GameState {
  final int goldCoins;
  final int pearls;
  final List<String> ownedDecorationIds;
  final List<PlacedDecorationsTableData> placedDecorations;

  const GameState({
    required this.goldCoins,
    required this.pearls,
    required this.ownedDecorationIds,
    required this.placedDecorations,
  });

  GameState copyWith({
    int? goldCoins,
    int? pearls,
    List<String>? ownedDecorationIds,
    List<PlacedDecorationsTableData>? placedDecorations,
  }) =>
      GameState(
        goldCoins: goldCoins ?? this.goldCoins,
        pearls: pearls ?? this.pearls,
        ownedDecorationIds: ownedDecorationIds ?? this.ownedDecorationIds,
        placedDecorations: placedDecorations ?? this.placedDecorations,
      );
}

class GameNotifier extends StateNotifier<GameState> {
  final AppDatabase _db;

  GameNotifier(this._db)
      : super(const GameState(
          goldCoins: 0,
          pearls: 0,
          ownedDecorationIds: [],
          placedDecorations: [],
        ));

  Future<void> load() async {
    final playerState = await _db.getPlayerState();
    final owned = await _db.getOwnedDecorationIds();
    final placed = await _db.getPlacedDecorations();
    state = GameState(
      goldCoins: playerState.goldCoins,
      pearls: playerState.pearls,
      ownedDecorationIds: owned,
      placedDecorations: placed,
    );
  }

  Future<void> addCoins(int amount) async {
    final newBalance = state.goldCoins + amount;
    await _db.updateCoins(newBalance);
    state = state.copyWith(goldCoins: newBalance);
  }

  Future<bool> spendCoins(int amount) async {
    if (state.goldCoins < amount) return false;
    final newBalance = state.goldCoins - amount;
    await _db.updateCoins(newBalance);
    state = state.copyWith(goldCoins: newBalance);
    return true;
  }

  Future<void> addPearls(int amount) async {
    final newBalance = state.pearls + amount;
    await _db.updatePearls(newBalance);
    state = state.copyWith(pearls: newBalance);
  }

  Future<bool> spendPearls(int amount) async {
    if (state.pearls < amount) return false;
    final newBalance = state.pearls - amount;
    await _db.updatePearls(newBalance);
    state = state.copyWith(pearls: newBalance);
    return true;
  }

  Future<bool> convertCoinsToPearls(int pearlAmount) async {
    final cost = pearlAmount * 100;
    if (state.goldCoins < cost) return false;
    final newCoins = state.goldCoins - cost;
    final newPearls = state.pearls + pearlAmount;
    await _db.updateCoinsAndPearls(newCoins, newPearls);
    state = state.copyWith(goldCoins: newCoins, pearls: newPearls);
    return true;
  }

  Future<void> addOwnedDecoration(String id) async {
    if (state.ownedDecorationIds.contains(id)) return;
    await _db.addOwnedDecoration(id);
    state = state.copyWith(
        ownedDecorationIds: [...state.ownedDecorationIds, id]);
  }

  Future<void> placeDecoration(
      String id, double xPercent, double yPercent) async {
    await _db.placeDecoration(id, xPercent, yPercent);
    final placed = await _db.getPlacedDecorations();
    state = state.copyWith(placedDecorations: placed);
  }

  Future<void> removeDecoration(String id) async {
    await _db.removeDecoration(id);
    final placed = await _db.getPlacedDecorations();
    state = state.copyWith(placedDecorations: placed);
  }

  Future<void> resetAll() async {
    await _db.resetAll();
    await load();
  }
}

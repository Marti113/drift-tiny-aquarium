import 'dart:math';
import 'package:flame/game.dart';
import '../data/static/decoration_data.dart';
import '../data/database.dart';
import 'components/fish_component.dart';
import 'components/decoration_component.dart';
import 'services/fish_attraction_service.dart';

class AquariumGame extends FlameGame {
  final AppDatabase db;
  final void Function(String fishId, int coins) onCoinDrop;
  final void Function(String fishId) onFishTapped;
  final void Function(String decorationId) onDecorationTapped;

  final FishAttractionService _attractionService = FishAttractionService();
  final Map<String, FishComponent> _activeFish = {};
  final Map<String, DecorationComponent> _activeDecorations = {};
  final Random _random = Random();

  static const double _spawnInterval = 10.0;
  static const int _maxFish = 5;
  double _spawnTimer = 0;

  AquariumGame({
    required this.db,
    required this.onCoinDrop,
    required this.onFishTapped,
    required this.onDecorationTapped,
  });

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    await _loadPlacedDecorations();
  }

  Future<void> _loadPlacedDecorations() async {
    final placed = await db.getPlacedDecorations();
    for (final p in placed) {
      final matches = allDecorations.where((d) => d.id == p.decorationId);
      if (matches.isEmpty) continue; // skip stale/unknown decoration IDs
      _spawnDecoration(matches.first, p.xPercent, p.yPercent);
    }
  }

  void _spawnDecoration(
      DecorationItem item, double xPercent, double yPercent) {
    final component = DecorationComponent(
      decoration: item,
      onTapped: onDecorationTapped,
      position: Vector2(size.x * xPercent, size.y * yPercent),
    );
    _activeDecorations[item.id] = component;
    add(component);
  }

  void addDecoration(DecorationItem item, double xPercent, double yPercent) {
    if (_activeDecorations.containsKey(item.id)) return;
    _spawnDecoration(item, xPercent, yPercent);
  }

  void removeDecoration(String id) {
    final component = _activeDecorations.remove(id);
    if (component != null) remove(component);
  }

  List<String> get _placedDecorationIds => _activeDecorations.keys.toList();

  @override
  void update(double dt) {
    super.update(dt);
    _spawnTimer += dt;
    if (_spawnTimer >= _spawnInterval) {
      _spawnTimer = 0;
      _trySpawnFish();
    }
  }

  void _trySpawnFish() {
    if (_activeFish.length >= _maxFish) return;
    final attractable =
        _attractionService.getAttractableFish(_placedDecorationIds);
    final toSpawn = _attractionService.pickFishToSpawn(attractable);
    if (toSpawn == null) return;
    if (_activeFish.containsKey(toSpawn.id)) return;

    final fish = FishComponent(
      species: toSpawn,
      onCoinDrop: onCoinDrop,
      onTapped: onFishTapped,
    );
    _activeFish[toSpawn.id] = fish;
    add(fish);

    // Schedule fish departure after 30–60 seconds
    final stayDuration = 30 + _random.nextInt(31);
    Future.delayed(Duration(seconds: stayDuration), () {
      if (_activeFish.containsKey(toSpawn.id)) {
        _activeFish.remove(toSpawn.id);
        remove(fish);
      }
    });
  }
}

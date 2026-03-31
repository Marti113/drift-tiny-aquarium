import 'dart:math';
import 'package:flame/components.dart';
import 'package:flame/events.dart';
import '../../data/static/fish_data.dart';

class FishComponent extends SpriteComponent
    with HasGameRef, TapCallbacks {
  final FishSpecies species;
  final void Function(String fishId, int coins) onCoinDrop;
  final void Function(String fishId) onTapped;

  static const double _speed = 40.0;
  static const double _coinDropInterval = 20.0; // seconds

  bool _movingRight = true;
  double _coinTimer = 0;
  final Random _random = Random();

  FishComponent({
    required this.species,
    required this.onCoinDrop,
    required this.onTapped,
  }) : super(size: Vector2(48, 32));

  @override
  Future<void> onLoad() async {
    // Use placeholder sprite until real assets are added
    sprite = await gameRef.loadSprite('fish/placeholder.png');
    // Random starting position
    position = Vector2(
      _random.nextDouble() * (gameRef.size.x - size.x),
      _random.nextDouble() * (gameRef.size.y - size.y),
    );
    _movingRight = _random.nextBool();
  }

  @override
  void update(double dt) {
    super.update(dt);
    _swim(dt);
    _tickCoinDrop(dt);
  }

  void _swim(double dt) {
    final dx = _speed * dt * (_movingRight ? 1 : -1);
    position.x += dx;

    if (position.x >= gameRef.size.x - size.x) {
      position.x = gameRef.size.x - size.x;
      _movingRight = false;
      scale.x = -1;
    } else if (position.x <= 0) {
      position.x = 0;
      _movingRight = true;
      scale.x = 1;
    }
  }

  void _tickCoinDrop(double dt) {
    _coinTimer += dt;
    if (_coinTimer >= _coinDropInterval) {
      _coinTimer = 0;
      final coins = species.coinDropMin +
          _random.nextInt(species.coinDropMax - species.coinDropMin + 1);
      onCoinDrop(species.id, coins);
    }
  }

  @override
  void onTapDown(TapDownEvent event) {
    onTapped(species.id);
  }
}

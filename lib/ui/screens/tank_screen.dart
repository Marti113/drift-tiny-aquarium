import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../game/aquarium_game.dart';
import '../../state/providers.dart';
import '../../data/static/fish_data.dart';

class TankScreen extends ConsumerStatefulWidget {
  const TankScreen({super.key});

  @override
  ConsumerState<TankScreen> createState() => _TankScreenState();
}

class _TankScreenState extends ConsumerState<TankScreen> {
  late AquariumGame _game;

  @override
  void initState() {
    super.initState();
    _game = AquariumGame(
      db: ref.read(databaseProvider),
      onCoinDrop: (fishId, coins) {
        ref.read(gameNotifierProvider.notifier).addCoins(coins);
        ref.read(albumNotifierProvider.notifier).recordSighting(fishId);
      },
      onFishTapped: (fishId) {
        final fish = allFish.firstWhere((f) => f.id == fishId,
            orElse: () => allFish.first);
        _showFishDialog(fish);
      },
      onDecorationTapped: (decorationId) {
        _showRemoveDialog(decorationId);
      },
    );
  }

  void _showFishDialog(FishSpecies fish) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(fish.name),
        content: Text(fish.funFact),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('OK')),
        ],
      ),
    );
  }

  void _showRemoveDialog(String decorationId) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Remove decoration?'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel')),
          TextButton(
            onPressed: () {
              ref
                  .read(gameNotifierProvider.notifier)
                  .removeDecoration(decorationId);
              _game.removeDecoration(decorationId);
              Navigator.pop(context);
            },
            child: const Text('Remove'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GameWidget(game: _game);
  }
}

import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../game/aquarium_game.dart';
import '../../state/providers.dart';
import '../../data/static/fish_data.dart';
import '../../data/static/decoration_data.dart';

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
    final state = ref.watch(gameNotifierProvider);
    return Stack(
      children: [
        GameWidget(game: _game),
        Positioned(
          bottom: 16,
          right: 16,
          child: FloatingActionButton(
            onPressed: () => _showInventorySheet(context, state.ownedDecorationIds,
                state.placedDecorations.map((p) => p.decorationId).toList()),
            child: const Icon(Icons.add),
          ),
        ),
      ],
    );
  }

  void _showInventorySheet(BuildContext context, List<String> ownedIds,
      List<String> placedIds) {
    final unplaced = ownedIds.where((id) => !placedIds.contains(id)).toList();
    if (unplaced.isEmpty) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('No decorations to place!')));
      return;
    }
    showModalBottomSheet(
      context: context,
      builder: (_) => ListView(
        shrinkWrap: true,
        children: unplaced.map((id) {
          final deco = allDecorations.firstWhere((d) => d.id == id);
          return ListTile(
            leading: Image.asset(deco.imageAsset, width: 32, height: 32,
                errorBuilder: (_, __, ___) =>
                    const Icon(Icons.water_outlined)),
            title: Text(deco.name),
            onTap: () {
              Navigator.pop(context);
              _placeDecoration(deco);
            },
          );
        }).toList(),
      ),
    );
  }

  Future<void> _placeDecoration(DecorationItem deco) async {
    // Place at random position in the lower half of the tank
    final x = 0.1 + (0.8 * (DateTime.now().millisecondsSinceEpoch % 100) / 100);
    const y = 0.7;
    await ref.read(gameNotifierProvider.notifier).placeDecoration(deco.id, x, y);
    _game.addDecoration(deco, x, y);
  }
}

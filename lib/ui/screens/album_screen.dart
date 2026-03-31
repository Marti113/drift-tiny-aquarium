import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/static/fish_data.dart';
import '../../state/providers.dart';
import '../widgets/fish_album_card.dart';

class AlbumScreen extends ConsumerWidget {
  const AlbumScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watch state list — rebuilds when sightings change
    final sightings = ref.watch(albumNotifierProvider);
    final albumNotifier = ref.read(albumNotifierProvider.notifier);

    final discoveredCount =
        sightings.where((s) => s.discovered).length;

    return Scaffold(
      appBar: AppBar(
        title: Text('Album ($discoveredCount / ${allFish.length})'),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(12),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          childAspectRatio: 0.8,
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
        ),
        itemCount: allFish.length,
        itemBuilder: (_, i) {
          final fish = allFish[i];
          return FishAlbumCard(
            species: fish,
            isDiscovered: albumNotifier.isDiscovered(fish.id),
            timesVisited: albumNotifier.timesVisited(fish.id),
          );
        },
      ),
    );
  }
}

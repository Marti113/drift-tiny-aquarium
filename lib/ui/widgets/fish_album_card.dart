import 'package:flutter/material.dart';
import '../../data/static/fish_data.dart';

class FishAlbumCard extends StatelessWidget {
  final FishSpecies species;
  final bool isDiscovered;
  final int timesVisited;

  const FishAlbumCard({
    super.key,
    required this.species,
    required this.isDiscovered,
    required this.timesVisited,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isDiscovered ? () => _showDetail(context) : null,
      child: Card(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (isDiscovered)
              Image.asset(species.spriteAsset, width: 48, height: 48,
                  errorBuilder: (_, __, ___) =>
                      const Icon(Icons.set_meal, size: 48))
            else
              const Icon(Icons.help_outline, size: 48, color: Colors.grey),
            const SizedBox(height: 6),
            Text(
              isDiscovered ? species.name : '???',
              style: TextStyle(
                fontSize: 12,
                color: isDiscovered ? null : Colors.grey,
              ),
              textAlign: TextAlign.center,
            ),
            if (isDiscovered)
              Text('Visited: $timesVisited',
                  style: const TextStyle(fontSize: 10, color: Colors.grey)),
          ],
        ),
      ),
    );
  }

  void _showDetail(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(species.name),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(species.funFact),
            const SizedBox(height: 8),
            Text('Times visited: $timesVisited',
                style: const TextStyle(color: Colors.grey)),
          ],
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Close')),
        ],
      ),
    );
  }
}

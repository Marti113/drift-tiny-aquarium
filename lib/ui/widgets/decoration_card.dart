import 'package:flutter/material.dart';
import '../../data/static/decoration_data.dart';

class DecorationCard extends StatelessWidget {
  final DecorationItem decoration;
  final bool isOwned;
  final VoidCallback onBuy;

  const DecorationCard({
    super.key,
    required this.decoration,
    required this.isOwned,
    required this.onBuy,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(decoration.imageAsset, width: 48, height: 48,
              errorBuilder: (_, __, ___) =>
                  const Icon(Icons.water_outlined, size: 48)),
          const SizedBox(height: 8),
          Text(decoration.name,
              style: const TextStyle(fontSize: 12),
              textAlign: TextAlign.center),
          const SizedBox(height: 4),
          if (isOwned)
            const Chip(label: Text('Owned', style: TextStyle(fontSize: 11)))
          else
            ElevatedButton(
              onPressed: onBuy,
              child: Text(
                decoration.isPremium
                    ? '🫧 ${decoration.pearlPrice}'
                    : '🪙 ${decoration.goldCoinPrice}',
                style: const TextStyle(fontSize: 12),
              ),
            ),
        ],
      ),
    );
  }
}

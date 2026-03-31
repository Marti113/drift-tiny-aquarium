import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../state/providers.dart';

class CurrencyBar extends ConsumerWidget {
  const CurrencyBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(gameNotifierProvider);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text('🪙', style: TextStyle(fontSize: 16)),
        const SizedBox(width: 4),
        Text('${state.goldCoins}',
            style: const TextStyle(color: Colors.amber, fontSize: 14)),
        const SizedBox(width: 12),
        const Text('🫧', style: TextStyle(fontSize: 16)),
        const SizedBox(width: 4),
        Text('${state.pearls}',
            style: const TextStyle(color: Colors.cyanAccent, fontSize: 14)),
      ],
    );
  }
}

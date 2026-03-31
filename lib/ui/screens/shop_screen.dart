import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/static/decoration_data.dart';
import '../../state/providers.dart';
import '../widgets/decoration_card.dart';

class ShopScreen extends ConsumerWidget {
  const ShopScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(gameNotifierProvider);

    final standardDecos = allDecorations.where((d) => !d.isPremium).toList();
    final premiumDecos = allDecorations.where((d) => d.isPremium).toList();

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Shop'),
          bottom: const TabBar(
            tabs: [
              Tab(text: '🪙 Standard'),
              Tab(text: '🫧 Premium'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _DecorationGrid(
              decorations: standardDecos,
              ownedIds: state.ownedDecorationIds,
              onBuy: (deco) => _buyDecoration(context, ref, deco),
            ),
            _DecorationGrid(
              decorations: premiumDecos,
              ownedIds: state.ownedDecorationIds,
              onBuy: (deco) => _buyDecoration(context, ref, deco),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _buyDecoration(
      BuildContext context, WidgetRef ref, DecorationItem deco) async {
    if (ref.read(gameNotifierProvider).ownedDecorationIds.contains(deco.id)) {
      return;
    }
    final notifier = ref.read(gameNotifierProvider.notifier);
    final bool success;
    if (deco.isPremium) {
      success = await notifier.spendPearls(deco.pearlPrice);
    } else {
      success = await notifier.spendCoins(deco.goldCoinPrice);
    }

    if (success) {
      await notifier.addOwnedDecoration(deco.id);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('${deco.name} added to inventory!')));
      }
    } else {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Not enough currency!')));
      }
    }
  }
}

class _DecorationGrid extends StatelessWidget {
  final List<DecorationItem> decorations;
  final List<String> ownedIds;
  final void Function(DecorationItem) onBuy;

  const _DecorationGrid({
    required this.decorations,
    required this.ownedIds,
    required this.onBuy,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(12),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.85,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
      ),
      itemCount: decorations.length,
      itemBuilder: (_, i) {
        final deco = decorations[i];
        return DecorationCard(
          decoration: deco,
          isOwned: ownedIds.contains(deco.id),
          onBuy: () => onBuy(deco),
        );
      },
    );
  }
}

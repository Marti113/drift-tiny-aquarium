import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../services/ads_service.dart';
import '../../state/providers.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  final AdsService _adsService = AdsService();

  @override
  void initState() {
    super.initState();
    _adsService.initialize();
  }

  @override
  void dispose() {
    _adsService.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(gameNotifierProvider);
    final maxPearls = state.goldCoins ~/ 100;

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        children: [
          // Coin → Pearl conversion
          ListTile(
            title: const Text('Convert Coins to Pearls'),
            subtitle: Text(
                '100 🪙 = 1 🫧  |  You have ${state.goldCoins} coins ($maxPearls available)'),
            trailing: ElevatedButton(
              onPressed: maxPearls > 0
                  ? () => _showConvertDialog(context, maxPearls)
                  : null,
              child: const Text('Convert'),
            ),
          ),
          const Divider(),
          ListTile(
            title: const Text('Watch Ad for Pearls'),
            subtitle: const Text('Watch a short ad to earn 2 🫧'),
            trailing: ElevatedButton(
              onPressed: () async {
                final messenger = ScaffoldMessenger.of(context);
                await _adsService.showAd(
                  onRewarded: (pearls) async {
                    await ref
                        .read(gameNotifierProvider.notifier)
                        .addPearls(pearls);
                    if (mounted) {
                      messenger.showSnackBar(
                        SnackBar(content: Text('You earned $pearls 🫧!')),
                      );
                    }
                  },
                );
              },
              child: const Text('Watch Ad'),
            ),
          ),
          const Divider(),
          // Reset save
          ListTile(
            title: const Text('Reset Save Data'),
            subtitle: const Text('Deletes all progress. Cannot be undone.'),
            trailing: ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              onPressed: () => _showResetDialog(context),
              child: const Text('Reset'),
            ),
          ),
          const Divider(),
          // Credits
          const ListTile(
            title: Text('Credits'),
            subtitle: Text(
                'Built with Flutter + Flame, Art: AI-generated (v1)'),
          ),
        ],
      ),
    );
  }

  void _showConvertDialog(BuildContext context, int maxPearls) {
    int amount = 1;
    showDialog(
      context: context,
      builder: (_) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: const Text('Convert to Pearls'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Convert $amount pearl(s) for ${amount * 100} coins'),
              Slider(
                value: amount.toDouble(),
                min: 1,
                max: maxPearls.toDouble().clamp(1.0, 20.0),
                divisions: (maxPearls - 1).clamp(1, 19),
                onChanged: (v) =>
                    setDialogState(() => amount = v.round()),
              ),
            ],
          ),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: const Text('Cancel')),
            TextButton(
              onPressed: () async {
                await ref
                    .read(gameNotifierProvider.notifier)
                    .convertCoinsToPearls(amount);
                if (ctx.mounted) Navigator.pop(ctx);
              },
              child: const Text('Confirm'),
            ),
          ],
        ),
      ),
    );
  }

  void _showResetDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Reset all data?'),
        content: const Text(
            'This will delete all your fish, coins, and decorations.'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel')),
          TextButton(
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            onPressed: () async {
              await ref.read(gameNotifierProvider.notifier).resetAll();
              await ref.read(albumNotifierProvider.notifier).load();
              if (context.mounted) Navigator.pop(context);
            },
            child: const Text('Reset'),
          ),
        ],
      ),
    );
  }
}

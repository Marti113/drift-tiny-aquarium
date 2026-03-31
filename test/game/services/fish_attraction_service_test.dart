import 'package:flutter_test/flutter_test.dart';
import 'package:aquarium_app/game/services/fish_attraction_service.dart';
import 'package:aquarium_app/data/static/fish_data.dart';

void main() {
  late FishAttractionService service;

  setUp(() => service = FishAttractionService());

  group('getAttractableFish', () {
    test('returns empty list when no decorations placed', () {
      expect(service.getAttractableFish([]), isEmpty);
    });

    test('returns clownfish when coral is placed', () {
      final fish = service.getAttractableFish(['coral']);
      expect(fish.map((f) => f.id), contains('clownfish'));
    });

    test('does not return premium fish from standard decorations', () {
      final fish = service.getAttractableFish(['coral', 'rock', 'plant']);
      expect(fish.where((f) => f.isPremium), isEmpty);
    });

    test('returns premium fish when pearl decoration is placed', () {
      final fish = service.getAttractableFish(['glowing_lamp']);
      expect(fish.map((f) => f.id), contains('jellyfish'));
    });
  });

  group('pickFishToSpawn', () {
    test('returns null for empty list', () {
      expect(service.pickFishToSpawn([]), isNull);
    });

    test('returns a fish from the attractable list', () {
      final attractable = allFish.take(3).toList();
      final picked = service.pickFishToSpawn(attractable);
      expect(attractable, contains(picked));
    });

    test('higher visitChance fish are picked more often', () {
      final highChance = FishSpecies(
        id: 'common', name: 'Common', funFact: '', spriteAsset: '',
        attractedBy: [], coinDropMin: 1, coinDropMax: 1, visitChance: 0.99,
      );
      final lowChance = FishSpecies(
        id: 'rare', name: 'Rare', funFact: '', spriteAsset: '',
        attractedBy: [], coinDropMin: 1, coinDropMax: 1, visitChance: 0.01,
      );
      int commonCount = 0;
      for (int i = 0; i < 1000; i++) {
        final picked = service.pickFishToSpawn([highChance, lowChance]);
        if (picked?.id == 'common') commonCount++;
      }
      expect(commonCount, greaterThan(900));
    });
  });
}

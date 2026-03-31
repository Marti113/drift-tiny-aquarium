import 'dart:math';
import '../../data/static/fish_data.dart';

class FishAttractionService {
  final Random _random;

  FishAttractionService({Random? random}) : _random = random ?? Random();

  /// Returns all fish species that can appear given the placed decoration IDs.
  List<FishSpecies> getAttractableFish(List<String> placedDecorationIds) {
    if (placedDecorationIds.isEmpty) return [];

    return allFish.where((fish) {
      return fish.attractedBy
          .any((dId) => placedDecorationIds.contains(dId));
    }).toList();
  }

  /// Picks one fish to spawn using weighted random selection by visitChance.
  /// Returns null if the list is empty.
  FishSpecies? pickFishToSpawn(List<FishSpecies> attractable) {
    if (attractable.isEmpty) return null;

    final total =
        attractable.fold(0.0, (sum, fish) => sum + fish.visitChance);
    double roll = _random.nextDouble() * total;

    for (final fish in attractable) {
      roll -= fish.visitChance;
      if (roll <= 0) return fish;
    }
    return attractable.last;
  }
}

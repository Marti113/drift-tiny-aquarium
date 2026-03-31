import 'package:flutter_test/flutter_test.dart';
import 'package:aquarium_app/data/static/fish_data.dart';
import 'package:aquarium_app/data/static/decoration_data.dart';

void main() {
  group('FishSpecies', () {
    test('allFish has between 15 and 20 species', () {
      expect(allFish.length, inInclusiveRange(15, 20));
    });

    test('all fish have unique ids', () {
      final ids = allFish.map((f) => f.id).toSet();
      expect(ids.length, equals(allFish.length));
    });

    test('all fish attractedBy references exist in decoration ids', () {
      final decorationIds = allDecorations.map((d) => d.id).toSet();
      for (final fish in allFish) {
        expect(fish.attractedBy, isNotEmpty,
            reason: '${fish.id} must be attracted by at least one decoration');
        for (final decoId in fish.attractedBy) {
          expect(decorationIds, contains(decoId),
              reason: '${fish.id}.attractedBy contains unknown decoration id "$decoId"');
        }
      }
    });

    test('coinDropMax >= coinDropMin', () {
      for (final fish in allFish) {
        expect(fish.coinDropMax, greaterThanOrEqualTo(fish.coinDropMin));
      }
    });
  });
}

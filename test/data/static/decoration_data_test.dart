import 'package:flutter_test/flutter_test.dart';
import 'package:aquarium_app/data/static/decoration_data.dart';

void main() {
  group('DecorationItem', () {
    test('all decorations have unique ids', () {
      final ids = allDecorations.map((d) => d.id).toSet();
      expect(ids.length, equals(allDecorations.length));
    });

    test('premium decorations have pearl price > 0', () {
      for (final d in allDecorations.where((d) => d.isPremium)) {
        expect(d.pearlPrice, greaterThan(0),
            reason: '${d.id} is premium but has no pearl price');
      }
    });

    test('standard decorations have coin price > 0', () {
      for (final d in allDecorations.where((d) => !d.isPremium)) {
        expect(d.goldCoinPrice, greaterThan(0),
            reason: '${d.id} is standard but has no coin price');
      }
    });
  });
}

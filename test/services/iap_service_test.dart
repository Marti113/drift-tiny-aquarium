import 'package:flutter_test/flutter_test.dart';
import 'package:aquarium_app/services/iap_service.dart';

void main() {
  group('IapService', () {
    test('pearlPacks defines three product IDs', () {
      expect(IapService.pearlPacks.length, equals(3));
    });

    test('each pack has a positive pearl amount', () {
      for (final pack in IapService.pearlPacks) {
        expect(pack.pearlAmount, greaterThan(0));
      }
    });

    test('product IDs are non-empty strings', () {
      for (final pack in IapService.pearlPacks) {
        expect(pack.productId, isNotEmpty);
      }
    });
  });
}

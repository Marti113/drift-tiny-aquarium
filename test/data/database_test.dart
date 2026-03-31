import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:aquarium_app/data/database.dart';

AppDatabase openTestDb() =>
    AppDatabase.forTesting(NativeDatabase.memory());

void main() {
  late AppDatabase db;

  setUp(() => db = openTestDb());
  tearDown(() => db.close());

  group('PlayerState', () {
    test('initial state has 100 gold coins and 0 pearls', () async {
      final state = await db.getPlayerState();
      expect(state.goldCoins, equals(100));
      expect(state.pearls, equals(0));
    });

    test('updateCoins persists new balance', () async {
      await db.updateCoins(250);
      final state = await db.getPlayerState();
      expect(state.goldCoins, equals(250));
    });

    test('updatePearls persists new balance', () async {
      await db.updatePearls(10);
      final state = await db.getPlayerState();
      expect(state.pearls, equals(10));
    });
  });

  group('OwnedDecorations', () {
    test('can add and retrieve owned decoration', () async {
      await db.addOwnedDecoration('coral');
      final owned = await db.getOwnedDecorationIds();
      expect(owned, contains('coral'));
    });
  });

  group('PlacedDecorations', () {
    test('can place and retrieve a decoration', () async {
      await db.placeDecoration('coral', 0.3, 0.6);
      final placed = await db.getPlacedDecorations();
      expect(placed.length, equals(1));
      expect(placed.first.decorationId, equals('coral'));
    });

    test('can remove a placed decoration', () async {
      await db.placeDecoration('rock', 0.5, 0.5);
      await db.removeDecoration('rock');
      final placed = await db.getPlacedDecorations();
      expect(placed, isEmpty);
    });
  });

  group('FishSightings', () {
    test('recording a sighting marks fish as discovered', () async {
      await db.recordSighting('clownfish');
      final sightings = await db.getAllSightings();
      final clownfish = sightings.firstWhere((s) => s.fishId == 'clownfish');
      expect(clownfish.discovered, isTrue);
      expect(clownfish.timesVisited, equals(1));
    });

    test('multiple sightings increment count', () async {
      await db.recordSighting('clownfish');
      await db.recordSighting('clownfish');
      final sightings = await db.getAllSightings();
      final clownfish = sightings.firstWhere((s) => s.fishId == 'clownfish');
      expect(clownfish.timesVisited, equals(2));
    });
  });
}

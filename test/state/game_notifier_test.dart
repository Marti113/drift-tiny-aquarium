import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:aquarium_app/data/database.dart';
import 'package:aquarium_app/state/game_notifier.dart';

void main() {
  late AppDatabase db;
  late GameNotifier notifier;

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    notifier = GameNotifier(db);
    await notifier.load();
  });

  tearDown(() => db.close());

  test('initial coins are 100', () {
    expect(notifier.state.goldCoins, equals(100));
  });

  test('addCoins increases balance', () async {
    await notifier.addCoins(50);
    expect(notifier.state.goldCoins, equals(150));
  });

  test('spendCoins decreases balance and returns true', () async {
    final success = await notifier.spendCoins(30);
    expect(success, isTrue);
    expect(notifier.state.goldCoins, equals(70));
  });

  test('spendCoins returns false when insufficient funds', () async {
    final success = await notifier.spendCoins(9999);
    expect(success, isFalse);
    expect(notifier.state.goldCoins, equals(100));
  });

  test('convertCoinsToPearls at 100:1 rate', () async {
    await notifier.addCoins(200); // now 300 coins
    await notifier.convertCoinsToPearls(2); // spend 200 coins for 2 pearls
    expect(notifier.state.goldCoins, equals(100));
    expect(notifier.state.pearls, equals(2));
  });

  test('addOwnedDecoration tracks ownership', () async {
    await notifier.addOwnedDecoration('coral');
    expect(notifier.state.ownedDecorationIds, contains('coral'));
  });

  test('placeDecoration moves to placed list', () async {
    await notifier.addOwnedDecoration('coral');
    await notifier.placeDecoration('coral', 0.3, 0.5);
    expect(notifier.state.placedDecorations.map((p) => p.decorationId),
        contains('coral'));
  });
}

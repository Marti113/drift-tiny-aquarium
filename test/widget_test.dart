import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:aquarium_app/app.dart';

void main() {
  testWidgets('DriftTinyAquariumApp renders without throwing', (tester) async {
    await tester.pumpWidget(
      const ProviderScope(child: DriftTinyAquariumApp()),
    );
    expect(find.byType(DriftTinyAquariumApp), findsOneWidget);
  });
}

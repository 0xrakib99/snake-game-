import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:snake_game/data/services/storage_service.dart';
import 'package:snake_game/main.dart';

void main() {
  testWidgets('home screen shows play button and best score', (tester) async {
    SharedPreferences.setMockInitialValues({'best_score': 120});
    final storage = await StorageService.create();
    await tester.pumpWidget(SnakeGameApp(storage: storage));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('SNAKE'), findsOneWidget);
    expect(find.text('PLAY NOW'), findsOneWidget);
    expect(find.textContaining('120'), findsOneWidget);
  });
}

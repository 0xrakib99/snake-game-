import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:snake_game/core/theme/board_theme.dart';
import 'package:snake_game/data/services/storage_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('there are exactly 7 board themes with unique names', () {
    expect(BoardTheme.values.length, 7);
    expect(BoardTheme.values.map((t) => t.name).toSet().length, 7);
    expect(BoardTheme.values.map((t) => t.label).toSet().length, 7);
  });

  test('default board theme is Emerald Gold', () async {
    SharedPreferences.setMockInitialValues({});
    final storage = await StorageService.create();
    expect(storage.boardTheme, BoardTheme.emeraldGold);
  });

  test('selected board theme persists across restart', () async {
    SharedPreferences.setMockInitialValues({});
    final storage = await StorageService.create();
    await storage.setBoardTheme(BoardTheme.oceanBlue);
    expect(storage.boardTheme, BoardTheme.oceanBlue);

    // Simulate app restart: new service over the same preferences.
    final restarted = await StorageService.create();
    expect(restarted.boardTheme, BoardTheme.oceanBlue);
  });

  test('unknown stored theme falls back to Emerald Gold', () async {
    SharedPreferences.setMockInitialValues({'board_theme': 'not_a_theme'});
    final storage = await StorageService.create();
    expect(storage.boardTheme, BoardTheme.emeraldGold);
  });
}

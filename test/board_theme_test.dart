import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:snake_game/core/theme/board_theme.dart';
import 'package:snake_game/data/services/storage_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('there are exactly 15 board themes with unique names', () {
    expect(BoardTheme.values.length, 15);
    expect(BoardTheme.values.map((t) => t.name).toSet().length, 15);
    expect(BoardTheme.values.map((t) => t.label).toSet().length, 15);
  });

  test('default board theme is Emerald Gold', () async {
    SharedPreferences.setMockInitialValues({});
    final storage = await StorageService.create();
    expect(storage.boardTheme, BoardTheme.emeraldGold);
  });

  test('selected board theme persists across restart', () async {
    SharedPreferences.setMockInitialValues({});
    final storage = await StorageService.create();
    await storage.setBoardTheme(BoardTheme.charcoalSilver);
    expect(storage.boardTheme, BoardTheme.charcoalSilver);

    // Simulate app restart: new service over the same preferences.
    final restarted = await StorageService.create();
    expect(restarted.boardTheme, BoardTheme.charcoalSilver);
  });

  test('unknown stored theme falls back to Emerald Gold', () async {
    SharedPreferences.setMockInitialValues({'board_theme': 'not_a_theme'});
    final storage = await StorageService.create();
    expect(storage.boardTheme, BoardTheme.emeraldGold);
  });
}

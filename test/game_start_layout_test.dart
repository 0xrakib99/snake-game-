import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:snake_game/data/services/storage_service.dart';
import 'package:snake_game/main.dart';

/// Regression: game start showed overflow error stripes because the
/// game header Row (and home difficulty Row) overflowed on phone widths.
void main() {
  for (final size in [
    const Size(360, 800),
    const Size(360, 740),
    const Size(393, 851),
    const Size(320, 640),
    const Size(412, 915),
  ]) {
    testWidgets('game start has no layout error at $size', (tester) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);
      SharedPreferences.setMockInitialValues({});
      final storage = await StorageService.create();
      await tester.pumpWidget(SnakeGameApp(storage: storage));
      await tester.pump(const Duration(milliseconds: 300));
      expect(tester.takeException(), isNull);
      await tester.tap(find.text('PLAY'));
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pump(const Duration(seconds: 2));
      expect(tester.takeException(), isNull);
      // Game screen header has no SNAKE · difficulty title (home stays).
      expect(find.textContaining('SNAKE  ·'), findsNothing);
    });
  }
}

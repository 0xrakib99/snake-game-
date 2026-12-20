import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:snake_game/data/services/storage_service.dart';
import 'package:snake_game/main.dart';
import 'package:snake_game/modules/game/controllers/game_controller.dart';

/// Regression: after eating, the +10 pop faded with opacity slightly
/// below 0 at t=1, which failed the Opacity assertion and replaced the
/// pop with the error placeholder ("SNAKE GAME" box, board top-right).
void main() {
  testWidgets('gain pop fades out without error, no SNAKE GAME box', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(393, 851);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues({});
    final storage = await StorageService.create();
    await tester.pumpWidget(SnakeGameApp(storage: storage));
    await tester.pump(const Duration(milliseconds: 300));
    await tester.tap(find.text('PLAY'));
    await tester.pump(const Duration(milliseconds: 500));

    final controller = Get.find<GameController>();
    controller.lastGain.value = 10;
    controller.gainKey.value++;
    await tester.pump();
    expect(find.text('+10'), findsOneWidget);
    expect(tester.takeException(), isNull);

    // Let the 900ms fade finish completely (t reaches 1).
    await tester.pump(const Duration(milliseconds: 1000));
    await tester.pump(const Duration(seconds: 1));
    expect(tester.takeException(), isNull);
    expect(find.text('SNAKE GAME'), findsNothing);

    // Paused board (the reported screenshot state) stays clean too.
    controller.pauseGame();
    await tester.pump(const Duration(milliseconds: 400));
    expect(tester.takeException(), isNull);
    expect(find.text('SNAKE GAME'), findsNothing);
  });
}

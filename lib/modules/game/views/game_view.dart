import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:snake_game/modules/game/views/%20widgets/direction_controls.dart';
import 'package:snake_game/modules/game/views/%20widgets/game_board.dart';
import 'package:snake_game/modules/game/views/%20widgets/score_card.dart';
import '../controllers/game_controller.dart';


class GameView extends GetView<GameController> {
  const GameView({super.key});

  static const Color neon = Color(0xFF39FF75);
  static const Color background = Color(0xFF080D12);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 12,
          ),
          child: Column(
            children: [
              // App Bar
              Row(
                children: [
                  IconButton(
                    onPressed: () => Get.back(),
                    icon: const Icon(
                      Icons.arrow_back_ios_new_rounded,
                      color: Colors.white,
                    ),
                  ),
                  const Spacer(),
                  const Text(
                    'SNAKE GAME',
                    style: TextStyle(
                      color: neon,
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: controller.resetGame,
                    icon: const Icon(
                      Icons.refresh_rounded,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 22),

              // Score Cards
              Obx(
                    () => Row(
                  children: [
                    ScoreCard(
                      title: 'SCORE',
                      score: controller.score.value,
                      icon: Icons.stars_rounded,
                      color: neon,
                    ),
                    const SizedBox(width: 12),
                    ScoreCard(
                      title: 'BEST SCORE',
                      score: controller.bestScore.value,
                      icon: Icons.emoji_events_rounded,
                      color: Colors.orangeAccent,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Game Board
              Expanded(
                child: Center(
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final boardSize =
                      constraints.maxWidth <
                          constraints.maxHeight
                          ? constraints.maxWidth
                          : constraints.maxHeight;

                      return SizedBox(
                        width: boardSize,
                        child: Obx(
                              () => GameBoard(
                            snake: controller.snake.toList(),
                            food: controller.food.value,
                            gridSize: controller.gridSize,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),

              const SizedBox(height: 18),

              // Direction Controls
              DirectionControls(
                onDirectionChanged:
                controller.changeDirection,
              ),

              const SizedBox(height: 20),

              // Pause Button
              Obx(
                    () => ElevatedButton.icon(
                  onPressed: controller.togglePause,
                  icon: Icon(
                    controller.isPaused.value
                        ? Icons.play_arrow_rounded
                        : Icons.pause_rounded,
                  ),
                  label: Text(
                    controller.isPaused.value
                        ? 'RESUME GAME'
                        : 'PAUSE GAME',
                  ),
                ),
              ),

              const SizedBox(height: 12),

              const Text(
                'MADE WITH ♥ BY RAKIB',
                style: TextStyle(
                  color: Colors.white38,
                  fontSize: 10,
                  letterSpacing: 2,
                ),
              ),

              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }
}
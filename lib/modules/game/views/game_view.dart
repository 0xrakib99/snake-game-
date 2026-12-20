import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/models/snake_model.dart';
import '../controllers/game_controller.dart';
import '../widgets/direction_controls.dart';
import '../widgets/game_board.dart';
import '../widgets/score_card.dart';

class GameView extends GetView<GameController> {
  const GameView({super.key});

  @override
  Widget build(BuildContext context) {
    final compact = MediaQuery.sizeOf(context).height < 780;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: Column(
            children: [
              Row(
                children: [
                  IconButton(
                    onPressed: Get.back,
                    icon: const Icon(
                      Icons.arrow_back_ios_new_rounded,
                      color: AppColors.white,
                    ),
                  ),
                  Expanded(
                    child: Obx(
                      () => FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          'SNAKE  ·  ${controller.difficultyLabel.value.toUpperCase()}',
                          maxLines: 1,
                          style: const TextStyle(
                            color: AppColors.primary,
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 2,
                          ),
                        ),
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: controller.resetGame,
                    icon: const Icon(
                      Icons.refresh_rounded,
                      color: AppColors.secondaryText,
                    ),
                  ),
                ],
              ),
              SizedBox(height: compact ? 8 : 14),
              Obx(
                () => Row(
                  children: [
                    ScoreCard(
                      title: 'SCORE',
                      score: controller.score.value,
                      icon: Icons.stars_rounded,
                      color: AppColors.primary,
                    ),
                    const SizedBox(width: 12),
                    ScoreCard(
                      title: 'BEST',
                      score: controller.bestScore.value,
                      icon: Icons.emoji_events_rounded,
                      color: AppColors.warning,
                    ),
                  ],
                ),
              ),
              SizedBox(height: compact ? 10 : 18),
              Expanded(
                child: Center(
                  child: LayoutBuilder(
                    builder: (context, c) {
                      final size = c.maxWidth < c.maxHeight
                          ? c.maxWidth
                          : c.maxHeight;
                      return SizedBox(
                        width: size,
                        child: Stack(
                          children: [
                            // Phase 10: swipe controls on the board
                            GestureDetector(
                              onVerticalDragEnd: (d) {
                                final v = d.primaryVelocity ?? 0;
                                if (v < -50) {
                                  controller.changeDirection(Direction.up);
                                }
                                if (v > 50) {
                                  controller.changeDirection(Direction.down);
                                }
                              },
                              onHorizontalDragEnd: (d) {
                                final v = d.primaryVelocity ?? 0;
                                if (v < -50) {
                                  controller.changeDirection(Direction.left);
                                }
                                if (v > 50) {
                                  controller.changeDirection(Direction.right);
                                }
                              },
                              child: Obx(
                                () => GameBoard(
                                  snake: controller.snake.toList(),
                                  food: controller.food.value,
                                  gridSize: controller.gridSize,
                                  bonusFood: controller.bonusFood.value,
                                  bonusFraction:
                                      controller.bonusFraction.value,
                                ),
                              ),
                            ),
                            // Floating +10 / +50 score pop
                            Obx(
                              () => controller.lastGain.value == 0
                                  ? const SizedBox.shrink()
                                  : Positioned(
                                      top: 14,
                                      right: 16,
                                      child: TweenAnimationBuilder<double>(
                                        key: ValueKey(controller.gainKey.value),
                                        tween: Tween(begin: 0, end: 1),
                                        duration:
                                            const Duration(milliseconds: 900),
                                        builder: (_, t, child) => Opacity(
                                          opacity: t < 0.7 ? 1 : 1 - (t - 0.7) / 0.3,
                                          child: Transform.translate(
                                            offset: Offset(0, -26 * t),
                                            child: child,
                                          ),
                                        ),
                                        child: Text(
                                          '+${controller.lastGain.value}',
                                          style: TextStyle(
                                            color: controller.lastGain.value >= 50
                                                ? const Color(0xFFFFD54F)
                                                : AppColors.primary,
                                            fontSize:
                                                controller.lastGain.value >= 50
                                                    ? 30
                                                    : 22,
                                            fontWeight: FontWeight.w900,
                                            shadows: const [
                                              Shadow(
                                                  color: Colors.black54,
                                                  blurRadius: 6),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                            ),
                            // Phase 11: pause overlay
                            Obx(
                              () =>
                                  controller.isPaused.value &&
                                      !controller.isGameOver.value
                                  ? _overlay(
                                      icon: Icons.pause_circle_filled_rounded,
                                      title: 'PAUSED',
                                      child: ElevatedButton.icon(
                                        onPressed: controller.resumeGame,
                                        icon: const Icon(
                                          Icons.play_arrow_rounded,
                                        ),
                                        label: const Text('RESUME'),
                                      ),
                                    )
                                  : const SizedBox.shrink(),
                            ),
                            // Phase 12: game over overlay
                            Obx(
                              () => controller.isGameOver.value
                                  ? _overlay(
                                      icon:
                                          Icons.sentiment_dissatisfied_rounded,
                                      iconColor: AppColors.food,
                                      title: 'GAME OVER',
                                      titleColor: AppColors.food,
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text(
                                            'YOUR SCORE: ${controller.score.value}',
                                            style: const TextStyle(
                                              color: AppColors.primary,
                                              fontSize: 20,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          const SizedBox(height: 6),
                                          Text(
                                            controller.isNewBest.value
                                                ? 'NEW BEST SCORE!'
                                                : 'BEST: ${controller.bestScore.value}',
                                            style: const TextStyle(
                                              color: AppColors.warning,
                                              fontWeight: FontWeight.bold,
                                              letterSpacing: 1.5,
                                            ),
                                          ),
                                          SizedBox(height: compact ? 10 : 18),
                                          ElevatedButton.icon(
                                            onPressed: controller.resetGame,
                                            icon: const Icon(
                                              Icons.replay_rounded,
                                            ),
                                            label: const Text('PLAY AGAIN'),
                                          ),
                                          const SizedBox(height: 10),
                                          OutlinedButton.icon(
                                            onPressed: Get.back,
                                            icon: const Icon(
                                              Icons.home_rounded,
                                            ),
                                            label: const Text('HOME'),
                                            style: OutlinedButton.styleFrom(
                                              foregroundColor: AppColors.white,
                                              side: const BorderSide(
                                                color: AppColors.border,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    )
                                  : const SizedBox.shrink(),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ),
              SizedBox(height: compact ? 8 : 14),
              DirectionControls(onDirectionChanged: controller.changeDirection, compact: compact),
              SizedBox(height: compact ? 8 : 14),
              Obx(
                () => ElevatedButton.icon(
                  onPressed: controller.isGameOver.value
                      ? null
                      : controller.togglePause,
                  icon: Icon(
                    controller.isPaused.value
                        ? Icons.play_arrow_rounded
                        : Icons.pause_rounded,
                  ),
                  label: Text(
                    controller.isPaused.value ? 'RESUME GAME' : 'PAUSE GAME',
                  ),
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'MADE WITH \u2665 BY RAKIB',
                style: TextStyle(
                  color: AppColors.secondaryText,
                  fontSize: 10,
                  letterSpacing: 2,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _overlay({
    required IconData icon,
    required String title,
    required Widget child,
    Color iconColor = AppColors.primary,
    Color titleColor = AppColors.white,
  }) {
    return Positioned.fill(
      child: Container(
        decoration: BoxDecoration(
          color: Colors.black.withValues(alpha: 0.72),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Center(
          child: TweenAnimationBuilder<double>(
            tween: Tween(begin: 0.8, end: 1),
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOutBack,
            builder: (_, scale, child2) =>
                Transform.scale(scale: scale, child: child2),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, color: iconColor, size: 60),
                const SizedBox(height: 10),
                Text(
                  title,
                  style: TextStyle(
                    color: titleColor,
                    fontSize: 28,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 3,
                  ),
                ),
                const SizedBox(height: 16),
                child,
              ],
            ),
          ),
        ),
      ),
    );
  }
}

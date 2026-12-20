import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/neon_button.dart';
import '../controllers/home_controller.dart';
import '../widgets/best_score_card.dart';
import '../widgets/snake_logo.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  IconButton(
                    onPressed: controller.onSettings,
                    icon: const Icon(
                      Icons.settings_rounded,
                      color: AppColors.white,
                    ),
                  ),
                ],
              ),
              const Spacer(),
              const SnakeLogo(),
              const SizedBox(height: 28),
              const Text('SNAKE', style: AppTextStyles.heading),
              const SizedBox(height: 5),
              const Text('CLASSIC ARCADE GAME', style: AppTextStyles.subtitle),
              const SizedBox(height: 36),
              NeonButton(label: 'PLAY NOW', onPressed: controller.onPlayGame),
              const SizedBox(height: 18),
              Obx(() => BestScoreCard(score: controller.bestScore.value)),
              const SizedBox(height: 12),
              TextButton.icon(
                onPressed: controller.onHowToPlay,
                icon: const Icon(
                  Icons.help_outline_rounded,
                  color: AppColors.primary,
                ),
                label: const Text(
                  'HOW TO PLAY',
                  style: TextStyle(
                    color: AppColors.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const Spacer(),
              const Padding(
                padding: EdgeInsets.only(bottom: 18),
                child: Text(
                  'MADE WITH \u2665 BY RAKIB',
                  style: TextStyle(
                    color: AppColors.secondaryText,
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 2,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

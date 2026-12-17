import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/neon_button.dart';
import '../controllers/home_controller.dart';
import '../widgets/snake_logo.dart';
import '../widgets/best_score_card.dart';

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
              const SizedBox(height: 25),

              // Header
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

              // Logo
              const SnakeLogo(),

              const SizedBox(height: 28),

              // App Title
              const Text(
                'SNAKE',
                style: AppTextStyles.heading,
              ),

              const SizedBox(height: 5),

              const Text(
                'CLASSIC ARCADE GAME',
                style: AppTextStyles.subtitle,
              ),

              const SizedBox(height: 40),

              // Play Button
              ElevatedButton(
                onPressed: () {
                  Get.toNamed('/game');
                },
                child: const Text('PLAY NOW'),
              ),

              const SizedBox(height: 18),

              // Best Score
              Obx(
                    () => BestScoreCard(
                  score: controller.bestScore.value,
                ),
              ),

              const SizedBox(height: 15),

              // How To Play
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
                child: const Text(
                  'MADE WITH ♥ BY RAKIB',
                  style: TextStyle(
                    color: Color(0xFFA0AAA5),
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
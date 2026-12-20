import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/game_card.dart';
import '../../../data/models/snake_model.dart';
import '../controllers/settings_controller.dart';

class SettingsView extends GetView<SettingsController> {
  const SettingsView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('SETTINGS')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            GameCard(
              child: Column(
                children: [
                  Obx(
                    () => SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('Sound'),
                      subtitle: const Text(
                        'Eat, click and game-over sounds',
                        style: TextStyle(color: AppColors.secondaryText),
                      ),
                      value: controller.soundOn.value,
                      onChanged: controller.setSound,
                    ),
                  ),
                  const Divider(color: AppColors.border),
                  Obx(
                    () => SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('Vibration'),
                      subtitle: const Text(
                        'Vibrate on food and game over',
                        style: TextStyle(color: AppColors.secondaryText),
                      ),
                      value: controller.vibrationOn.value,
                      onChanged: controller.setVibration,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'DIFFICULTY',
              style: TextStyle(
                color: AppColors.secondaryText,
                fontWeight: FontWeight.bold,
                letterSpacing: 2,
              ),
            ),
            const SizedBox(height: 10),
            Obx(
              () => Row(
                children: [
                  for (final d in Difficulty.values) ...[
                    Expanded(
                      child: ChoiceChip(
                        label: Center(child: Text(d.label)),
                        selected: controller.difficulty.value == d,
                        onSelected: (_) => controller.setDifficulty(d),
                        selectedColor: AppColors.primary,
                        labelStyle: TextStyle(
                          color: controller.difficulty.value == d
                              ? AppColors.background
                              : AppColors.white,
                          fontWeight: FontWeight.bold,
                        ),
                        backgroundColor: AppColors.surface,
                        side: const BorderSide(color: AppColors.border),
                        showCheckmark: false,
                      ),
                    ),
                    if (d != Difficulty.values.last) const SizedBox(width: 10),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Higher difficulty = faster snake, more points per food.',
              style: TextStyle(color: AppColors.secondaryText, fontSize: 12),
            ),
            const SizedBox(height: 24),
            Obx(
              () => Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'GAME SPEED',
                    style: TextStyle(
                      color: AppColors.secondaryText,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2,
                    ),
                  ),
                  Text(
                    controller.speedLabel,
                    style: const TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            Obx(
              () => Slider(
                value: controller.speedFactor.value,
                min: 0.7,
                max: 1.5,
                divisions: 8,
                activeColor: AppColors.primary,
                onChanged: controller.setSpeed,
              ),
            ),
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Slow', style: TextStyle(color: AppColors.secondaryText)),
                Text('Fast', style: TextStyle(color: AppColors.secondaryText)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/models/snake_model.dart';
import '../controllers/home_controller.dart';
import '../widgets/snake_logo.dart';

/// Design 3 — emerald & gold glassmorphism dashboard.
class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment(0, -0.6),
            radius: 1.4,
            colors: [Color(0xFF0B4A36), AppColors.background, AppColors.backgroundDeep],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 22),
            child: Column(
              children: [
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Obx(() => _GlassIconButton(
                          icon: controller.soundOn.value
                              ? Icons.volume_up_rounded
                              : Icons.volume_off_rounded,
                          onTap: controller.toggleSound,
                        )),
                    _GlassIconButton(
                      icon: Icons.settings_rounded,
                      onTap: controller.onSettings,
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                const SnakeLogo(),
                const SizedBox(height: 20),
                const FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text('SNAKE',
                      maxLines: 1,
                      style: TextStyle(
                          color: AppColors.goldLight,
                          fontSize: 44,
                          fontWeight: FontWeight.w300,
                          letterSpacing: 10)),
                ),
                const FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text('G A M E',
                      maxLines: 1,
                      style: TextStyle(
                          color: AppColors.primary,
                          fontSize: 17,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 12)),
                ),
                const SizedBox(height: 10),
                const FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text('CLASSIC ARCADE  •  REIMAGINED',
                      maxLines: 1,
                      style: TextStyle(
                          color: AppColors.secondaryText,
                          fontSize: 10,
                          letterSpacing: 3)),
                ),
                const SizedBox(height: 24),
                _GlassCard(
                  child: Row(
                    children: [
                      Container(
                        width: 58,
                        height: 58,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.primary.withValues(alpha: 0.15),
                          border: Border.all(
                              color: AppColors.primary.withValues(alpha: 0.6)),
                        ),
                        child: const Icon(Icons.emoji_events_rounded,
                            color: AppColors.primary, size: 30),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('BEST SCORE',
                              style: TextStyle(
                                  color: AppColors.secondaryText,
                                  fontSize: 11,
                                  letterSpacing: 2,
                                  fontWeight: FontWeight.w700)),
                          Obx(() => Text('${controller.bestScore.value}',
                              style: const TextStyle(
                                  color: AppColors.white,
                                  fontSize: 32,
                                  fontWeight: FontWeight.w700))),
                          const Text('Personal Record',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                  color: AppColors.secondaryText, fontSize: 12)),
                        ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('DIFFICULTY',
                        style: TextStyle(
                            color: AppColors.secondaryText,
                            fontSize: 11,
                            letterSpacing: 2,
                            fontWeight: FontWeight.w700)),
                    Flexible(
                      child: Text('Select your speed',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                              color: AppColors.secondaryText, fontSize: 11)),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Obx(() => Row(
                      children: [
                        _DifficultyCard(
                          icon: Icons.eco_rounded,
                          label: 'Easy',
                          sub: 'Chill',
                          selected: controller.difficulty.value == Difficulty.easy,
                          onTap: () => controller.setDifficulty(Difficulty.easy),
                        ),
                        const SizedBox(width: 10),
                        _DifficultyCard(
                          icon: Icons.speed_rounded,
                          label: 'Normal',
                          sub: 'Classic',
                          selected:
                              controller.difficulty.value == Difficulty.medium,
                          onTap: () =>
                              controller.setDifficulty(Difficulty.medium),
                        ),
                        const SizedBox(width: 10),
                        _DifficultyCard(
                          icon: Icons.local_fire_department_rounded,
                          label: 'Hard',
                          sub: 'Intense',
                          selected: controller.difficulty.value == Difficulty.hard,
                          onTap: () => controller.setDifficulty(Difficulty.hard),
                        ),
                      ],
                    )),
                const SizedBox(height: 22),
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(40),
                    gradient: const LinearGradient(
                        colors: [AppColors.goldLight, AppColors.primary]),
                    boxShadow: [
                      BoxShadow(
                          color: AppColors.primary.withValues(alpha: 0.45),
                          blurRadius: 24,
                          spreadRadius: 1),
                    ],
                  ),
                  child: ElevatedButton.icon(
                    onPressed: controller.onPlayGame,
                    icon: const Icon(Icons.play_circle_filled_rounded, size: 30),
                    label: const Text('PLAY',
                        style: TextStyle(
                            fontSize: 22,
                            letterSpacing: 6,
                            fontWeight: FontWeight.w700)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      shadowColor: Colors.transparent,
                      foregroundColor: AppColors.background,
                      minimumSize: const Size.fromHeight(64),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(40)),
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                _ActionCard(
                    icon: Icons.menu_book_rounded,
                    label: 'How to Play',
                    onTap: controller.onHowToPlay),
                const SizedBox(height: 20),
                const Text('v1.0.0  •  MADE WITH ♥ BY RAKIB',
                    style: TextStyle(
                        color: AppColors.secondaryText,
                        fontSize: 10,
                        letterSpacing: 2)),
                const SizedBox(height: 18),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _GlassCard extends StatelessWidget {
  const _GlassCard({required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) => ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.07),
              borderRadius: BorderRadius.circular(22),
              border: Border.all(
                  color: AppColors.primary.withValues(alpha: 0.35)),
            ),
            child: child,
          ),
        ),
      );
}

class _GlassIconButton extends StatelessWidget {
  const _GlassIconButton({required this.icon, required this.onTap});
  final IconData icon;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Material(
        color: Colors.white.withValues(alpha: 0.08),
        shape: CircleBorder(
            side: BorderSide(color: AppColors.primary.withValues(alpha: 0.5))),
        child: IconButton(
            onPressed: onTap, icon: Icon(icon, color: AppColors.goldLight)),
      );
}

class _DifficultyCard extends StatelessWidget {
  const _DifficultyCard(
      {required this.icon,
      required this.label,
      required this.sub,
      required this.selected,
      required this.onTap});
  final IconData icon;
  final String label;
  final String sub;
  final bool selected;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Expanded(
        child: GestureDetector(
          onTap: onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            padding: const EdgeInsets.symmetric(vertical: 16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: selected
                  ? const LinearGradient(
                      colors: [AppColors.goldLight, AppColors.primary])
                  : null,
              color: selected ? null : Colors.white.withValues(alpha: 0.07),
              border: Border.all(
                  color: AppColors.primary.withValues(alpha: selected ? 0.9 : 0.3)),
              boxShadow: selected
                  ? [
                      BoxShadow(
                          color: AppColors.primary.withValues(alpha: 0.4),
                          blurRadius: 18)
                    ]
                  : null,
            ),
            child: Column(
              children: [
                Icon(icon,
                    color: selected ? AppColors.background : AppColors.primary,
                    size: 28),
                const SizedBox(height: 8),
                Text(label,
                    style: TextStyle(
                        color: selected ? AppColors.background : AppColors.white,
                        fontWeight: FontWeight.w700)),
                Text(sub,
                    style: TextStyle(
                        color: selected
                            ? AppColors.background.withValues(alpha: 0.7)
                            : AppColors.secondaryText,
                        fontSize: 11)),
              ],
            ),
          ),
        ),
      );
}

class _ActionCard extends StatelessWidget {
  const _ActionCard(
      {required this.icon, required this.label, required this.onTap});
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: onTap,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.07),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
                color: AppColors.primary.withValues(alpha: 0.3)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: AppColors.goldLight, size: 24),
              const SizedBox(width: 10),
              Text(label,
                  style: const TextStyle(
                      color: AppColors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w600)),
            ],
          ),
        ),
      );
}

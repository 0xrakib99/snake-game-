import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/board_theme.dart';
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
            const SizedBox(height: 24),
            const Text(
              'BOARD COLOR',
              style: TextStyle(
                color: AppColors.secondaryText,
                fontWeight: FontWeight.bold,
                letterSpacing: 2,
              ),
            ),
            const SizedBox(height: 10),
            Obx(
              () => GridView.count(
                crossAxisCount: 3,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 0.92,
                children: [
                  for (final t in BoardTheme.values)
                    _BoardThemeCard(
                      theme: t,
                      selected: controller.boardTheme.value == t,
                      onTap: () => controller.setBoardTheme(t),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Changes the game board, snake and food colors.',
              style: TextStyle(color: AppColors.secondaryText, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}

/// Mini board preview card for one [BoardTheme].
class _BoardThemeCard extends StatelessWidget {
  const _BoardThemeCard({
    required this.theme,
    required this.selected,
    required this.onTap,
  });
  final BoardTheme theme;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: selected ? theme.accent : AppColors.border,
            width: selected ? 2.5 : 1,
          ),
        ),
        child: Column(
          children: [
            Expanded(
              child: Stack(
                children: [
                  Positioned.fill(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: CustomPaint(painter: _MiniBoardPainter(theme)),
                    ),
                  ),
                  if (selected)
                    Positioned(
                      top: 2,
                      right: 2,
                      child: CircleAvatar(
                        radius: 10,
                        backgroundColor: theme.accent,
                        child: Icon(Icons.check, size: 14, color: theme.board),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 6),
            Text(
              theme.label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 11,
                fontWeight: selected ? FontWeight.bold : FontWeight.normal,
                color: selected ? theme.accent : AppColors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MiniBoardPainter extends CustomPainter {
  _MiniBoardPainter(this.theme);
  final BoardTheme theme;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Offset.zero & size, Paint()..color = theme.board);
    const cells = 5;
    final cw = size.width / cells;
    final ch = size.height / cells;
    final grid = Paint()
      ..color = theme.grid
      ..strokeWidth = 0.5
      ..style = PaintingStyle.stroke;
    for (var i = 0; i <= cells; i++) {
      canvas.drawLine(Offset(i * cw, 0), Offset(i * cw, size.height), grid);
      canvas.drawLine(Offset(0, i * ch), Offset(size.width, i * ch), grid);
    }
    // Sample snake (3 segments) + food.
    final snakeCells = [(1, 3), (2, 3), (2, 2)];
    for (var i = 0; i < snakeCells.length; i++) {
      final (x, y) = snakeCells[i];
      final color = Color.lerp(
        theme.snakeTail,
        theme.snakeHead,
        i / (snakeCells.length - 1),
      )!;
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(x * cw + 1, y * ch + 1, cw - 2, ch - 2),
          const Radius.circular(3),
        ),
        Paint()..color = color,
      );
    }
    canvas.drawCircle(
      Offset(3.5 * cw, 1.5 * ch),
      cw * 0.34,
      Paint()..color = theme.food,
    );
  }

  @override
  bool shouldRepaint(covariant _MiniBoardPainter old) => old.theme != theme;
}

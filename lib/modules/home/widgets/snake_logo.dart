import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import 'snake_logo_painter.dart';

class SnakeLogo extends StatefulWidget {
  const SnakeLogo({super.key});
  @override
  State<SnakeLogo> createState() => _SnakeLogoState();
}

class _SnakeLogoState extends State<SnakeLogo>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 2),
  )..repeat(reverse: true);
  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _c,
      builder: (_, child) => Transform.translate(
        offset: Offset(0, -6 * _c.value),
        child: Container(
          width: 150,
          height: 150,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.surface,
            border: Border.all(
              color: AppColors.primary.withValues(alpha: 0.6),
              width: 2,
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withValues(alpha: 0.3),
                blurRadius: 28,
                spreadRadius: 2,
              ),
            ],
          ),
          padding: const EdgeInsets.all(22),
          child: CustomPaint(painter: SnakeLogoPainter()),
        ),
      ),
    );
  }
}

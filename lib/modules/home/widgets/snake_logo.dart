
import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import 'snake_logo_painter.dart';

class SnakeLogo extends StatelessWidget {
  const SnakeLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 115,
      width: 115,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(32),
        border: Border.all(
          color: AppColors.primary.withValues(alpha: 0.5),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.2),
            blurRadius: 30,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Center(
        child: CustomPaint(
          size: Size(85, 85),
          painter: SnakeLogoPainter(),
        ),
      ),
    );
  }
}

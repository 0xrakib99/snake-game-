import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class NeonGlow extends StatelessWidget {
  final Widget child;
  final double radius;

  const NeonGlow({
    super.key,
    required this.child,
    this.radius = 18,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.18),
            blurRadius: 22,
            spreadRadius: 1,
          ),
        ],
      ),
      child: child,
    );
  }
}
import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class NeonGlow extends StatelessWidget {
  const NeonGlow({super.key, required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) => Container(
    decoration: BoxDecoration(
      boxShadow: [
        BoxShadow(
          color: AppColors.primary.withValues(alpha: 0.25),
          blurRadius: 24,
          spreadRadius: 2,
        ),
      ],
    ),
    child: child,
  );
}

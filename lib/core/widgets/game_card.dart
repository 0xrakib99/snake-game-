import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class GameCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;

  const GameCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(18),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: AppColors.border,
          width: 1,
        ),
      ),
      child: child,
    );
  }
}
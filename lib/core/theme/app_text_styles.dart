import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTextStyles {
  static const TextStyle heading = TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.w900,
    color: AppColors.white,
    letterSpacing: 2,
  );

  static const TextStyle title = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.bold,
    color: AppColors.white,
  );

  static const TextStyle subtitle = TextStyle(
    fontSize: 14,
    color: AppColors.secondaryText,
  );

  static const TextStyle score = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.w900,
    color: AppColors.primary,
  );

  static const TextStyle button = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: AppColors.background,
  );

  static const TextStyle small = TextStyle(
    fontSize: 12,
    color: AppColors.secondaryText,
  );
}
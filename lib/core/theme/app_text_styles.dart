import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTextStyles {
  static const TextStyle heading = TextStyle(
    color: AppColors.primary,
    fontSize: 52,
    fontWeight: FontWeight.w900,
    letterSpacing: 4,
  );
  static const TextStyle subtitle = TextStyle(
    color: AppColors.secondaryText,
    fontSize: 13,
    fontWeight: FontWeight.w600,
    letterSpacing: 3,
  );
  static const TextStyle title = TextStyle(
    color: AppColors.white,
    fontSize: 20,
    fontWeight: FontWeight.bold,
    letterSpacing: 2,
  );
}

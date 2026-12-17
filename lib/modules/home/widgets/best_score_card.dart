import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class BestScoreCard extends StatelessWidget {
  final int score;

  const BestScoreCard({
    super.key,
    required this.score,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.emoji_events_rounded,
            color: AppColors.warning,
            size: 35,
          ),
          const SizedBox(width: 15),
          const Expanded(
            child: Text(
              'BEST SCORE',
              style: AppTextStyles.subtitle,
            ),
          ),
          Text(
            score.toString(),
            style: AppTextStyles.score,
          ),
        ],
      ),
    );
  }
}
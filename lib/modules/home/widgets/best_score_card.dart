import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/game_card.dart';

class BestScoreCard extends StatelessWidget {
  const BestScoreCard({super.key, required this.score});
  final int score;
  @override
  Widget build(BuildContext context) => GameCard(
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(Icons.emoji_events_rounded, color: AppColors.warning),
        const SizedBox(width: 10),
        Text(
          'BEST SCORE  $score',
          style: const TextStyle(
            color: AppColors.white,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.5,
          ),
        ),
      ],
    ),
  );
}

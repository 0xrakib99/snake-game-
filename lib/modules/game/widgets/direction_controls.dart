import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/models/snake_model.dart';

class DirectionControls extends StatelessWidget {
  const DirectionControls({super.key, required this.onDirectionChanged});
  final ValueChanged<Direction> onDirectionChanged;

  Widget _btn(IconData icon, Direction d) {
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => onDirectionChanged(d),
        child: Container(
          width: 64,
          height: 56,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.primary.withValues(alpha: 0.5)),
          ),
          child: Icon(icon, color: AppColors.primary, size: 30),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _btn(Icons.keyboard_arrow_up_rounded, Direction.up),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _btn(Icons.keyboard_arrow_left_rounded, Direction.left),
            const SizedBox(width: 72),
            _btn(Icons.keyboard_arrow_right_rounded, Direction.right),
          ],
        ),
        const SizedBox(height: 8),
        _btn(Icons.keyboard_arrow_down_rounded, Direction.down),
      ],
    );
  }
}

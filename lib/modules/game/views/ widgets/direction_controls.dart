import 'package:flutter/material.dart';

class DirectionControls extends StatelessWidget {
  final Function(String) onDirectionChanged;

  const DirectionControls({
    super.key,
    required this.onDirectionChanged,
  });

  Widget controlButton(
      IconData icon,
      String direction,
      ) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () => onDirectionChanged(direction),
      child: Container(
        width: 55,
        height: 48,
        decoration: BoxDecoration(
          color: const Color(0xFF14221C),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: const Color(0xFF39FF75)
                .withOpacity(0.5),
          ),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF39FF75)
                  .withOpacity(0.08),
              blurRadius: 10,
            ),
          ],
        ),
        child: Icon(
          icon,
          color: const Color(0xFF39FF75),
          size: 27,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        controlButton(
          Icons.keyboard_arrow_up_rounded,
          'up',
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            controlButton(
              Icons.keyboard_arrow_left_rounded,
              'left',
            ),
            const SizedBox(width: 65),
            controlButton(
              Icons.keyboard_arrow_right_rounded,
              'right',
            ),
          ],
        ),
        const SizedBox(height: 8),
        controlButton(
          Icons.keyboard_arrow_down_rounded,
          'down',
        ),
      ],
    );
  }
}
import 'dart:math';
import 'package:flutter/material.dart';

class GameBoard extends StatelessWidget {
  final List<Point<int>> snake;
  final Point<int> food;
  final int gridSize;

  const GameBoard({
    super.key,
    required this.snake,
    required this.food,
    required this.gridSize,
  });

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1,
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF080D12),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: const Color(0xFF39FF75),
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF39FF75)
                  .withOpacity(0.18),
              blurRadius: 18,
              spreadRadius: 2,
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: CustomPaint(
          painter: GameBoardPainter(
            snake: snake,
            food: food,
            gridSize: gridSize,
          ),
          child: const SizedBox.expand(),
        ),
      ),
    );
  }
}

class GameBoardPainter extends CustomPainter {
  final List<Point<int>> snake;
  final Point<int> food;
  final int gridSize;

  GameBoardPainter({
    required this.snake,
    required this.food,
    required this.gridSize,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final cellWidth = size.width / gridSize;
    final cellHeight = size.height / gridSize;

    // Grid
    final gridPaint = Paint()
      ..color = const Color(0xFF1B2930)
      ..strokeWidth = 0.5
      ..style = PaintingStyle.stroke;

    for (int i = 0; i <= gridSize; i++) {
      canvas.drawLine(
        Offset(i * cellWidth, 0),
        Offset(i * cellWidth, size.height),
        gridPaint,
      );

      canvas.drawLine(
        Offset(0, i * cellHeight),
        Offset(size.width, i * cellHeight),
        gridPaint,
      );
    }

    // Food
    final foodPaint = Paint()
      ..color = const Color(0xFFFF3B5C)
      ..maskFilter = const MaskFilter.blur(
        BlurStyle.normal,
        5,
      );

    final foodRect = Rect.fromLTWH(
      food.x * cellWidth + 2,
      food.y * cellHeight + 2,
      cellWidth - 4,
      cellHeight - 4,
    );

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        foodRect,
        const Radius.circular(5),
      ),
      foodPaint,
    );

    // Snake
    for (int i = 0; i < snake.length; i++) {
      final segment = snake[i];

      final rect = Rect.fromLTWH(
        segment.x * cellWidth + 1.5,
        segment.y * cellHeight + 1.5,
        cellWidth - 3,
        cellHeight - 3,
      );

      final snakePaint = Paint()
        ..color = i == 0
            ? const Color(0xFFB5FF75)
            : const Color(0xFF39FF75)
        ..maskFilter = i == 0
            ? const MaskFilter.blur(BlurStyle.normal, 4)
            : null;

      canvas.drawRRect(
        RRect.fromRectAndRadius(
          rect,
          const Radius.circular(4),
        ),
        snakePaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant GameBoardPainter oldDelegate) {
    return true;
  }
}
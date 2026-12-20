import 'dart:math';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/theme/board_theme.dart';
import '../../../data/services/storage_service.dart';

class GameBoard extends StatelessWidget {
  const GameBoard({
    super.key,
    required this.snake,
    required this.food,
    required this.gridSize,
  });
  final List<Point<int>> snake;
  final Point<int> food;
  final int gridSize;
  @override
  Widget build(BuildContext context) {
    final theme = Get.find<StorageService>().boardThemeRx;
    return Obx(() {
      final t = theme.value;
      return AspectRatio(
        aspectRatio: 1,
        child: Container(
          decoration: BoxDecoration(
            color: t.board,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: t.accent.withValues(alpha: 0.7),
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: t.accent.withValues(alpha: 0.18),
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
              theme: t,
            ),
            child: const SizedBox.expand(),
          ),
        ),
      );
    });
  }
}

class GameBoardPainter extends CustomPainter {
  GameBoardPainter({
    required this.snake,
    required this.food,
    required this.gridSize,
    required this.theme,
  });
  final List<Point<int>> snake;
  final Point<int> food;
  final int gridSize;
  final BoardTheme theme;

  @override
  void paint(Canvas canvas, Size size) {
    final cw = size.width / gridSize;
    final ch = size.height / gridSize;
    final gridPaint = Paint()
      ..color = theme.grid
      ..strokeWidth = 0.5
      ..style = PaintingStyle.stroke;
    for (var i = 0; i <= gridSize; i++) {
      canvas.drawLine(
        Offset(i * cw, 0),
        Offset(i * cw, size.height),
        gridPaint,
      );
      canvas.drawLine(Offset(0, i * ch), Offset(size.width, i * ch), gridPaint);
    }
    // Food: glowing apple
    final center = Offset((food.x + 0.5) * cw, (food.y + 0.5) * ch);
    canvas.drawCircle(
      center,
      cw * 0.42,
      Paint()
        ..color = theme.food.withValues(alpha: 0.35)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6),
    );
    canvas.drawCircle(center, cw * 0.34, Paint()..color = theme.food);
    canvas.drawCircle(
      center + Offset(-cw * 0.1, -ch * 0.12),
      cw * 0.1,
      Paint()..color = Colors.white.withValues(alpha: 0.8),
    );
    // Snake: gradient body, brighter head with eyes
    for (var i = snake.length - 1; i >= 0; i--) {
      final s = snake[i];
      final t = snake.length <= 1 ? 0.0 : i / (snake.length - 1);
      final color = Color.lerp(theme.snakeHead, theme.snakeTail, t)!;
      final rect = Rect.fromLTWH(
        s.x * cw + 1.5,
        s.y * ch + 1.5,
        cw - 3,
        ch - 3,
      );
      canvas.drawRRect(
        RRect.fromRectAndRadius(rect, const Radius.circular(5)),
        Paint()..color = color,
      );
    }
    if (snake.isNotEmpty) {
      final h = snake.first;
      final hc = Offset((h.x + 0.5) * cw, (h.y + 0.5) * ch);
      canvas.drawCircle(
        hc,
        cw * 0.5,
        Paint()
          ..color = theme.accent.withValues(alpha: 0.25)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 5),
      );
      for (final dx in [-0.16, 0.16]) {
        canvas.drawCircle(
          hc + Offset(dx * cw, -0.1 * ch),
          cw * 0.09,
          Paint()..color = theme.board,
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant GameBoardPainter old) =>
      old.snake != snake || old.food != food || old.theme != theme;
}

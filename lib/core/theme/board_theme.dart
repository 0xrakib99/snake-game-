import 'package:flutter/material.dart';

/// Selectable game board color themes (Settings → Board Color).
enum BoardTheme {
  emeraldGold(
    label: 'Emerald Gold',
    board: Color(0xFF04241B),
    grid: Color(0xFF0B3D2E),
    accent: Color(0xFFE8C476),
    snakeHead: Color(0xFFE8C476),
    snakeTail: Color(0xFFC79A3B),
    food: Color(0xFFFF5570),
  ),
  neonGreen(
    label: 'Neon Green',
    board: Color(0xFF0A1408),
    grid: Color(0xFF1A2E14),
    accent: Color(0xFF8BFF68),
    snakeHead: Color(0xFF8BFF68),
    snakeTail: Color(0xFF2FA84F),
    food: Color(0xFFFF5570),
  ),
  oceanBlue(
    label: 'Ocean Blue',
    board: Color(0xFF041E33),
    grid: Color(0xFF0B3552),
    accent: Color(0xFF4FC3F7),
    snakeHead: Color(0xFF4FC3F7),
    snakeTail: Color(0xFF1565C0),
    food: Color(0xFFFFB74D),
  ),
  sunsetOrange(
    label: 'Sunset Orange',
    board: Color(0xFF2B1206),
    grid: Color(0xFF4A2410),
    accent: Color(0xFFFF9800),
    snakeHead: Color(0xFFFFB74D),
    snakeTail: Color(0xFFE65100),
    food: Color(0xFF69F0AE),
  ),
  royalPurple(
    label: 'Royal Purple',
    board: Color(0xFF1B0B33),
    grid: Color(0xFF31185C),
    accent: Color(0xFFB388FF),
    snakeHead: Color(0xFFB388FF),
    snakeTail: Color(0xFF6A1B9A),
    food: Color(0xFFFFD54F),
  ),
  rosePink(
    label: 'Rose Pink',
    board: Color(0xFF2B0A1A),
    grid: Color(0xFF4A1530),
    accent: Color(0xFFFF80AB),
    snakeHead: Color(0xFFFF80AB),
    snakeTail: Color(0xFFC2185B),
    food: Color(0xFF84FFFF),
  ),
  candyCyan(
    label: 'Candy Cyan',
    board: Color(0xFF03252B),
    grid: Color(0xFF0A3D47),
    accent: Color(0xFF4DD0E1),
    snakeHead: Color(0xFF80DEEA),
    snakeTail: Color(0xFF00838F),
    food: Color(0xFFFF80AB),
  ),
  crimsonRed(
    label: 'Crimson Red',
    board: Color(0xFF2B0505),
    grid: Color(0xFF4A0E0E),
    accent: Color(0xFFFF5252),
    snakeHead: Color(0xFFFF8A80),
    snakeTail: Color(0xFFC62828),
    food: Color(0xFFFFD54F),
  ),
  midnightClassic(
    label: 'Midnight Classic',
    board: Color(0xFF0A0A0A),
    grid: Color(0xFF262626),
    accent: Color(0xFFFFFFFF),
    snakeHead: Color(0xFFFFFFFF),
    snakeTail: Color(0xFF9E9E9E),
    food: Color(0xFFFF1744),
  );

  const BoardTheme({
    required this.label,
    required this.board,
    required this.grid,
    required this.accent,
    required this.snakeHead,
    required this.snakeTail,
    required this.food,
  });

  final String label;
  final Color board;
  final Color grid;
  final Color accent;
  final Color snakeHead;
  final Color snakeTail;
  final Color food;

  static BoardTheme fromName(String? name) => BoardTheme.values.firstWhere(
    (t) => t.name == name,
    orElse: () => BoardTheme.emeraldGold,
  );
}

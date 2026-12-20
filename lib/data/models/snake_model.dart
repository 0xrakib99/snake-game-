import 'dart:math';

enum Direction { up, down, left, right }

extension DirectionX on Direction {
  Point<int> get delta => switch (this) {
    Direction.up => const Point(0, -1),
    Direction.down => const Point(0, 1),
    Direction.left => const Point(-1, 0),
    Direction.right => const Point(1, 0),
  };
  bool isOpposite(Direction other) =>
      (this == Direction.up && other == Direction.down) ||
      (this == Direction.down && other == Direction.up) ||
      (this == Direction.left && other == Direction.right) ||
      (this == Direction.right && other == Direction.left);
}

enum Difficulty { easy, medium, hard }

extension DifficultyX on Difficulty {
  String get label => switch (this) {
    Difficulty.easy => 'Easy',
    Difficulty.medium => 'Medium',
    Difficulty.hard => 'Hard',
  };
  int get baseSpeedMs => switch (this) {
    Difficulty.easy => 220,
    Difficulty.medium => 160,
    Difficulty.hard => 110,
  };
  int get pointsPerFood => switch (this) {
    Difficulty.easy => 10,
    Difficulty.medium => 20,
    Difficulty.hard => 30,
  };
}

/// Pure game logic (Phase 05-08), unit-testable without Flutter.
class SnakeModel {
  SnakeModel({this.gridSize = 20, Random? random})
    : _random = random ?? Random() {
    reset();
  }
  final int gridSize;
  final Random _random;
  List<Point<int>> body = [];
  Direction direction = Direction.right;
  final List<Direction> _queue = [];
  Point<int> food = const Point(14, 10);
  int score = 0;
  bool gameOver = false;
  bool won = false;

  void reset() {
    body = [const Point(8, 10), const Point(7, 10), const Point(6, 10)];
    direction = Direction.right;
    _queue.clear();
    score = 0;
    gameOver = false;
    won = false;
    food = const Point(14, 10);
  }

  /// Queue a turn; reverse and same-direction turns are ignored.
  /// Queue prevents the classic quick double-turn self collision.
  void queueDirection(Direction next) {
    final last = _queue.isEmpty ? direction : _queue.last;
    if (next == last || next.isOpposite(last)) return;
    if (_queue.length < 3) _queue.add(next);
  }

  /// Advance one tick. Returns true when food was eaten.
  bool step({int pointsPerFood = 10}) {
    if (gameOver) return false;
    if (_queue.isNotEmpty) direction = _queue.removeAt(0);
    final d = direction.delta;
    final newHead = Point(body.first.x + d.x, body.first.y + d.y);
    if (newHead.x < 0 ||
        newHead.x >= gridSize ||
        newHead.y < 0 ||
        newHead.y >= gridSize) {
      gameOver = true;
      return false;
    }
    final eating = newHead == food;
    final bodyToCheck = eating ? body : body.sublist(0, body.length - 1);
    if (bodyToCheck.contains(newHead)) {
      gameOver = true;
      return false;
    }
    body.insert(0, newHead);
    if (eating) {
      score += pointsPerFood;
      if (body.length >= gridSize * gridSize) {
        won = true;
        gameOver = true;
      } else {
        generateFood();
      }
      return true;
    }
    body.removeLast();
    return false;
  }

  void generateFood() {
    final free = <Point<int>>[];
    for (var x = 0; x < gridSize; x++) {
      for (var y = 0; y < gridSize; y++) {
        final p = Point(x, y);
        if (!body.contains(p)) free.add(p);
      }
    }
    if (free.isEmpty) return;
    food = free[_random.nextInt(free.length)];
  }
}

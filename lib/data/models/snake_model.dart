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
}

/// Scoring: normal food is always 10 points; a golden bonus food
/// appears sometimes and is worth 50 points.
const int normalFoodPoints = 10;
const int bonusFoodPoints = 50;

/// A bonus food appears after every this many normal foods eaten.
const int bonusEveryFoods = 5;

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
  Point<int>? bonusFood;
  int bonusTicksLeft = 0;
  int bonusDurationSteps = 40;
  int foodsEaten = 0;
  int score = 0;
  bool gameOver = false;
  bool won = false;

  void reset() {
    body = [const Point(8, 10), const Point(7, 10), const Point(6, 10)];
    direction = Direction.right;
    _queue.clear();
    score = 0;
    foodsEaten = 0;
    bonusFood = null;
    bonusTicksLeft = 0;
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

  /// Advance one tick. Returns points gained this tick
  /// (0 = nothing eaten, 10 = normal food, 50 = bonus food).
  int step() {
    if (gameOver) return 0;
    if (_queue.isNotEmpty) direction = _queue.removeAt(0);
    final d = direction.delta;
    final newHead = Point(body.first.x + d.x, body.first.y + d.y);
    if (newHead.x < 0 ||
        newHead.x >= gridSize ||
        newHead.y < 0 ||
        newHead.y >= gridSize) {
      gameOver = true;
      return 0;
    }
    final eating = newHead == food;
    final eatingBonus = bonusFood != null && newHead == bonusFood;
    final bodyToCheck =
        (eating || eatingBonus) ? body : body.sublist(0, body.length - 1);
    if (bodyToCheck.contains(newHead)) {
      gameOver = true;
      return 0;
    }
    body.insert(0, newHead);
    var gained = 0;
    if (eating || eatingBonus) {
      gained = eatingBonus ? bonusFoodPoints : normalFoodPoints;
      score += gained;
      if (eatingBonus) {
        bonusFood = null;
        bonusTicksLeft = 0;
      }
      if (eating) {
        foodsEaten++;
        if (body.length < gridSize * gridSize) generateFood();
        if (foodsEaten % bonusEveryFoods == 0 && bonusFood == null) {
          generateBonusFood();
        }
      }
      if (body.length >= gridSize * gridSize) {
        won = true;
        gameOver = true;
      }
      return gained;
    }
    body.removeLast();
    // Bonus food expires if not eaten in time.
    if (bonusFood != null) {
      bonusTicksLeft--;
      if (bonusTicksLeft <= 0) {
        bonusFood = null;
        bonusTicksLeft = 0;
      }
    }
    return 0;
  }

  void generateBonusFood() {
    final free = <Point<int>>[];
    for (var x = 0; x < gridSize; x++) {
      for (var y = 0; y < gridSize; y++) {
        final p = Point(x, y);
        if (!body.contains(p) && p != food) free.add(p);
      }
    }
    if (free.isEmpty) return;
    bonusFood = free[_random.nextInt(free.length)];
    bonusTicksLeft = bonusDurationSteps;
  }

  void generateFood() {
    final free = <Point<int>>[];
    for (var x = 0; x < gridSize; x++) {
      for (var y = 0; y < gridSize; y++) {
        final p = Point(x, y);
        if (!body.contains(p) && p != bonusFood) free.add(p);
      }
    }
    if (free.isEmpty) return;
    food = free[_random.nextInt(free.length)];
  }
}

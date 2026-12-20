import 'dart:math';
import 'package:flutter_test/flutter_test.dart';
import 'package:snake_game/data/models/snake_model.dart';

void main() {
  group('SnakeModel movement', () {
    test('moves right by default, length unchanged without food', () {
      final m = SnakeModel(random: Random(1));
      final ate = m.step();
      expect(ate, isFalse);
      expect(m.body.first, const Point(9, 10));
      expect(m.body.length, 3);
      expect(m.score, 0);
    });

    test('reverse direction is prevented', () {
      final m = SnakeModel(random: Random(1));
      m.queueDirection(Direction.left);
      m.step();
      expect(m.body.first, const Point(9, 10)); // still moved right
    });

    test('quick double turn cannot reverse into itself', () {
      final m = SnakeModel(random: Random(1));
      m.queueDirection(Direction.up);
      m.queueDirection(Direction.left);
      m.step(); // up
      expect(m.body.first, const Point(8, 9));
      m.step(); // left (legal after up)
      expect(m.body.first, const Point(7, 9));
      expect(m.gameOver, isFalse);
    });

    test('wall collision ends game', () {
      final m = SnakeModel(random: Random(1));
      for (var i = 0; i < 20 && !m.gameOver; i++) {
        m.step();
      }
      expect(m.gameOver, isTrue);
    });

    test('self collision ends game', () {
      final m = SnakeModel(random: Random(1));
      m.body = [
        const Point(5, 5),
        const Point(5, 6),
        const Point(6, 6),
        const Point(6, 5),
        const Point(7, 5),
      ];
      m.direction = Direction.right; // head moves into (6,5) body
      m.step();
      expect(m.gameOver, isTrue);
    });
  });

  group('Food and score', () {
    test('eating food grows snake and adds points', () {
      final m = SnakeModel(random: Random(1));
      m.food = const Point(9, 10);
      final ate = m.step(pointsPerFood: 20);
      expect(ate, isTrue);
      expect(m.body.length, 4);
      expect(m.score, 20);
      expect(m.body.contains(m.food), isFalse);
    });

    test('generated food never spawns inside snake', () {
      final m = SnakeModel(random: Random(42));
      for (var i = 0; i < 200; i++) {
        m.generateFood();
        expect(m.body.contains(m.food), isFalse);
        expect(m.food.x, inInclusiveRange(0, 19));
        expect(m.food.y, inInclusiveRange(0, 19));
      }
    });

    test('difficulty points and speed ordering', () {
      expect(
        Difficulty.easy.pointsPerFood,
        lessThan(Difficulty.hard.pointsPerFood),
      );
      expect(
        Difficulty.hard.baseSpeedMs,
        lessThan(Difficulty.easy.baseSpeedMs),
      );
    });
  });
}

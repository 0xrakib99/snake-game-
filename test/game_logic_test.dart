import 'dart:math';
import 'package:flutter_test/flutter_test.dart';
import 'package:snake_game/data/models/snake_model.dart';

void main() {
  group('SnakeModel movement', () {
    test('moves right by default, length unchanged without food', () {
      final m = SnakeModel(random: Random(1));
      final gained = m.step();
      expect(gained, 0);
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
    test('eating normal food grows snake and adds 10 points', () {
      final m = SnakeModel(random: Random(1));
      m.food = const Point(9, 10);
      final gained = m.step();
      expect(gained, 10);
      expect(m.body.length, 4);
      expect(m.score, 10);
      expect(m.body.contains(m.food), isFalse);
    });

    test('bonus food appears after every 5th normal food, worth 50', () {
      final m = SnakeModel(random: Random(3));
      for (var i = 0; i < 5; i++) {
        final head = m.body.first;
        m.food = Point(head.x + 1, head.y);
        expect(m.step(), 10);
      }
      expect(m.score, 50);
      expect(m.bonusFood, isNotNull);
      expect(m.body.contains(m.bonusFood), isFalse);
      expect(m.bonusFood, isNot(m.food));
      // Teleport bonus in front of the snake and eat it.
      final head = m.body.first;
      m.bonusFood = Point(head.x + 1, head.y);
      final lenBefore = m.body.length;
      expect(m.step(), 50);
      expect(m.score, 100);
      expect(m.body.length, lenBefore + 1);
      expect(m.bonusFood, isNull);
    });

    test('bonus food expires if not eaten in time', () {
      final m = SnakeModel(random: Random(3));
      m.bonusDurationSteps = 3;
      m.generateBonusFood();
      expect(m.bonusFood, isNotNull);
      m.food = const Point(0, 0);
      m.step();
      m.step();
      expect(m.bonusFood, isNotNull);
      m.step();
      expect(m.bonusFood, isNull);
      expect(m.score, 0);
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

    test('difficulty speed ordering (points are flat 10/50)', () {
      expect(normalFoodPoints, 10);
      expect(bonusFoodPoints, 50);
      expect(
        Difficulty.hard.baseSpeedMs,
        lessThan(Difficulty.easy.baseSpeedMs),
      );
    });
  });
}

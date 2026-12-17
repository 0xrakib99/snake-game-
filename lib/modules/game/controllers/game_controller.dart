import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class GameController extends GetxController {
  final int gridSize = 20;

  final score = 0.obs;
  final bestScore = 0.obs;

  final isPaused = false.obs;
  final isGameOver = false.obs;

  final currentDirection = 'right'.obs;

  final snake = <Point<int>>[
    const Point(8, 10),
    const Point(7, 10),
    const Point(6, 10),
  ].obs;

  final food = const Point<int>(14, 10).obs;

  final Random random = Random();

  Timer? _gameTimer;

  final int gameSpeed = 160;

  @override
  void onInit() {
    super.onInit();
    startGame();
  }

  // START GAME
  void startGame() {
    _gameTimer?.cancel();

    isPaused.value = false;
    isGameOver.value = false;

    _gameTimer = Timer.periodic(
      Duration(milliseconds: gameSpeed),
          (_) => moveSnake(),
    );
  }

  // SNAKE MOVEMENT
  void moveSnake() {
    if (isPaused.value || isGameOver.value) return;

    final head = snake.first;

    int newX = head.x;
    int newY = head.y;

    switch (currentDirection.value) {
      case 'up':
        newY--;
        break;

      case 'down':
        newY++;
        break;

      case 'left':
        newX--;
        break;

      case 'right':
        newX++;
        break;
    }

    final newHead = Point<int>(newX, newY);

    final eatingFood = newHead == food.value;

    // WALL COLLISION
    if (newX < 0 ||
        newX >= gridSize ||
        newY < 0 ||
        newY >= gridSize) {
      gameOver();
      return;
    }

    // SELF COLLISION
    final bodyToCheck = eatingFood
        ? snake.toList()
        : snake.take(snake.length - 1).toList();

    if (bodyToCheck.contains(newHead)) {
      gameOver();
      return;
    }

    // MOVE SNAKE
    snake.insert(0, newHead);

    if (eatingFood) {
      score.value += 10;

      if (score.value > bestScore.value) {
        bestScore.value = score.value;
      }

      generateFood();
    } else {
      snake.removeLast();
    }
  }

  // FOOD GENERATION
  void generateFood() {
    Point<int> newFood;

    do {
      newFood = Point<int>(
        random.nextInt(gridSize),
        random.nextInt(gridSize),
      );
    } while (snake.contains(newFood));

    food.value = newFood;
  }

  // CHANGE DIRECTION
  void changeDirection(String direction) {
    if (isPaused.value || isGameOver.value) return;

    final current = currentDirection.value;

    // Prevent reverse movement
    if (current == 'up' && direction == 'down') return;
    if (current == 'down' && direction == 'up') return;
    if (current == 'left' && direction == 'right') return;
    if (current == 'right' && direction == 'left') return;

    currentDirection.value = direction;
  }

  // PAUSE GAME
  void pauseGame() {
    if (isGameOver.value) return;
    isPaused.value = true;
  }

  // RESUME GAME
  void resumeGame() {
    if (isGameOver.value) return;
    isPaused.value = false;
  }

  // TOGGLE PAUSE
  void togglePause() {
    if (isPaused.value) {
      resumeGame();
    } else {
      pauseGame();
    }
  }

  // GAME OVER
  void gameOver() {
    _gameTimer?.cancel();

    isGameOver.value = true;
    isPaused.value = false;

    Get.defaultDialog(
      title: 'GAME OVER',
      titleStyle: const TextStyle(
        color: Color(0xFFFF3B5C),
        fontSize: 24,
        fontWeight: FontWeight.bold,
      ),
      backgroundColor: const Color(0xFF111A21),
      content: Column(
        children: [
          const Icon(
            Icons.sentiment_dissatisfied_rounded,
            color: Color(0xFFFF3B5C),
            size: 65,
          ),
          const SizedBox(height: 12),
          const Text(
            'Better luck next time!',
            style: TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: 15),
          Obx(
                () => Text(
              'YOUR SCORE: ${score.value}',
              style: const TextStyle(
                color: Color(0xFF39FF75),
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
      textConfirm: 'PLAY AGAIN',
      confirmTextColor: Colors.black,
      buttonColor: const Color(0xFF39FF75),
      onConfirm: () {
        Get.back();
        resetGame();
      },
      barrierDismissible: false,
    );
  }

  // RESET GAME
  void resetGame() {
    _gameTimer?.cancel();

    score.value = 0;
    isPaused.value = false;
    isGameOver.value = false;

    currentDirection.value = 'right';

    snake.assignAll([
      const Point(8, 10),
      const Point(7, 10),
      const Point(6, 10),
    ]);

    food.value = const Point(14, 10);

    startGame();
  }

  @override
  void onClose() {
    _gameTimer?.cancel();
    super.onClose();
  }
}
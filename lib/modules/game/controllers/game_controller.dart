import 'dart:async';
import 'dart:math';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../../data/models/snake_model.dart';
import '../../../data/services/sound_service.dart';
import '../../../data/services/storage_service.dart';

/// Phase 09 controller. Logic lives in SnakeModel (pure, tested).
class GameController extends GetxController {
  StorageService get _storage => Get.find<StorageService>();
  SoundService get _sound => Get.find<SoundService>();

  final SnakeModel _model = SnakeModel();
  int get gridSize => _model.gridSize;

  final snake = <Point<int>>[].obs;
  final food = const Point<int>(14, 10).obs;
  final bonusFood = Rxn<Point<int>>();
  final bonusFraction = 0.0.obs;
  final lastGain = 0.obs;
  final gainKey = 0.obs;
  final score = 0.obs;
  final bestScore = 0.obs;
  final isPaused = false.obs;
  final isGameOver = false.obs;
  final isNewBest = false.obs;
  final difficultyLabel = ''.obs;

  Timer? _timer;
  Difficulty _difficulty = Difficulty.medium;

  int get _tickMs =>
      (_difficulty.baseSpeedMs / _storage.speedFactor).round().clamp(60, 400);

  @override
  void onInit() {
    super.onInit();
    bestScore.value = _storage.bestScore;
    resetGame();
  }

  void _sync() {
    snake.assignAll(_model.body);
    food.value = _model.food;
    bonusFood.value = _model.bonusFood;
    bonusFraction.value = _model.bonusDurationSteps == 0
        ? 0
        : _model.bonusTicksLeft / _model.bonusDurationSteps;
    score.value = _model.score;
  }

  void resetGame() {
    _timer?.cancel();
    _difficulty = _storage.difficulty;
    difficultyLabel.value = _difficulty.label;
    _model.bonusDurationSteps = (6000 / _tickMs).round().clamp(15, 120);
    _model.reset();
    lastGain.value = 0;
    isPaused.value = false;
    isGameOver.value = false;
    isNewBest.value = false;
    bestScore.value = _storage.bestScore;
    _sync();
    _timer = Timer.periodic(Duration(milliseconds: _tickMs), (_) => _tick());
  }

  void _tick() {
    if (isPaused.value || isGameOver.value) return;
    final gained = _model.step();
    _sync();
    if (gained > 0) {
      lastGain.value = gained;
      gainKey.value++;
      _sound.eat();
      if (_storage.vibrationOn) HapticFeedback.lightImpact();
      if (score.value > bestScore.value) {
        bestScore.value = score.value;
        isNewBest.value = true;
        _storage.saveBestScore(score.value);
      }
    }
    if (_model.gameOver) _onGameOver();
  }

  void _onGameOver() {
    _timer?.cancel();
    isGameOver.value = true;
    isPaused.value = false;
    if (score.value > _storage.bestScore) {
      _storage.saveBestScore(score.value);
      bestScore.value = score.value;
      isNewBest.value = true;
    }
    _sound.gameOver();
    if (_storage.vibrationOn) HapticFeedback.heavyImpact();
  }

  void changeDirection(Direction d) {
    if (isPaused.value || isGameOver.value) return;
    _model.queueDirection(d);
  }

  void togglePause() {
    if (isGameOver.value) return;
    isPaused.value = !isPaused.value;
    _sound.click();
  }

  void pauseGame() {
    if (!isGameOver.value) isPaused.value = true;
  }

  void resumeGame() => isPaused.value = false;

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }
}

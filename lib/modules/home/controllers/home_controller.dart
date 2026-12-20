import 'package:get/get.dart';
import '../../../app/routes/app_routes.dart';
import '../../../data/services/sound_service.dart';
import '../../../data/models/snake_model.dart';
import '../../../data/services/storage_service.dart';

class HomeController extends GetxController {
  final bestScore = 0.obs;
  final difficulty = Difficulty.medium.obs;
  final soundOn = true.obs;
  StorageService get _storage => Get.find<StorageService>();

  @override
  void onInit() {
    super.onInit();
    refreshBest();
    difficulty.value = _storage.difficulty;
    soundOn.value = _storage.soundOn;
  }

  void refreshBest() {
    bestScore.value = _storage.bestScore;
    difficulty.value = _storage.difficulty;
    soundOn.value = _storage.soundOn;
  }

  Future<void> setDifficulty(Difficulty d) async {
    difficulty.value = d;
    await _storage.setDifficulty(d);
    Get.find<SoundService>().click();
  }

  Future<void> toggleSound() async {
    soundOn.value = !soundOn.value;
    await _storage.setSoundOn(soundOn.value);
    if (soundOn.value) Get.find<SoundService>().click();
  }

  Future<void> onPlayGame() async {
    Get.find<SoundService>().click();
    await Get.toNamed(AppRoutes.game);
    refreshBest();
  }

  Future<void> onSettings() async {
    Get.find<SoundService>().click();
    await Get.toNamed(AppRoutes.settings);
    refreshBest();
  }

  void onHowToPlay() {
    Get.defaultDialog(
      title: 'HOW TO PLAY',
      middleText:
          'Swipe on the board or use the arrow buttons to control the snake.\n\n'
          'Eat food to grow: +10 points each.\n\n'
          'Sometimes a golden star appears for a few seconds: catch it for +50 points!\n\n'
          'Avoid the walls and your own body!',
      textConfirm: 'GOT IT',
      onConfirm: Get.back,
    );
  }
}

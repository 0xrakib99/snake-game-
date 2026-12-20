import 'package:get/get.dart';
import '../../../app/routes/app_routes.dart';
import '../../../data/services/sound_service.dart';
import '../../../data/services/storage_service.dart';

class HomeController extends GetxController {
  final bestScore = 0.obs;
  StorageService get _storage => Get.find<StorageService>();

  @override
  void onInit() {
    super.onInit();
    refreshBest();
  }

  void refreshBest() => bestScore.value = _storage.bestScore;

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
          'Eat the red food to grow and increase your score.\n\n'
          'Avoid the walls and your own body!',
      textConfirm: 'GOT IT',
      onConfirm: Get.back,
    );
  }
}

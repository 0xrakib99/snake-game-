import 'package:get/get.dart';

class HomeController extends GetxController {
  final bestScore = 0.obs;

  void onPlayGame() {
    Get.toNamed('/game');
  }

  void onSettings() {
    Get.toNamed('/settings');
  }

  void onHowToPlay() {
    Get.defaultDialog(
      title: 'HOW TO PLAY',
      middleText:
      'Swipe up, down, left or right to control the snake.\n\n'
          'Eat food to grow and increase your score.\n\n'
          'Avoid walls and your own body!',
      textConfirm: 'GOT IT',
      confirmTextColor: Get.theme.scaffoldBackgroundColor,
      onConfirm: Get.back,
    );
  }
}
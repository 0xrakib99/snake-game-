import 'package:get/get.dart';
import '../../../data/models/snake_model.dart';
import '../../../data/services/sound_service.dart';
import '../../../data/services/storage_service.dart';

class SettingsController extends GetxController {
  StorageService get _s => Get.find<StorageService>();
  final soundOn = true.obs;
  final vibrationOn = true.obs;
  final difficulty = Difficulty.medium.obs;
  final speedFactor = 1.0.obs;

  @override
  void onInit() {
    super.onInit();
    soundOn.value = _s.soundOn;
    vibrationOn.value = _s.vibrationOn;
    difficulty.value = _s.difficulty;
    speedFactor.value = _s.speedFactor;
  }

  Future<void> setSound(bool v) async {
    soundOn.value = v;
    await _s.setSoundOn(v);
    if (v) Get.find<SoundService>().click();
  }

  Future<void> setVibration(bool v) async {
    vibrationOn.value = v;
    await _s.setVibrationOn(v);
  }

  Future<void> setDifficulty(Difficulty d) async {
    difficulty.value = d;
    await _s.setDifficulty(d);
    Get.find<SoundService>().click();
  }

  Future<void> setSpeed(double v) async {
    speedFactor.value = v;
    await _s.setSpeedFactor(v);
  }

  String get speedLabel {
    final v = speedFactor.value;
    if (v < 0.9) return 'Slow';
    if (v > 1.15) return 'Fast';
    return 'Normal';
  }
}

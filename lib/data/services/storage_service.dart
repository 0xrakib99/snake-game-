import 'package:shared_preferences/shared_preferences.dart';
import '../models/snake_model.dart';

/// Phase 13 + 15 persistence.
class StorageService {
  StorageService(this._prefs);
  final SharedPreferences _prefs;
  static Future<StorageService> create() async =>
      StorageService(await SharedPreferences.getInstance());

  int get bestScore => _prefs.getInt('best_score') ?? 0;
  Future<void> saveBestScore(int v) => _prefs.setInt('best_score', v);

  bool get soundOn => _prefs.getBool('sound_on') ?? true;
  Future<void> setSoundOn(bool v) => _prefs.setBool('sound_on', v);

  bool get vibrationOn => _prefs.getBool('vibration_on') ?? true;
  Future<void> setVibrationOn(bool v) => _prefs.setBool('vibration_on', v);

  Difficulty get difficulty {
    final name = _prefs.getString('difficulty') ?? 'medium';
    return Difficulty.values.firstWhere(
      (d) => d.name == name,
      orElse: () => Difficulty.medium,
    );
  }

  Future<void> setDifficulty(Difficulty d) =>
      _prefs.setString('difficulty', d.name);

  /// Speed multiplier 0.7 (slow) .. 1.5 (fast), default 1.0.
  double get speedFactor => _prefs.getDouble('speed_factor') ?? 1.0;
  Future<void> setSpeedFactor(double v) =>
      _prefs.setDouble('speed_factor', v.clamp(0.7, 1.5));
}

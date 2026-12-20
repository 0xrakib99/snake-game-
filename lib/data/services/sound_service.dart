import 'package:audioplayers/audioplayers.dart';
import 'storage_service.dart';

/// Phase 14 sounds. Assets generated for this project (assets/sounds/).
class SoundService {
  SoundService(this._storage);
  final StorageService _storage;
  final AudioPlayer _player = AudioPlayer();

  Future<void> _play(String asset) async {
    if (!_storage.soundOn) return;
    try {
      await _player.stop();
      await _player.play(AssetSource(asset));
    } catch (_) {
      // Sound must never crash gameplay.
    }
  }

  Future<void> eat() => _play('sounds/eat.wav');
  Future<void> gameOver() => _play('sounds/game_over.wav');
  Future<void> click() => _play('sounds/click.wav');
}

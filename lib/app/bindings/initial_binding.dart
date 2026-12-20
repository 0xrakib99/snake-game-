import 'package:get/get.dart';
import '../../data/services/sound_service.dart';
import '../../data/services/storage_service.dart';

class InitialBinding extends Bindings {
  InitialBinding(this.storage);
  final StorageService storage;
  @override
  void dependencies() {
    Get.put<StorageService>(storage, permanent: true);
    Get.put<SoundService>(SoundService(storage), permanent: true);
  }
}

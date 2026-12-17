import 'package:get/get.dart';
import 'package:snake_game/modules/game/bindings/game_binding.dart';

import '../../modules/home/bindings/home_binding.dart';
import '../../modules/home/views/home_view.dart';
import '../../modules/game/views/game_view.dart';
import '../../modules/settings/views/settings_view.dart';
import 'app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.HOME,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: AppRoutes.GAME,
      page: () => const GameView(),
      binding: GameBinding(),
    ),
    GetPage(
      name: AppRoutes.SETTINGS,
      page: () => const SettingsView(),
    ),
  ];
}
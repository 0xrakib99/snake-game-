import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'app/bindings/initial_binding.dart';
import 'app/routes/app_pages.dart';
import 'app/routes/app_routes.dart';
import 'core/theme/app_theme.dart';
import 'data/services/storage_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  final storage = await StorageService.create();
  runApp(SnakeGameApp(storage: storage));
}

class SnakeGameApp extends StatelessWidget {
  const SnakeGameApp({super.key, required this.storage});
  final StorageService storage;
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Snake Game',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      initialBinding: InitialBinding(storage),
      initialRoute: AppRoutes.home,
      getPages: AppPages.pages,
    );
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../core/theme/app_theme.dart';
import '../controllers/settings_controller.dart';
import 'bindings/initial_binding.dart';
import 'routes/app_pages.dart';
import 'routes/app_routes.dart';

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  @override
  void initState() {
    super.initState();
    Get.put<SettingsController>(SettingsController(), permanent: true);
  }

  @override
  Widget build(BuildContext context) => Obx(() {
        final settings = Get.find<SettingsController>();
        return GetMaterialApp(
          title: 'IPTV Player',
          debugShowCheckedModeBanner: false,
          initialBinding: InitialBinding(),
          initialRoute: AppRoutes.onboarding,
          getPages: AppPages.pages,
          theme: AppTheme.light(),
          darkTheme: AppTheme.dark(),
          themeMode: settings.themeMode,
          defaultTransition: GetPlatform.isIOS ? Transition.cupertino : Transition.native,
        );
      });
}

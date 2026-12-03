import 'package:get/get.dart';

import '../../controllers/live_tv_controller.dart';
import '../../controllers/movies_controller.dart';
import '../../controllers/series_controller.dart';
import '../../controllers/settings_controller.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<LiveTvController>(LiveTvController(), permanent: true);
    Get.put<MoviesController>(MoviesController(), permanent: true);
    Get.put<SeriesController>(SeriesController(), permanent: true);
    Get.put<SettingsController>(SettingsController(), permanent: true);
  }
}

import 'package:get/get.dart';

import '../../controllers/home_controller.dart';
import '../../controllers/search_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeController>(HomeController.new);
    // Search is a child tab in the home shell; live, movies, and series are
    // provided permanently by InitialBinding.
    Get.lazyPut<SearchController>(SearchController.new);
  }
}

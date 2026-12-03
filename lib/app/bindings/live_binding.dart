import 'package:get/get.dart';

import '../../controllers/live_tv_controller.dart';

class LiveBinding extends Bindings {
  @override
  void dependencies() => Get.lazyPut<LiveTvController>(LiveTvController.new);
}

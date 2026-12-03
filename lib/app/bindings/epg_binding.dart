import 'package:get/get.dart';

import '../../controllers/epg_controller.dart';

class EpgBinding extends Bindings {
  @override
  void dependencies() => Get.lazyPut<EpgController>(EpgController.new);
}

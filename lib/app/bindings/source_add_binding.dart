import 'package:get/get.dart';

import '../../controllers/source_form_controller.dart';

class SourceAddBinding extends Bindings {
  @override
  void dependencies() => Get.lazyPut<SourceFormController>(SourceFormController.new);
}

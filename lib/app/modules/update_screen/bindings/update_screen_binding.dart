import 'package:get/get.dart';

import '../controllers/update_screen_controller.dart';

class UpdateScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<UpdateScreenController>(
      () => UpdateScreenController(),
    );
  }
}

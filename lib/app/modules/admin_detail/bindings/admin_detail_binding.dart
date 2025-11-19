import 'package:get/get.dart';

import '../controllers/admin_detail_controller.dart';

class AdminDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AdminDetailController>(
      () => AdminDetailController(),
    );
  }
}

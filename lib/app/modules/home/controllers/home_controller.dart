import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:get_cli_firebase/app/routes/app_pages.dart';

class HomeController extends GetxController {
  //TODO: Implement HomeController

  void logoutUser() async {
    await FirebaseAuth.instance.signOut();
    Get.offAllNamed(Routes.LOGIN);
  }


  final count = 0.obs;
  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    FirebaseAuth.instance
  .authStateChanges()
  .listen((User? user) {
    if (user == null) {
      print('User is currently signed out!');
      Get.offAndToNamed(Routes.LOGIN);
    } else {
      print('User is signed in!');
    }
  });
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  void increment() => count.value++;
}

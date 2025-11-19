import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:get_cli_firebase/app/routes/app_pages.dart' show Routes;

class LoginController extends GetxController {
  //TODO: Implement LoginController
  void loginUser({required String email,required String password}) async{
   try {
  final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
    email: email,
    password: password,
    
  );
  Get.offAndToNamed( Routes.HOME );
} on FirebaseAuthException catch (e) {
  print("error: ${e.code}");
  if (e.code == 'user-not-found') {
    print('No user found for that email.');
  } else if (e.code == 'wrong-password') {
    print('Wrong password provided for that user.');
  }
}catch(e){
    print("Error: $e  ");
  
  }
  }
}

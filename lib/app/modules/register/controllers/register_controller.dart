import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:get_cli_firebase/app/routes/app_pages.dart';

class RegisterController extends GetxController {
  //TODO: Implement RegisterController

  void registerUser({required String email, required String password}) async {
    try {
      final credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);
      Get.snackbar('Success', 'User registered successfully');
      Get.offAndToNamed(Routes.LOGIN);

    final user =credential.user;
    if (user != null) {
        // 2️⃣ Determine provider (for now, it's 'password')
        final providerId = user.providerData.isNotEmpty
            ? user.providerData[0].providerId
            : 'password';

        // 3️⃣ Add user info to Firestore
        await FirebaseFirestore.instance.collection('users').doc(user.uid).set({
          'email': user.email,
          
        });

        // 4️⃣ Show success message
        Get.snackbar('Success', 'User registered and added to Firestore');
      }


    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        print('The password provided is too weak.');
        Get.snackbar('Error', 'The password provided is too weak.');
      } else if (e.code == 'email-already-in-use') {
        print('The account already exists for that email.');
        Get.snackbar('Error', 'The account already exists for that email.');
      }
    } catch (e) {
      print(e);
    }
  }
}

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

class AddProductController extends GetxController {
  // TODO: Implement AddProductController

  Future<void> addProduct({
    required String name,
    required String desc,
    required String price,
    required String imageURL,
  }) async {
    await FirebaseFirestore.instance.collection('products').add({
                  'name': name,
                  'desc': desc,
                  'price': double.tryParse(price) ?? 0.0,
                  'imageURL': imageURL,
                }).then((value) {
                  Get.back();
                  Get.snackbar('Success', 'Product added successfully');
                });
  }
}

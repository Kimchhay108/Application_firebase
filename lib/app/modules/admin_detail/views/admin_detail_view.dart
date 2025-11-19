import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:get_cli_firebase/app/modules/admin_detail/controllers/admin_detail_controller.dart';
import 'package:get_cli_firebase/app/modules/update_screen/views/update_screen_view.dart';

class AdminDetailView extends GetView<AdminDetailController> {
  AdminDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    final String productId = Get.arguments;

    final Stream<DocumentSnapshot> _productStream =
        FirebaseFirestore.instance
            .collection('products')
            .doc(productId)
            .snapshots();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Product Detail'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () {
              // Navigate to update screen
              Get.to(() => UpdateScreenView(), arguments: productId);
            },
          ),
        ],
      ),
      body: StreamBuilder<DocumentSnapshot>(
        stream: _productStream,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Text('Something went wrong');
          }

          if (!snapshot.hasData ||
              snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          // Get product data
          Map<String, dynamic> data =
              snapshot.data!.data() as Map<String, dynamic>;

          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Image.network(data['imageURL'] ?? 'No Image'),
                const SizedBox(height: 20),
                Text(data['name'] ?? 'Nothings', style: const TextStyle(fontSize: 24)),
                const SizedBox(height: 10),
                Text(data['desc'] ?? 'None', style: const TextStyle(fontSize: 16)),
              ],
            ),
          );
        },
      ),
    );
  }
}

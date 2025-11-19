import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:get_cli_firebase/app/modules/product_detail/views/product_detail_view.dart';
import 'package:get_cli_firebase/app/routes/app_pages.dart';

import '../controllers/home_controller.dart';
import 'package:firebase_core/firebase_core.dart';

class HomeView extends GetView<HomeController> {
  HomeView({super.key});

  final Stream<QuerySnapshot> _productsStream =
      FirebaseFirestore.instance.collection('products').snapshots();
  @override
  Widget build(BuildContext context) {
    Get.put(HomeController());
    return Scaffold(
      appBar: AppBar(
        title: const Text('HomeView'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              controller.logoutUser();
            },
          ),
        ],
      ),

      body: GestureDetector(
        onTap: (){
         

        },
        child: StreamBuilder<QuerySnapshot>(
          stream: _productsStream,
          builder: (BuildContext context, AsyncSnapshot<QuerySnapshot> snapshot) {
            if (snapshot.hasError) {
              return const Text('Something went wrong');
            }
        
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Text("Loading");
            }
        
            return GridView(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.63,
              ),
              children:
                  snapshot.data!.docs
                      .map((DocumentSnapshot document) {
                        Map<String, dynamic> data =
                            document.data()! as Map<String, dynamic>;
                        return GestureDetector(
                          onTap: () {
                            Get.toNamed(Routes.PRODUCT_DETAIL, arguments: document.id);
                          },
                          child: Card(
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                children: [
                                  Image.network(data['imageURL'] ?? ''),
                                  Text(data['name'] ?? ''),
                                  Text(data['desc'] ?? '', maxLines: 3,),
                                ],
                              ),
                            ),
                          ),
                        );
                      })
                      .toList()
                      .cast(),
            );
          },
          
        ),
      ),
      
    );
  }
}

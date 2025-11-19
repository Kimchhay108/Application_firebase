import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/update_screen_controller.dart';

class UpdateScreenView extends GetView<UpdateScreenController> {
  const UpdateScreenView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('UpdateScreenView'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          TextFormField(
            decoration: const InputDecoration(
              labelText: 'Product Name',
            ),
          ),
          TextFormField(
            decoration: const InputDecoration(
              labelText: 'Product Description',
            ),
          ),
          TextFormField(
            decoration: const InputDecoration(
              labelText: 'Product Price',
            ),
          ),
          TextFormField(
            decoration: const InputDecoration(
              labelText: 'Product Image URL',
            ),
          ),
          


        ],
      )
    );
  }
}

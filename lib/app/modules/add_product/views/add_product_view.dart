import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/add_product_controller.dart';

class AddProductView extends GetView<AddProductController> {
  const AddProductView({super.key});
  @override
  Widget build(BuildContext context) {
    final _nameController = TextEditingController();
    final _descController = TextEditingController();
    final _priceController = TextEditingController();
    final _imageURLController = TextEditingController();
    return Scaffold(
      appBar: AppBar(
        title: const Text('AddProductView'),
        centerTitle: true,
      ),
      body:Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _nameController,
              decoration: InputDecoration(
                hintText: 'Product Name',
              ),
            ),
            TextField(
              controller: _descController,
              decoration: InputDecoration(
                hintText: 'Description',
              ),
            ),
            TextField(
              controller: _priceController,
              decoration: InputDecoration(
                hintText: 'Price',
              ),
              

            ),
            TextField(
              controller: _imageURLController,
              decoration: InputDecoration(
                hintText: 'Image URL',
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                final name = _nameController.text;
                final desc = _descController.text;
                final price = _priceController.text;
                final imageURL = _imageURLController.text;

                controller.addProduct(
                  name: name,
                  desc: desc,
                  price: price,
                  imageURL: imageURL,
                );

              },
              child: Text('Add Product'),
            ),
            
        
          ],
        ),
      )
    );
  }
}

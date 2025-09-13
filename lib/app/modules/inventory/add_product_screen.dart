import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myapp/app/data/models/product.dart';
import 'package:myapp/app/modules/inventory/controllers/add_product_controller.dart';

class AddProductScreen extends GetView<AddProductController> {
  const AddProductScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final productNameController = TextEditingController();
    final productSkuController = TextEditingController();
    final productQuantityController = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Product'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: productNameController,
              decoration: const InputDecoration(labelText: 'Product Name'),
            ),
            TextField(
              controller: productSkuController,
              decoration: const InputDecoration(labelText: 'Product SKU'),
            ),
            TextField(
              controller: productQuantityController,
              decoration: const InputDecoration(labelText: 'Quantity'),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                final newProduct = Product(
                  id: DateTime.now().toString(), // Temporary ID
                  name: productNameController.text,
                  sku: productSkuController.text,
                  quantity: int.tryParse(productQuantityController.text) ?? 0,
                );
                controller.addProduct(newProduct);
                Get.back(); // Go back to the inventory screen
              },
              child: const Text('Add Product'),
            ),
          ],
        ),
      ),
    );
  }
}

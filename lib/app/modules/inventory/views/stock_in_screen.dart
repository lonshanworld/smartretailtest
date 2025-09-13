import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myapp/app/data/models/product.dart';
import 'package:myapp/app/modules/inventory/controllers/stock_in_controller.dart';

class StockInScreen extends GetView<StockInController> {
  const StockInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Stock In'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Product selection dropdown
            Obx(() {
              return DropdownButtonFormField<Product>(
                value: controller.selectedProduct.value,
                hint: const Text('Select a Product'),
                items: controller.products.map((product) {
                  return DropdownMenuItem<Product>(
                    value: product,
                    child: Text(product.name),
                  );
                }).toList(),
                onChanged: (product) {
                  controller.selectedProduct.value = product;
                },
                validator: (value) => value == null ? 'Please select a product' : null,
              );
            }),
            const SizedBox(height: 16),
            TextField(
              controller: controller.quantityController,
              decoration: const InputDecoration(labelText: 'Quantity'),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () => controller.stockIn(),
              child: const Text('Add Stock'),
            ),
          ],
        ),
      ),
    );
  }
}

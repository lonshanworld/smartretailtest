import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myapp/app/data/models/product.dart';
import 'package:myapp/app/modules/inventory/inventory_controller.dart';

class StockInController extends GetxController {
  final InventoryController _inventoryController = Get.find<InventoryController>();

  final quantityController = TextEditingController();
  final Rxn<Product> selectedProduct = Rxn<Product>();

  List<Product> get products => _inventoryController.products;

  void stockIn() {
    if (selectedProduct.value != null && quantityController.text.isNotEmpty) {
      final quantity = int.tryParse(quantityController.text);
      if (quantity != null && quantity > 0) {
        _inventoryController.stockIn(selectedProduct.value!, quantity);
        Get.back(); // Go back to the inventory list
      } else {
        Get.snackbar('Error', 'Please enter a valid quantity.');
      }
    } else {
      Get.snackbar('Error', 'Please select a product and enter a quantity.');
    }
  }
}

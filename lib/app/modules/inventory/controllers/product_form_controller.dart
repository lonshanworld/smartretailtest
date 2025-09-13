import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myapp/app/data/models/product.dart';
import 'package:myapp/app/modules/inventory/inventory_controller.dart';

class ProductFormController extends GetxController {
  final InventoryController _inventoryController = Get.find<InventoryController>();

  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final skuController = TextEditingController();
  final descriptionController = TextEditingController();
  final priceController = TextEditingController();
  final quantityController = TextEditingController();

  final Product? productToEdit;

  bool get isEditing => productToEdit != null;

  ProductFormController({this.productToEdit});

  @override
  void onInit() {
    super.onInit();
    if (isEditing) {
      nameController.text = productToEdit!.name;
      skuController.text = productToEdit!.sku;
      descriptionController.text = productToEdit!.description ?? '';
      priceController.text = productToEdit!.price.toString();
      quantityController.text = productToEdit!.quantity.toString();
    }
  }

  void saveProduct() {
    if (formKey.currentState!.validate()) {
      final product = Product(
        id: isEditing ? productToEdit!.id : 0, // Let backend assign ID
        name: nameController.text,
        sku: skuController.text,
        description: descriptionController.text,
        price: double.parse(priceController.text),
        quantity: int.parse(quantityController.text),
      );

      if (isEditing) {
        _inventoryController.updateProduct(product);
      } else {
        _inventoryController.addProduct(product);
      }

      Get.back(); // Go back to the inventory list
    }
  }
}

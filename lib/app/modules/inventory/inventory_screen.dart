import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myapp/app/modules/checkout/checkout_controller.dart';
import 'package:myapp/app/modules/inventory/inventory_controller.dart';
import 'package:myapp/app/routes/app_routes.dart';

class InventoryScreen extends GetView<InventoryController> {
  const InventoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final checkoutController = Get.find<CheckoutController>();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Inventory'),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.products.isEmpty) {
          return const Center(child: Text('No products found.'));
        }

        return ListView.builder(
          itemCount: controller.products.length,
          itemBuilder: (context, index) {
            final product = controller.products[index];
            return ListTile(
              title: Text(product.name),
              subtitle: Text('SKU: ${product.sku}'),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('Qty: ${product.quantity}'),
                  IconButton(
                    icon: const Icon(Icons.add_shopping_cart),
                    onPressed: () {
                      checkoutController.addToCart(product);
                    },
                  ),
                ],
              ),
            );
          },
        );
      }),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Get.toNamed(Routes.ADD_PRODUCT);
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

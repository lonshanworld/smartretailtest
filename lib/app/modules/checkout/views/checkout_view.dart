import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myapp/app/routes/app_routes.dart';

import '../controllers/checkout_controller.dart';

class CheckoutView extends GetView<CheckoutController> {
  const CheckoutView({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController promoController = TextEditingController();
    final TextEditingController searchController = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Checkout'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: () => Get.toNamed(Routes.TRANSACTIONS),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [\n            // Search Bar
            Padding(
              padding: const EdgeInsets.only(bottom: 16.0),
              child: TextField(
                controller: searchController,
                onChanged: controller.searchProducts,
                decoration: InputDecoration(
                  hintText: 'Search for products...',
                  prefixIcon: const Icon(Icons.search),
                  border: const OutlineInputBorder(),
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.clear),
                    onPressed: () {
                      searchController.clear();
                      controller.clearSearch();
                    },
                  ),
                ),
              ),
            ),

            // Search Results
            Obx(() {
              if (controller.searchResults.isNotEmpty) {
                return Expanded(
                  child: ListView.builder(
                    itemCount: controller.searchResults.length,
                    itemBuilder: (context, index) {
                      final product = controller.searchResults[index];
                      return ListTile(
                        title: Text(product['name'] as String),
                        subtitle: Text('\$${(product['price'] as double).toStringAsFixed(2)}'),
                        onTap: () {
                          controller.addItem(product);
                          searchController.clear();
                          controller.clearSearch();
                        },
                      );
                    },
                  ),
                );
              } else {
                return const SizedBox.shrink();
              }
            }),

            // Order Summary
            Expanded(\n              flex: 2,\n              child: Obx(() => Container(\n                    padding: const EdgeInsets.all(16.0),\n                    decoration: BoxDecoration(\n                      border: Border.all(color: Colors.grey),\n                      borderRadius: BorderRadius.circular(8.0),\n                    ),\n                    child: Column(\n                      crossAxisAlignment: CrossAxisAlignment.start,\n                      children: [\n                        const Text(\n                          'Order Summary',\n                          style: TextStyle(\n                            fontSize: 18.0,\n                            fontWeight: FontWeight.bold,\n                          ),\n                        ),\n                        const SizedBox(height: 16.0),\n                        Expanded(\n                          child: ListView.builder(\n                            itemCount: controller.cartItems.length,\n                            itemBuilder: (context, index) {\n                              final item = controller.cartItems[index];\n                              return ListTile(\n                                leading: const Icon(Icons.shopping_cart),\n                                title: Text(item['name'] as String),\n                                trailing: Text('\$${(item['price'] as double).toStringAsFixed(2)}'),\n                              );\n                            },\n                          ),\n                        ),\n                      ],\n                    ),\n                  )),\n            ),\n            const SizedBox(height: 16.0),\n
            // Promotions and Discounts
            Container(\n              padding: const EdgeInsets.all(16.0),\n              decoration: BoxDecoration(\n                border: Border.all(color: Colors.grey),\n                borderRadius: BorderRadius.circular(8.0),\n              ),\n              child: Column(\n                crossAxisAlignment: CrossAxisAlignment.start,\n                children: [\n                  const Text(\n                    'Promotions & Discounts',\n                    style: TextStyle(\n                      fontSize: 18.0,\n                      fontWeight: FontWeight.bold,\n                    ),\n                  ),\n                  const SizedBox(height: 16.0),\n                  Row(\n                    children: [\n                      Expanded(\n                        child: TextField(\n                          controller: promoController,\n                          decoration: const InputDecoration(\n                            hintText: 'Enter promo code',\n                            border: OutlineInputBorder(),\n                          ),\n                        ),\n                      ),\n                      const SizedBox(width: 8.0),\n                      ElevatedButton(\n                        onPressed: () {\n                          controller.applyPromotion(promoController.text);\n                        },\n                        child: const Text('Apply'),\n                      ),\n                    ],\n                  ),\n                ],\n              ),\n            ),\n            const SizedBox(height: 16.0),\n
            // Payment Information
            Container(\n              padding: const EdgeInsets.all(16.0),\n              decoration: BoxDecoration(\n                border: Border.all(color: Colors.grey),\n                borderRadius: BorderRadius.circular(8.0),\n              ),\n              child: Column(\n                crossAxisAlignment: CrossAxisAlignment.start,\n                children: [\n                  const Text(\n                    'Payment Information',\n                    style: TextStyle(\n                      fontSize: 18.0,\n                      fontWeight: FontWeight.bold,\n                    ),\n                  ),\n                  const SizedBox(height: 16.0),\n                  Obx(() => DropdownButtonFormField<String>(\n                        value: controller.paymentMethod.value,\n                        items: ['Cash', 'Card', 'Mobile Pay']\n                            .map((method) => DropdownMenuItem(\n                                  value: method,\n                                  child: Text(method),\n                                ))\n                            .toList(),\n                        onChanged: (value) {\n                          if (value != null) {\n                            controller.setPaymentMethod(value);\n                          }\n                        },\n                        decoration: const InputDecoration(\n                          labelText: 'Payment Method',\n                          border: OutlineInputBorder(),\n                        ),\n                      )),\n                ],\n              ),\n            ),\n            const SizedBox(height: 24.0),\n
            // Total Calculation
            Obx(() => Column(\n                  crossAxisAlignment: CrossAxisAlignment.stretch,\n                  children: [\n                    Text(\n                      'Subtotal: \$${controller.subtotal.toStringAsFixed(2)}',\n                      style: const TextStyle(fontSize: 16.0),\n                    ),\n                    Text(\n                      'Discount: -\$${controller.discount.toStringAsFixed(2)}',\n                      style: const TextStyle(fontSize: 16.0, color: Colors.green),\n                    ),\n                    const Divider(),\n                    Text(\n                      'Total: \$${controller.total.toStringAsFixed(2)}',\n                      style: const TextStyle(\n                        fontSize: 20.0,\n                        fontWeight: FontWeight.bold,\n                      ),\n                    ),\n                  ],\n                )),\n            const SizedBox(height: 24.0),\n
            // Action Buttons
            Row(\n              children: [\n                Expanded(\n                  child: ElevatedButton.icon(\n                    onPressed: controller.scanBarcode,\n                    icon: const Icon(Icons.qr_code_scanner),\n                    label: const Text('Scan Barcode'),\n                    style: ElevatedButton.styleFrom(\n                      padding: const EdgeInsets.symmetric(vertical: 16.0),\n                    ),\n                  ),\n                ),\n                const SizedBox(width: 16.0),\n                Expanded(\n                  child: ElevatedButton(\n                    onPressed: controller.completeSale,\n                    style: ElevatedButton.styleFrom(\n                      padding: const EdgeInsets.symmetric(vertical: 16.0),\n                    ),\n                    child: const Text(\n                      'Complete Sale',\n                      style: TextStyle(fontSize: 18.0),\n                    ),\n                  ),\n                ),\n              ],\n            ),\n          ],\n        ),\n      ),\n    );\n  }\n}

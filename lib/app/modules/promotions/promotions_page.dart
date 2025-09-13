import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myapp/app/modules/promotions/promotions_controller.dart';
import 'package:myapp/app/modules/promotions/widgets/add_edit_promotion.dart';

class PromotionsPage extends GetView<PromotionsController> {
  const PromotionsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Promotions & Sales'),
        centerTitle: true,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        if (controller.promotions.isEmpty) {
          return const Center(child: Text('No promotions found.'));
        }
        return ListView.builder(
          itemCount: controller.promotions.length,
          itemBuilder: (context, index) {
            final promotion = controller.promotions[index];
            return Card(
              margin: const EdgeInsets.all(8.0),
              child: ListTile(
                title: Text(promotion.name),
                subtitle: Text(promotion.description),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.edit),
                      onPressed: () => Get.to(() => AddEditPromotionPage(promotion: promotion)),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete),
                      onPressed: () => controller.deletePromotion(promotion.id),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.to(() => const AddEditPromotionPage()),
        child: const Icon(Icons.add),
      ),
    );
  }
}

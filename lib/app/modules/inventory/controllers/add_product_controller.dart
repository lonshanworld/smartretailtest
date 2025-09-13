import 'package:get/get.dart';
import 'package:myapp/app/data/models/product.dart';
import 'package:myapp/app/modules/inventory/inventory_controller.dart';

class AddProductController extends GetxController {
  final InventoryController _inventoryController = Get.find<InventoryController>();

  void addProduct(Product product) {
    _inventoryController.addProduct(product);
  }
}

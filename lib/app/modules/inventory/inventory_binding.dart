import 'package:get/get.dart';
import 'package:myapp/app/data/services/api_service.dart';
import 'package:myapp/app/modules/checkout/checkout_controller.dart';
import 'package:myapp/app/modules/inventory/inventory_controller.dart';

class InventoryBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<InventoryController>(() => InventoryController());
    Get.lazyPut<ApiService>(() => ApiService());
    Get.lazyPut<CheckoutController>(() => CheckoutController());
  }
}

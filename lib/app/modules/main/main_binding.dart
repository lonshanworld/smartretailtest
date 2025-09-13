import 'package:get/get.dart';
import 'package:myapp/app/modules/home/home_controller.dart';
import 'package:myapp/app/modules/inventory/inventory_controller.dart';
import 'package:myapp/app/modules/main/main_controller.dart';

class MainBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MainController>(() => MainController());
    Get.lazyPut<HomeController>(() => HomeController());
    Get.lazyPut<InventoryController>(() => InventoryController());
  }
}

import 'package:get/get.dart';
import 'package:myapp/app/modules/hardware/hardware_controller.dart';

class HardwareBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HardwareController>(
      () => HardwareController(),
    );
  }
}
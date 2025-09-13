import 'package:get/get.dart';
import 'package:myapp/app/modules/staff/staff_controller.dart';

class StaffBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<StaffController>(() => StaffController());
  }
}

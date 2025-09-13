import 'package:get/get.dart';
import 'package:myapp/app/data/services/notification_service.dart';
import 'package:myapp/app/modules/notifications/notification_controller.dart';

class NotificationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<NotificationController>(
      () => NotificationController(),
    );
    Get.put(NotificationService());
  }
}

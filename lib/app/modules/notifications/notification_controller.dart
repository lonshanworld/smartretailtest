import 'package:get/get.dart';
import 'package:myapp/app/data/services/notification_service.dart';

class NotificationController extends GetxController {
  final NotificationService _notificationService = Get.find();

  RxList get notifications => _notificationService.notifications;

  void markAsRead(notification) {
    _notificationService.markAsRead(notification);
  }

  void removeNotification(notification) {
    _notificationService.removeNotification(notification);
  }
}

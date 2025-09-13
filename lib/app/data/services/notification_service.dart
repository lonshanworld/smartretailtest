import 'package:get/get.dart';
import 'package:myapp/app/data/models/notification_model.dart';

class NotificationService extends GetxService {
  final RxList<AppNotification> notifications = <AppNotification>[].obs;

  void addNotification(AppNotification notification) {
    notifications.add(notification);
  }

  void removeNotification(AppNotification notification) {
    notifications.remove(notification);
  }

  void markAsRead(AppNotification notification) {
    final index = notifications.indexOf(notification);
    if (index != -1) {
      notifications[index] = notification.copyWith(isRead: true);
    }
  }

  int get unreadCount => notifications.where((n) => !n.isRead).length;
}

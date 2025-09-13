import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myapp/app/data/models/notification_model.dart';
import 'package:myapp/app/modules/notifications/notification_controller.dart';

class NotificationScreen extends GetView<NotificationController> {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
      ),
      body: Obx(() {
        if (controller.notifications.isEmpty) {
          return const Center(
            child: Text('No notifications'),
          );
        }
        return ListView.builder(
          itemCount: controller.notifications.length,
          itemBuilder: (context, index) {
            final AppNotification notification = controller.notifications[index];
            return ListTile(
              title: Text(notification.title),
              subtitle: Text(notification.body),
              trailing: notification.isRead
                  ? null
                  : const Icon(Icons.new_releases, color: Colors.blue),
              onTap: () => controller.markAsRead(notification),
              onLongPress: () => controller.removeNotification(notification),
            );
          },
        );
      }),
    );
  }
}

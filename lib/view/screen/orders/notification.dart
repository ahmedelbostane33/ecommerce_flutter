import 'package:ecommercee/controller/notification_controller.dart';
import 'package:ecommercee/core/class/statusrequest.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});

  @override
    Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("الإشعارات"),
      ),
      body: GetBuilder<NotificationController>(
        builder: (controller) {
          if (controller.statusRequest == StatusRequest.loading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (controller.data.isEmpty) {
            return const Center(child: Text("لا توجد إشعارات"));
          }

          return ListView.builder(
            itemCount: controller.data.length,
            itemBuilder: (context, index) {
              final notif = controller.data[index];

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                child: ListTile(
                  title: Text(
                    notif['title'] ?? '',
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    notif['body'] ?? '',
                    style: const TextStyle(fontSize: 14),
                  ),
                  trailing: notif['is_read'] == 0
                      ? const Icon(Icons.mark_email_unread, color: Colors.red)
                      : const Icon(Icons.mark_email_read, color: Colors.green),
                  onTap: () {
                    if (notif['type'] == "order") {
                      Get.toNamed("/orderdetails", arguments: {
                        "orderid": notif['order_id'],
                      });
                    }
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
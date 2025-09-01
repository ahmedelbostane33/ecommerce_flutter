import 'package:ecommercee/controller/auth/admin/AdminAuth/AdminCrud/AdminDashboard_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CardOrdersState extends StatelessWidget {
  const CardOrdersState({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AdmindashboardController());

    const statusNames = {
      0: {
        "label": "معلقة",
        "color": Colors.orange,
        "icon": Icons.hourglass_empty
      },
      1: {
        "label": "قبول الأدمن",
        "color": Colors.blue,
        "icon": Icons.verified_user
      },
      2: {
        "label": "قبول المندوب",
        "color": Colors.teal,
        "icon": Icons.person_pin
      },
      3: {
        "label": "جاري التوصيل",
        "color": Colors.purple,
        "icon": Icons.delivery_dining
      },
      4: {
        "label": "تم التوصيل",
        "color": Colors.green,
        "icon": Icons.check_circle
      },
      5: {
        "label": "تم التحصيل",
        "color": Colors.indigo,
        "icon": Icons.attach_money
      },
      6: {
        "label": "ملغية",
        "color": Colors.red,
        "icon": Icons.cancel
      },
    };

    return Card(
      color: Colors.grey[900],
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Obx(() {
          if (controller.isLoading.value) {
            return const Center(child: CircularProgressIndicator());
          }

          if (controller.dashboardModel.isEmpty ||
              controller.dashboardModel[0].ordersByStatus.isEmpty) {
            return const Text("No orders Found",
                style: TextStyle(color: Colors.white70));
          }

          final ordersByStatus = controller.dashboardModel[0].ordersByStatus;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Orders By Status",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 10),

              // نعرض كل status والطلبات اللي تحته
              ...ordersByStatus.map((group) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "الحالة: ${group.status} (${group.total})",
                      style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: Colors.orangeAccent),
                    ),
                    const SizedBox(height: 6),
                    ...group.orders.map((order) {
                      final status = statusNames[order.status];
                      final statusLabel = status?["label"] ?? "غير معروف";
                      final statusColor =
                          status?["color"] as Color? ?? Colors.grey;
                      final statusIcon =
                          status?["icon"] as IconData? ?? Icons.help;

                      return Card(
                        color: Colors.grey[850],
                        margin: const EdgeInsets.symmetric(vertical: 4),
                        child: ListTile(
                          leading: Icon(statusIcon, color: statusColor),
                          title: Text(
                            "Order #${order.id} - $statusLabel",
                            style: TextStyle(
                                color: statusColor,
                                fontWeight: FontWeight.bold,
                                fontSize: 14),
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Client: ${order.user?.name ?? '---'}",
                                  style:
                                      const TextStyle(color: Colors.white70)),
                              Text("Email: ${order.user?.email ?? '---'}",
                                  style:
                                      const TextStyle(color: Colors.white70)),
                              Text(
                                "Address: ${order.user?.addresses.isNotEmpty == true ? order.user!.addresses[0].fullAddress : "---"}",
                                style: const TextStyle(color: Colors.white70),
                              ),
                              Text("Phone: ${order.user?.phone ?? '---'}",
                                  style:
                                      const TextStyle(color: Colors.white70)),
                              Text("Delivery: ${order.delivery?.name ?? '---'}",
                                  style:
                                      const TextStyle(color: Colors.white70)),
                              Text("Total: ${order.total} EGP",
                                  style: const TextStyle(
                                      color: Colors.greenAccent)),
                            ],
                          ),
                        ),
                      );
                    })
                  ],
                );
              }),
            ],
          );
        }),
      ),
    );
  }
}

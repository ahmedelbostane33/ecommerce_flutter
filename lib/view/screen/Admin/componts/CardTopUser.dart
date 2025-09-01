import 'package:ecommercee/controller/auth/admin/AdminAuth/AdminCrud/AdminDashboard_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CardTopUser extends StatelessWidget {
  const CardTopUser({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AdmindashboardController());

    return Card(
      color: Colors.grey[900], // لون غامق
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Obx(() {
          if (controller.isLoading.value) {
            return const Center(child: CircularProgressIndicator());
          }

          if (controller.dashboardModel.isEmpty ||
              controller.dashboardModel[0].topUsers.isEmpty) {
            return const Text("No Top Users Found",
                style: TextStyle(color: Colors.white70));
          }

          final topUser = controller.dashboardModel[0].topUsers[0];

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Top User",
                style: TextStyle(
                  fontSize: 16, 
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 12,
                runSpacing: 6,
                children: [
                  InfoItem(label: "ID", value: "${topUser.userId}"),
                  InfoItem(label: "Name", value: topUser.name),
                  InfoItem(label: "Total Orders", value: "${topUser.totalOrders}"),
                  InfoItem(label: "Total Spent", value: "${topUser.totalSpent}"),
                  InfoItem(label: "Email", value: topUser.email),
                  InfoItem(label: "Phone", value: topUser.phone),
                  InfoItem(label: "City", value: topUser.city),
                  InfoItem(label: "Street", value: topUser.street),
                ],
              ),
            ],
          );
        }),
      ),
    );
  }
}

class InfoItem extends StatelessWidget {
  final String label;
  final String value;

  const InfoItem({super.key, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 130, // أصغر شوية
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 11, 
              color: Colors.white70, // لون أفتح للـ label
            ),
          ),
          const SizedBox(height: 1),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis, // عشان النص الطويل يتقص
            style: const TextStyle(
              fontSize: 13, 
              fontWeight: FontWeight.w500,
              color: Colors.white, // لون أوضح للقيمة
            ),
          ),
        ],
      ),
    );
  }
}

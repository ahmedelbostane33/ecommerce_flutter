import 'package:ecommercee/controller/auth/admin/AdminAuth/AdminCrud/AdminDashboard_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CardTopRated extends StatelessWidget {
  const CardTopRated({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AdmindashboardController());

    return Card(
      color: Colors.grey[900], // لون غامق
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
              controller.dashboardModel[0].newItems.isEmpty) {
            return const Text("No Top items Found",
                style: TextStyle(color: Colors.white70));
          }

          final TopRated = controller.dashboardModel[0].topRated[0];

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Top Rated Items",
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
                  InfoItem(label: "ID", value: "${TopRated.id}"),
                  InfoItem(label: "Name", value: TopRated.name),
                  InfoItem(label: "Price", value: "${TopRated.price}"),
                  InfoItem(label: "Count", value: "${TopRated.count}"),
                  InfoItem(label: "Rating", value: TopRated.averageRating.toStringAsFixed(1)),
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
      width: 140,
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

import 'package:ecommercee/controller/auth/admin/AdminAuth/AdminCrud/AdminOrders_controller.dart';
import 'package:ecommercee/view/screen/Admin/componts/CardOrders.dart';
import 'package:ecommercee/view/screen/Admin/componts/header.dart';
import 'package:ecommercee/view/screen/Admin/componts/sidebar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OrdersPage extends StatelessWidget {
  const OrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(AdminOrdersController());

    return Scaffold(
      backgroundColor: const Color(0xFF1E1E2C), // لون خلفية هادي
      body: GetBuilder<AdminOrdersController>(
        builder: (controller) {
          if (controller.isLoading) {
            return const Center(child: CircularProgressIndicator());
          } else {
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Sidebar
                Container(
                  width: 200,
                  color: Colors.grey[900],
                  child: const SideBar(),
                ),

                // Main Content
                Expanded(
                  flex: 5,
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Header(),
                          const SizedBox(height: 20),
                          Text(
                            "All Orders",
                            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                          const SizedBox(height: 20),
                          // هنا بنعرض الطلبات اللي جايه من الكنترولر
                          CardOrder(order: controller.orders),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            );
          }
        },
      ),
    );
  }
}

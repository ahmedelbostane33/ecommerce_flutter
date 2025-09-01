import 'package:ecommercee/constants.dart';
import 'package:ecommercee/controller/auth/admin/AdminAuth/AdminCrud/AdminDashboard_controller.dart';
import 'package:ecommercee/responsive.dart';
import 'package:ecommercee/view/screen/Admin/componts/CardDashboard.dart';
import 'package:ecommercee/view/screen/Admin/componts/CardNewitem.dart';
import 'package:ecommercee/view/screen/Admin/componts/CardOrderState.dart';
import 'package:ecommercee/view/screen/Admin/componts/CardTopRated.dart';
import 'package:ecommercee/view/screen/Admin/componts/CardTopSelling.dart';
import 'package:ecommercee/view/screen/Admin/componts/CardTopUser.dart';
import 'package:ecommercee/view/screen/Admin/componts/header.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // تعريف الـ controller
    final controller = Get.put(AdmindashboardController());

    return SafeArea(
      child: SingleChildScrollView(
        primary: false,
        padding: const EdgeInsets.all(defaultPadding),
        child: Column(
          children: [
            const Header(),
            const SizedBox(height: defaultPadding),

        
            Obx(() {
              if (controller.isLoading.value) {
                return const Center(child: CircularProgressIndicator());
              }

              if (controller.dashboardModel.isEmpty) {
                return const Center(child: Text("No Data"));
              }

         
              final data = controller.dashboardModel[0];

              return Row(
                children: [
                  Expanded(
                    child: DashboardCard(
                      title: "Total Orders",
                      value: "${data.totalOrders}",
                      percentage: "+2% from last quarter",
                      changeText: '',
                      icon: Icons.shopping_cart,
                    ),
                  ),
                  const SizedBox(width: defaultPadding),
                  Expanded(
                    child: DashboardCard(
                      title: "Total Users",
                      value: "${data.totalUsers}",
                      percentage: "+15% from last quarter",
                      changeText: '',
                      icon: Icons.person,
                    ),
                  ),
                  const SizedBox(width: defaultPadding),
                  Expanded(
                    child: DashboardCard(
                      title: "Total Products",
                      value: "${data.totalItems}",
                      percentage: "+2% from last quarter",
                      changeText: '',
                      icon: Icons.inventory,
                    ),
                  ),
                  const SizedBox(width: defaultPadding),
                  Expanded(
                    child: DashboardCard(
                      title: " Total Sales",
                      value: "${data.totalSales}",
                      percentage: "+5% from last quarter",
                      changeText: '',
                      icon: Icons.category,
                    ),
                  ),
                ],
              );
            }),



         


            SizedBox(
             height: MediaQuery.of(context).size.height * 0.3, // 30% من الشاشة
             width: double.infinity,
              // child: CustomersPage(),
              child: CardTopUser(),
            ),

            //state order
            SizedBox(
           
              width: double.infinity,
              child: CardOrdersState(),
            ),

            const SizedBox(height: defaultPadding),

            // 🛒 Top Selling Item
             SizedBox(
             height: MediaQuery.of(context).size.height * 0.3, // 30% من الشاشة
            width: double.infinity,
             
              child: CardTopSelling(),
            ),
            // 🏆 Top Rated Item
            SizedBox(
             height: MediaQuery.of(context).size.height * 0.3, // 30% من الشاشة
             width: double.infinity,
              child: CardTopRated(),
            ),

         // 🛍️ New Item
            SizedBox(
             height: MediaQuery.of(context).size.height * 0.3, // 30% من الشاشة
             width: double.infinity,
              child: CardNewItems(),
            ),






            if (Responsive.isMobile(context))
              const SizedBox(height: defaultPadding),
          ],
        ),
      ),
    );
  }
}

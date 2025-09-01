import 'package:ecommercee/view/screen/Admin/AdminPage/AdminDashboardScreen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SideBar extends StatelessWidget {
  const SideBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: const Color(0xFF2A2D3E),
      child: SingleChildScrollView(
        child: Column(
          children: [
            DrawerHeader(
              child: Image.asset(
                'assets/AdminDashboard/images/logo.png',
                // لو اللوجو SVG أبيض، مش ضروري
              ),
            ),
            DrawerListTile(
              title: "Dashboard",
              svgSrc: "assets/AdminDashboard/icons/menu_dashbord.svg",
              press: () {
                Get.toNamed("/adminDashboard");
              },
            ),
            DrawerListTile(
              title: "products",
              svgSrc: "assets/AdminDashboard/icons/menu_store.svg",
              press: () {
                Get.toNamed("/adminDashboardProducts");
              },
            ),
            DrawerListTile(
              title: "categories",
              svgSrc: "assets/AdminDashboard/icons/Documents.svg",
              press: () {
                Get.toNamed("/adminDashboardcatgories");
              },
            ),

            DrawerListTile(
              title: "orders",
              svgSrc: "assets/AdminDashboard/icons/menu_notification.svg",
              press: () {
                Get.toNamed("/adminDashboardOrders");
              },
            ),

            DrawerListTile(
              title: "notifications",
              svgSrc: "assets/AdminDashboard/icons/menu_notification.svg",
              press: () {},
            ),
            DrawerListTile(
              title: "users",
              svgSrc: "assets/AdminDashboard/icons/menu_setting.svg",
              press: () {},
            ),
            DrawerListTile(
              title: "settings",
              svgSrc: "assets/AdminDashboard/icons/menu_setting.svg",
              press: () {},
            ),

            // ممكن تضيف باقي العناصر هنا...
          ],
        ),
      ),
    );
  }
}

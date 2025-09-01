import 'package:ecommercee/controller/delivery/homeDelivery_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class Deliverynotifications extends StatelessWidget {
  const Deliverynotifications({super.key});

  @override
  Widget build(BuildContext context) {
    HomeDeliveryController controller = Get.put(HomeDeliveryController());
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        backgroundColor: Colors.blue,
      ),
      body: Obx(() => ListView.builder(
        itemCount: controller.notifications.length,
        itemBuilder: (context, index) {
          var notification = controller.notifications[index];
          return ListTile(
            title: Text(notification.title),
            subtitle: Text(notification.body),
          );
        },
      )),







      bottomNavigationBar: GetBuilder<HomeDeliveryController>(
  builder: (controller) {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed, // أو shifting حسب التصميم
      currentIndex: controller.currentIndex,
      onTap: (index) => controller.changeTab(index),

      // 🎨 ألوان النصوص والأيقونات
      selectedItemColor: Colors.deepPurple,
      unselectedItemColor: Colors.grey,
      backgroundColor: Colors.white,

      // 🎨 حجم النص
      selectedLabelStyle: const TextStyle(
        fontWeight: FontWeight.bold,
        fontSize: 14,
      ),
      unselectedLabelStyle: const TextStyle(
        fontSize: 12,
      ),

      // 🎨 حجم الأيقونات
      iconSize: 20,
      selectedFontSize: 14,
      unselectedFontSize: 12,

      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: 'الرئيسية',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.add_task),
          label: 'الموافق عليها',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person),
          label: 'الملف',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.notifications),
          label: 'الإشعارات',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.monetization_on),
          label: 'نقدية',
        ),
        
        BottomNavigationBarItem(
          icon: Icon(Icons.star_rate_outlined),
          label: 'التقييم',
        ),
      ],
    );
  },
),

    );
  }
}
import 'package:ecommercee/controller/test_controller.dart';
import 'package:ecommercee/core/class/statusrequest.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
// ignore: depend_on_referenced_packages
import 'package:lottie/lottie.dart';

class TestView extends StatelessWidget {
  const TestView({super.key});

  @override
  Widget build(BuildContext context) {
    // وضع المتحكم في الذاكرة باستخدام Get.put
    Get.put(TestController());
    return Scaffold(
      appBar: AppBar(title: const Text("Title")),
      body: GetBuilder<TestController>(
        builder: (controller) {
          if (controller.statusRequest == StatusRequest.loading) {
            return Center(
              child: Lottie.asset('assets/lottie/loading.json', height: 200, width: 200),
            );
          } else if (controller.statusRequest == StatusRequest.offlinefailure) {
            return const Center(child: Text("Offline Failure"));
          } else if (controller.statusRequest == StatusRequest.serverfailure) {
            return const Center(child: Text("Server Failure"));
          } else {
            // عرض قائمة البيانات بشكل منفرد لكل عنصر
            return ListView.builder(
              itemCount: controller.data.length,
              itemBuilder: (context, index) {
                final item = controller.data[index];
                // هنا نقوم بتنسيق العنصر كما نريد؛ على سبيل المثال،
                // إذا كانت البيانات عبارة عن Map تحتوي على عناصر مثل name و email
                return ListTile(
                  title: Text(item['name']?.toString() ?? 'No Name'),
                  subtitle: Text(item['email']?.toString() ?? 'No Email'),
                );
              },
            );
          }
        },
      ),
    );
  }
}

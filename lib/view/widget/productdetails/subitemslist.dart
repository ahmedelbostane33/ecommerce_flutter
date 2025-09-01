
import 'package:ecommercee/controller/productdetails_controller.dart';
import 'package:ecommercee/core/constant/color.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SubitemsList extends GetView<ProductDetailsControllerImp> {
  const SubitemsList({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: List.generate(
          controller.subItems.length,
          (index) => GestureDetector(
            onTap: () => controller.changeActive(index), // لو عندك فانكشن لتغيير اللون
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.only(right: 12),
              alignment: Alignment.center,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              height: 60,
              width: 90,
              decoration: BoxDecoration(
                color: controller.subItems[index]['active'] == "1"
                    ? AppColor.primaryColor
                    : Colors.white,
                border: Border.all(
                  color: AppColor.primaryColor.withOpacity(0.7),
                  width: controller.subItems[index]['active'] == "1" ? 2 : 1,
                ),
                borderRadius: BorderRadius.circular(15),
                boxShadow: controller.subItems[index]['active'] == "1"
                    ? [
                        BoxShadow(
                          color: AppColor.primaryColor.withOpacity(0.3),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        )
                      ]
                    : [],
              ),
              child: Text(
                controller.subItems[index]['name'],
                style: TextStyle(
                  color: controller.subItems[index]['active'] == "1"
                      ? Colors.white
                      : AppColor.primaryColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

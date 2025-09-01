import 'package:ecommercee/core/constant/color.dart';
import 'package:ecommercee/data/datasource/static/static.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ecommercee/controller/onboarding_controller.dart';

class CustomDotControllerOnBoarding extends StatelessWidget {
  const CustomDotControllerOnBoarding({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<OnBoardingControllerImp>(
      builder: (controller) => Row(
        mainAxisAlignment: MainAxisAlignment.center, // Centering the dots
        children: [
          ...List.generate(
            onBoardingList.length,
            (index) => AnimatedContainer(
              margin: const EdgeInsets.only(right: 5),
              duration: const Duration(milliseconds: 900),
              width: controller.currentPage == index ? 20 : 6, // Dynamic width
              height: 6, // Fixed height
              decoration: BoxDecoration(
                color: controller.currentPage == index
                    ? AppColor.primaryColor // Active dot color
                    : AppColor.grey, // Inactive dot color
                borderRadius: BorderRadius.circular(10), // Rounded dots
              ),
            ),
          ),
        ],
      ),
    );
  }
}

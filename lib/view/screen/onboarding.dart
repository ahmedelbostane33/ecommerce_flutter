import 'package:ecommercee/controller/onboarding_controller.dart';
import 'package:ecommercee/view/widget/onboarding/custombutton.dart';
import 'package:ecommercee/view/widget/onboarding/customslider.dart';
import 'package:ecommercee/view/widget/onboarding/dotcontroller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OnBoarding extends GetView<OnBoardingControllerImp> {
  const OnBoarding({super.key});

  @override
  Widget build(BuildContext context) {
    // تأكد من وضع المتحكم داخل Get.put
    Get.put(OnBoardingControllerImp());

    return Scaffold(
      
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            const Expanded(
              flex: 6,
              child: CustomSliderOnBoarding(),
            ),
            Expanded(
              // القسم السفلي الذي يحتوي على المؤشرات والزر
              child: Column(
                children: const [
                  CustomDotControllerOnBoarding(),
                  Spacer(flex: 6), // إضافة مسافة لتوزيع العناصر بشكل أفضل
                  CustomButtonOnBoarding(), // زر متابعة
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:ecommercee/controller/delivery/deliverysignin_controller.dart';
import 'package:ecommercee/core/class/statusrequest.dart';
import 'package:ecommercee/core/constant/color.dart';
import 'package:ecommercee/core/functions/alertexitapp.dart';
import 'package:ecommercee/core/functions/validinput.dart';
import 'package:ecommercee/view/widget/auth/custombuttonauth.dart';
import 'package:ecommercee/view/widget/auth/customtextbodyauth.dart';
import 'package:ecommercee/view/widget/auth/customtextformauth.dart';
import 'package:ecommercee/view/widget/auth/customtexttitleauth.dart';
import 'package:ecommercee/view/widget/auth/textsignup.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DeliverySignUpScreen extends StatelessWidget {
  const DeliverySignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Initialize the controller
    Get.put(DeliverySigninImp());
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: AppColor.backgroundcolor,
        elevation: 0.0,
        title: Text(
          '17'.tr,
          style: Theme.of(context)
              .textTheme
              .displayLarge!
              .copyWith(color: AppColor.grey),
        ),
      ),
      // ignore: deprecated_member_use
      body: WillPopScope(
        onWillPop: alertExitApp,
        child: GetBuilder<DeliverySigninImp>(
          builder: (controller) {
            if (controller.statusRequest == StatusRequest.loading) {
              return const Center(
                child:
                    CircularProgressIndicator(), // Use a spinner for better UX
              );
            } else {
              return Container(
                padding:
                    const EdgeInsets.symmetric(vertical: 15, horizontal: 30),
                child: Form(
                  key: controller.formstate,
                  child: ListView(
                    children: [
                      const SizedBox(height: 20),
                      CustomTextTitleAuth(text: "10".tr),
                      const SizedBox(height: 10),
                      CustomTextBodyAuth(text: "24".tr),
                      const SizedBox(height: 15),
                      CustomTextFormAuth(
                        isNumber: false,
                        valid: (val) {
                          return validInput(val!, 3, 20, "name");
                        },
                        mycontroller: controller.name,
                        hinttext: "23".tr,
                        iconData: Icons.person_outline,
                        labeltext: "20".tr,
                      ),
                      CustomTextFormAuth(
                        isNumber: false,
                        valid: (val) {
                          return validInput(val!, 3, 40, "email");
                        },
                        mycontroller: controller.email,
                        hinttext: "12".tr,
                        iconData: Icons.email_outlined,
                        labeltext: "18".tr,
                      ),
                      CustomTextFormAuth(
                        isNumber: true,
                        valid: (val) {
                          return validInput(val!, 7, 11, "phone");
                        },
                        mycontroller: controller.phone,
                        hinttext: "22".tr,
                        iconData: Icons.phone_android_outlined,
                        labeltext: "21".tr,
                      ),
                      CustomTextFormAuth(
                        isNumber: false,
                        valid: (val) {
                          return validInput(val!, 3, 30, "password");
                        },
                        mycontroller: controller.password,
                        hinttext: "13".tr,
                        iconData: Icons.lock_outline,
                        labeltext: "19".tr,
                      ),
                      const SizedBox(height: 20),
                      CustomButtomAuth(
                        text: "17".tr,
                        onPressed: () {
                          controller.signin();
                        },
                      ),
                      const SizedBox(height: 40),
                      CustomTextSignUpOrSignIn(
                        textone: "25".tr,
                        texttwo: "26".tr,
                        onTap: () {
                          // controller.goToSignIn
                          ();
                        },
                      ),
                    ],
                  ),
                ),
              );
            }
          },
        ),
      ),
    );
  }
}

import 'package:ecommercee/core/class/statusrequest.dart';
import 'package:ecommercee/core/functions/handingdatacontroller.dart';
import 'package:ecommercee/data/datasource/auth/deliveryAuth/verfiycodesignup.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

abstract class VerifyCodeSignupDeliveryController extends GetxController {
  checkCode();
  goToSuccessSignUp(verfiyCodeSignUp);
}

class VerifyCodeSignupDeliveryControllerImp
    extends VerifyCodeSignupDeliveryController {
VerifyCodeSignUpDataDelivery verfiyCodeSignUpData = VerifyCodeSignUpDataDelivery(Get.find());
  // ده اللي هتستخدمه في TextFormField
  TextEditingController codeController = TextEditingController();

  @override
  void onInit() {
    email = Get.arguments?['email'] ?? '';
    if (email!.isEmpty) {
      Get.defaultDialog(
          title: "خطأ", middleText: "البريد الإلكتروني غير موجود");
    }
    super.onInit();
  }

  String? email;
  StatusRequest? statusRequest;

  @override
  checkCode() async {
    String code = codeController.text.trim();
    if (code.length != 5) {
      Get.snackbar("Error", "Invalid code");
      return;
    }

    statusRequest = StatusRequest.loading;
    update();
    var response = await verfiyCodeSignUpData.postdata(email!, code);
    statusRequest = handlingData(response);

    if (StatusRequest.success == statusRequest) {
      if (response['success'] == true) {
        Get.defaultDialog(title: "Success", middleText: "Verify Code Correct");
        // Get.offNamed(AppRoute.successSignUp);
      } else {
        Get.defaultDialog(title: "Warning", middleText: "Verify Code Not Correct");
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  @override
  goToSuccessSignUp(verfiyCodeSignUp) {} // مش محتاجها هنا لو بتستخدم checkCode()

  reSend() {
    // verfiyCodeSignUpData.resendData(email!);
  }
}

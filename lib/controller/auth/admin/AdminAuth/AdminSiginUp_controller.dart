import 'package:ecommercee/core/class/statusrequest.dart';
import 'package:ecommercee/core/constant/routes.dart';
import 'package:ecommercee/core/functions/handingdatacontroller.dart';
import 'package:ecommercee/core/services/services.dart';
import 'package:ecommercee/data/datasource/AdminAuth/AdminData.dart';


import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class AdminSigninController extends GetxController {
  // ignore: non_constant_identifier_names
  AdminSignin();
  goToAdminSignUp();
}

class AdminSigninImp extends AdminSigninController {
  final MyServices myServices = Get.find();

  StatusRequest statusRequest = StatusRequest.none;

  GlobalKey<FormState> formstate = GlobalKey<FormState>();

  late TextEditingController name;
  late TextEditingController email;
  late TextEditingController phone;
  late TextEditingController password;

  AdminSignupData adminSignupData = Get.put(AdminSignupData(Get.find()));


  List data = [];
  @override
  void onInit() {
    // Initializing controllers

    name = TextEditingController();
    email = TextEditingController();
    phone = TextEditingController();
    password = TextEditingController();
    super.onInit();
  }

  @override
  void onClose() {
    // Disposing controllers
    name.dispose();
    email.dispose();
    phone.dispose();
    password.dispose();
    super.onClose();
  }

  signin() async {
    if (formstate.currentState!.validate()) {
      statusRequest = StatusRequest.loading;
      update();
      try {
        var response = await adminSignupData.postData(
          name.text,
          email.text,
          phone.text,
          password.text,
        );
        
        print("RESPONSE: $response");

        statusRequest = handlingData(response);

        if (StatusRequest.success == statusRequest) {
          if (response['success'] == true) {
            // data.addAll(response['data']);
            Get.defaultDialog(
              title: "Success",
              middleText: "تم التسجيل بنجاح",
            );
            Get.offNamed(AppRoute.adminVerifyCode, arguments: {
              "email": email.text,
            });
          } else {
            Get.defaultDialog(
              title: "Warning",
              middleText: response['message'] ?? "حدث خطأ غير متوقع",
            );
            statusRequest = StatusRequest.failure;
          }
        }
      } catch (e) {
        print("Exception: $e");
        Get.defaultDialog(
          title: "Error",
          middleText: "An error occurred. Please try again later.",
        );
        statusRequest = StatusRequest.failure;
      }
      update();
    } else {
      Get.defaultDialog(
        title: "Warning",
        middleText: "Please fill all fields correctly before proceeding.",
      );
    }
  }
  // @override
  // goToSignIn() {
  //   Get.offNamed(AppRoute.login);
  // }


  @override
  // ignore: non_constant_identifier_names
  AdminSignin() {
    
   
  }
  
  @override
  goToAdminSignUp() {
    
  }
}

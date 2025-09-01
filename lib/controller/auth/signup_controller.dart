import 'package:ecommercee/core/class/statusrequest.dart';
import 'package:ecommercee/core/constant/routes.dart';
import 'package:ecommercee/core/functions/handingdatacontroller.dart';
import 'package:ecommercee/data/datasource/auth/signup.dart';


import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

abstract class SignUpController extends GetxController {
  signUp();
  goToSignIn();
}

class SignUpControllerImp extends SignUpController {
  GlobalKey<FormState> formstate = GlobalKey<FormState>();

  late TextEditingController name;
  late TextEditingController email;
  late TextEditingController phone;
  late TextEditingController password;

  StatusRequest? statusRequest;
SignupData signupData = Get.put(SignupData(Get.find()));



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

  @override
  signUp() async {
    if (formstate.currentState!.validate()) {
      statusRequest = StatusRequest.loading;
      update();
      try {
        var response = await signupData.postData(
          name.text, email.text, phone.text, password.text,
        );
        print("=============================== Controller $response");

        statusRequest = handlingData(response);

        if (StatusRequest.success == statusRequest) {
          if (response['success'] == true) {
            // Navigate to verify code page
            Get.offNamed(AppRoute.verfiyCodeSignUp, arguments: {
              "email": email.text,
            });
          } else {
            // Show error dialog if email or phone already exists
            Get.defaultDialog(
              title: "Warning",
              middleText: "Phone Number Or Email Already Exists. Please try again.",
            );
            statusRequest = StatusRequest.failure;
          }
        }
      } catch (e) {
        // Handle exceptions and print error details
        print("Error occurred during signup: $e");
        Get.defaultDialog(
          title: "Error",
          middleText: "An error occurred. Please try again later.",
        );
        statusRequest = StatusRequest.failure;
      }
      update();
    } else {
      // Show validation error dialog
      Get.defaultDialog(
        title: "Warning",
        middleText: "Please fill all fields correctly before proceeding.",
      );
    }
  }

  @override
  goToSignIn() {
    Get.offNamed(AppRoute.login);
  }
}

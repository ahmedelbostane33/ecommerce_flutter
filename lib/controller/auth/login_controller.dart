import 'package:ecommercee/core/class/statusrequest.dart';
import 'package:ecommercee/core/constant/routes.dart';
import 'package:ecommercee/core/functions/handingdatacontroller.dart';
import 'package:ecommercee/core/services/services.dart';
import 'package:ecommercee/data/datasource/auth/login.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class LoginController extends GetxController {
  login();
  goToSignUp();
  goToForgetPassword();
}

class LoginControllerImp extends LoginController {
  LoginData loginData = LoginData(Get.find());

  GlobalKey<FormState> formstate = GlobalKey<FormState>();

  late TextEditingController email;
  late TextEditingController password;
  final myServices = Get.find<MyServices>();
  bool isshowpassword = true;

  StatusRequest statusRequest = StatusRequest.none;

  showPassword() {
    isshowpassword = !isshowpassword; // تبسيط تبديل حالة رؤية كلمة المرور
    update();
  }

  @override
  login() async {
    if (formstate.currentState!.validate()) {
      try {
        statusRequest = StatusRequest.loading;
        update();

        final response = await loginData.postdata(email.text, password.text);
        debugPrint("🔍 Login Response: $response");

        statusRequest = handlingData(response);

        if (statusRequest == StatusRequest.success) {
          if (response['success'] == true && response['user'] != null) {
            final userData = response['user'];
            final userId = userData['user_id']?.toString();

            if (userId != null && userId.isNotEmpty) {
              Map<String, String> userDetails = {
                "user_id": userId,
                "name": userData['name'] ?? "Default Name",
                "email": userData['email'] ?? "",
                "phone": userData['phone'] ?? "",
                "step": "2",
              };

              for (var entry in userDetails.entries) {
                await myServices.sharedPreferences.setString(
                  entry.key,
                  entry.value,
                );
              }

              final debugMap = {
                "user_id": myServices.sharedPreferences.getString("user_id"),
                "name": myServices.sharedPreferences.getString("name"),
                "email": myServices.sharedPreferences.getString("email"),
                "phone": myServices.sharedPreferences.getString("phone"),
              };
              debugPrint("📦 البيانات المحفوظة: $debugMap");

              Get.snackbar(
                "تم تسجيل الدخول",
                "أهلاً ${userDetails['name']}",
                snackPosition: SnackPosition.BOTTOM,
                backgroundColor: Colors.green,
                duration: const Duration(seconds: 2),
              );

              await Future.delayed(const Duration(seconds: 2));
              Get.offNamed(AppRoute.homepage);
            } else {
              _showErrorDialog("Warning", "معرف المستخدم غير صالح.");
            }
          } else {
            _showErrorDialog("Warning", "بيانات تسجيل الدخول غير صحيحة.");
          }
        }
      } catch (e) {
        statusRequest = StatusRequest.failure;
        _showErrorDialog("Error", "حدث خطأ أثناء تسجيل الدخول.");
        debugPrint("❌ Exception: $e");
      }
      update();
    } else {
      _showErrorDialog("Warning", "يرجى ملء جميع الحقول بشكل صحيح.");
    }
  }

  void _showErrorDialog(String title, String message) {
    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.red,
    );
  }

  @override
  goToSignUp() {
    Get.offNamed(AppRoute.signUp);
  }

  @override
  void onInit() {
    email = TextEditingController();
    password = TextEditingController();
    super.onInit();
  }

  @override
  void dispose() {
    email.dispose();
    password.dispose();
    super.dispose();
  }

  @override
  goToForgetPassword() {
    Get.toNamed(AppRoute.forgetPassword);
  }
  geToDeliverylogin(){
    Get.toNamed(AppRoute.deliveryLogin);
  }
  geToAdminlogin(){
    Get.toNamed(AppRoute.adminLogin);
  }
}

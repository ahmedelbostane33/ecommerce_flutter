import 'package:ecommercee/core/class/statusrequest.dart';
import 'package:ecommercee/core/constant/routes.dart';
import 'package:ecommercee/core/functions/handingdatacontroller.dart';
import 'package:ecommercee/core/services/services.dart';
import 'package:ecommercee/data/datasource/auth/deliveryAuth/login.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Controller مجرد واجهة لتحديد الوظائف المطلوبة من Controller تسجيل الدخول
abstract class DeliveryloginController extends GetxController {
  login();
  goToSignUp();
  goToForgetPassword();
}

class DeliveryloginImp extends DeliveryloginController {
  // API Data Source
  DeliveryAuthLoginData loginData = DeliveryAuthLoginData(Get.find());

  // مفتاح النموذج للتحقق من صحة الإدخال
  GlobalKey<FormState> formstate = GlobalKey<FormState>();

  // عناصر التحكم في الحقول
  late TextEditingController email;
  late TextEditingController password;

  // الوصول إلى SharedPreferences
  final myServices = Get.find<MyServices>();

  // حالة إظهار كلمة المرور
  bool isshowpassword = true;

  // حالة الطلب الحالية
  StatusRequest statusRequest = StatusRequest.none;

  /// تبديل عرض كلمة المرور
  void showPassword() {
    isshowpassword = !isshowpassword;
    update();
  }

  /// تسجيل الدخول
  @override
  Future<void> login() async {
    if (formstate.currentState!.validate()) {
      try {
        statusRequest = StatusRequest.loading;
        update();

        final response = await loginData.postdata(email.text, password.text);
        print("🔍 Login Response: $response");

        statusRequest = handlingData(response);

        if (statusRequest == StatusRequest.success) {
          if (response['success'] == true && response['delivery'] != null) {
            final deliveryData = response['delivery'];
            final deliveryid = deliveryData['delivery_id']?.toString();

            if (deliveryid != null && deliveryid.isNotEmpty) {
              // حفظ البيانات في SharedPreferences
              Map<String, String> deliveryDetails = {
                "delivery_id": deliveryid,
                "delivery_name": deliveryData['delivery_name'] ?? "Default Name",
                "delivery_email": deliveryData['delivery_email'] ?? "",
                "delivery_phone": deliveryData['delivery_phone'] ?? "",
                "step": "2",
              };

              for (var entry in deliveryDetails.entries) {
                await myServices.sharedPreferences.setString(
                  entry.key,
                  entry.value,
                );
              }

              // عرض البيانات المحفوظة في Debug Console
              final debugMap = {
                "delivery_id": myServices.sharedPreferences.getString("delivery_id"),
                "delivery_name": myServices.sharedPreferences.getString("delivery_name"),
                "delivery_email": myServices.sharedPreferences.getString("delivery_email"),
                "delivery_phone": myServices.sharedPreferences.getString("delivery_phone"),
              };
              print("📦 البيانات المحفوظة: $debugMap");

              // إظهار Snackbar ترحيبية
              Get.snackbar(
                "تم تسجيل الدخول",
                "أهلاً ${deliveryDetails['delivery_name']}",
                snackPosition: SnackPosition.BOTTOM,
                backgroundColor: Colors.green,
                duration: const Duration(seconds: 2),
              );

              // الانتقال إلى الصفحة الرئيسية بعد الانتظار
              await Future.delayed(const Duration(seconds: 2));
              Get.offNamed(AppRoute.deliveryhome);
            } else {
              _showErrorDialog("تحذير", "معرّف المستخدم غير صالح.");
            }
          } else {
            _showErrorDialog("تحذير", "بيانات تسجيل الدخول غير صحيحة.");
          }
        }
      } catch (e) {
        statusRequest = StatusRequest.failure;
        _showErrorDialog("خطأ", "حدث خطأ أثناء تسجيل الدخول.");
        debugPrint("❌ Exception: $e");
      }
      update();
    } else {
      _showErrorDialog("تحذير", "يرجى ملء جميع الحقول بشكل صحيح.");
    }
  }

  /// عرض رسالة خطأ باستخدام Snackbar
  void _showErrorDialog(String title, String message) {
    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.red,
    );
  }

  /// الانتقال إلى صفحة التسجيل
  @override
  void goToSignUp() {
    Get.offNamed(AppRoute.deliverySignUp);
  }

  /// الانتقال إلى صفحة نسيت كلمة المرور
  @override
  void goToForgetPassword() {
    Get.toNamed(AppRoute.forgetPassword);
  }

  /// التهيئة - إنشاء الـ Controllers
  @override
  void onInit() {
    email = TextEditingController();
    password = TextEditingController();
    super.onInit();
  }

  /// التخلص من الموارد عند التدمير
  @override
  void dispose() {
    email.dispose();
    password.dispose();
    super.dispose();
  }
}

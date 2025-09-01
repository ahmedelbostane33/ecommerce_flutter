import 'package:ecommercee/core/class/statusrequest.dart';
import 'package:ecommercee/core/constant/routes.dart';
import 'package:ecommercee/core/functions/handingdatacontroller.dart';
import 'package:ecommercee/core/services/services.dart';
import 'package:ecommercee/data/datasource/AdminAuth/AdminData.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Controller مجرد واجهة لتحديد الوظائف المطلوبة من Controller تسجيل الدخول
abstract class AdminloginController extends GetxController {
  login();
  goToSignUp();
  goToForgetPassword();
}

class AdminloginImp extends AdminloginController {
  // API Data Source
  AdminAuthLoginData loginData = AdminAuthLoginData(Get.find());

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
          if (response['success'] == true && response['Admin'] != null) {
            final admindata = response['Admin'];
            final adminId = admindata['admin_id']?.toString();

            if (adminId != null && adminId.isNotEmpty) {
              // حفظ البيانات في SharedPreferences
              Map<String, String> adminDetails = {
                "admin_id": adminId,
                "admin_name": admindata['admin_name'] ?? "Default Name",
                "admin_email": admindata['admin_email'] ?? "",
                "admin_phone": admindata['admin_phone'] ?? "",
                "step": "2",
              };

              for (var entry in adminDetails.entries) {
                await myServices.sharedPreferences.setString(
                  entry.key,
                  entry.value,
                );
              }

              // عرض البيانات المحفوظة في Debug Console
              final debugMap = {
                "admin_id": myServices.sharedPreferences.getString("admin_id"),
                "admin_name": myServices.sharedPreferences.getString("admin_name"),
                "admin_email": myServices.sharedPreferences.getString("admin_email"),
                "admin_phone": myServices.sharedPreferences.getString("admin_phone"),
              };
              print("📦 البيانات المحفوظة: $debugMap");

              // إظهار Snackbar ترحيبية
              Get.snackbar(
                "تم تسجيل الدخول",
                "أهلاً ${adminDetails['admin_name']}",
                snackPosition: SnackPosition.BOTTOM,
                backgroundColor: Colors.green,
                duration: const Duration(seconds: 2),
              );

              // الانتقال إلى الصفحة الرئيسية بعد الانتظار
              await Future.delayed(const Duration(seconds: 2));
              Get.offNamed(AppRoute.adminDasshboardAdmin);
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
    Get.offNamed(AppRoute.adminSignUp);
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

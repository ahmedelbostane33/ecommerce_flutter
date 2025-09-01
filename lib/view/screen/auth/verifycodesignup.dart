import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:get/get.dart';

import 'package:ecommercee/controller/auth/verfiycodesignup_controller.dart';
import 'package:ecommercee/core/class/statusrequest.dart';
import 'package:ecommercee/core/constant/color.dart';
import 'package:ecommercee/view/widget/auth/customtextbodyauth.dart';
import 'package:ecommercee/view/widget/auth/customtexttitleauth.dart';

class VerfiyCodeSignUp extends StatelessWidget {
  const VerfiyCodeSignUp({super.key});

  @override
  Widget build(BuildContext context) {
    // وضع الـ Controller
    Get.put(VerifyCodeSignUpControllerImp());

    // استقبال البريد الإلكتروني المرسل من صفحة التسجيل
    final email = Get.arguments['email'] ?? 'No email provided';

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: AppColor.backgroundcolor,
        elevation: 0.0,
        title: Text(
          'Verification Code',
          style: Theme.of(context)
              .textTheme
              .displayLarge!
              .copyWith(color: AppColor.grey),
        ),
      ),
      body: GetBuilder<VerifyCodeSignUpControllerImp>(
        builder: (controller) {
          if (controller.statusRequest == StatusRequest.loading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          } else if (controller.statusRequest == StatusRequest.failure) {
            return const Center(
              child: Text("Something went wrong, please try again."),
            );
          } else {
            return Container(
              padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 30),
              child: ListView(
                children: [
                  const SizedBox(height: 20),
                  const CustomTextTitleAuth(text: "Check code"),
                  const SizedBox(height: 10),
                  // تحديث النص ليتوافق مع الرمز المكون من 5 أرقام
                  CustomTextBodyAuth(
                    text:
                        "Please enter the 5-digit code sent to your email: $email",
                  ),
                  const SizedBox(height: 15),
                  OtpTextField(
                    // زيادة عرض الحقل ليكون الرقم أكثر وضوحاً للمستخدم
                    fieldWidth: 60.0,
                    // تقليل نصف قطر الحدود لتعطي مظهرًا أكثر نعومة
                    borderRadius: BorderRadius.circular(10),
                    // ضبط عدد الحقول ليكون 5 بدلاً من 4
                    numberOfFields: 5,
                    borderColor: Colors.blueAccent,
                    // عرض الحقول على شكل مربعات
                    showFieldAsBox: true,
                    // تخصيص نمط النص داخل الحقول
                    textStyle: const TextStyle(
                      fontSize: 20,
                      color: Colors.black,
                    ),
                    // تحديد نوع لوحة المفاتيح كأرقام لضمان سهولة الإدخال
                    keyboardType: TextInputType.number,
                    // يمكن تنفيذ بعض عمليات التحقق أثناء تغيير الكود (مثل تحديث مؤشر التحميل)
                    onCodeChanged: (code) {
                      // تنفيذ عمليات التحقق المبدئي أو التحديثات هنا
                    },
                    // عندما يتم ملء جميع الحقول، يتم تنفيذ هذه الدالة
                    onSubmit: (verificationCode) {
                      controller.goToSuccessSignUp(verificationCode);
                    },
                  ),
                        const SizedBox(height: 40),
                  InkWell(onTap: (){
                    controller.reSend() ; 
                  },child: Center(child: Text("Resend verfiy code" , style: TextStyle(color: AppColor.primaryColor , fontSize: 20 ),)),)
                ]),
            );
          }     
},
      ),
    );
  }
}

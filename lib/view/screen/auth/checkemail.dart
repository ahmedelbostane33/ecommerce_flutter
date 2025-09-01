// import 'package:ecommercee/controller/auth/checkemail_controller.dart';
// import 'package:ecommercee/core/constant/color.dart';
// import 'package:ecommercee/view/widget/auth/custombuttonauth.dart';
// import 'package:ecommercee/view/widget/auth/customtextbodyauth.dart';
// import 'package:ecommercee/view/widget/auth/customtextformauth.dart';
// import 'package:ecommercee/view/widget/auth/customtexttitleauth.dart'; 
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// class CheckEmail extends StatelessWidget {
//   const CheckEmail({super.key});

//   @override
//   Widget build(BuildContext context) {
//     // Initialize Controller
//     CheckEmailControllerImp controller = Get.put(CheckEmailControllerImp());

//     return Scaffold(
//       appBar: AppBar(
//         centerTitle: true,
//         backgroundColor: AppColor.backgroundcolor,
//         elevation: 0.0,
//         title: Text(
//           "27".tr,
//           style: Theme.of(context).textTheme.displayLarge!.copyWith(color: AppColor.grey),
//         ),
//       ),
//       body: Container(
//         padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 30),
//         child: Form(
//           key: controller.formState,
//           child: ListView(
//             children: [
//               const SizedBox(height: 20),
//               CustomTextTitleAuth(text: "28".tr), // Title
//               const SizedBox(height: 10),
//               CustomTextBodyAuth(text: "29".tr), // Description
//               const SizedBox(height: 15),
//               CustomTextFormAuth(
//                 isNumber: false,
//                 valid: (val) {
//                   if (val == null || val.isEmpty) {
//                     return "Please enter a valid email".tr;
//                   }
//                   // Additional validation for email format can be added
//                   return null;
//                 },
//                 mycontroller: controller.email,
//                 hinttext: "12".tr,
//                 iconData: Icons.email_outlined,
//                 labeltext: "18".tr,
//               ),
//               const SizedBox(height: 15),
//               CustomButtomAuth(
//                 text: "30".tr,
//                 onPressed: () {
//                   if (controller.formState.currentState!.validate()) {
//                     controller.goToSuccessSignUp();
//                   } else {
//                     Get.snackbar("Error", "Invalid email address".tr);
//                   }
//                 },
//               ),
//               const SizedBox(height: 40),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

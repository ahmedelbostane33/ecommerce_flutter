import 'package:ecommercee/controller/delivery/verfiycodesignup_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DeliveryVerificationScreen extends StatelessWidget {
  const DeliveryVerificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final email = Get.arguments['email'] ?? "";

    VerifyCodeSignupDeliveryControllerImp controller =
        Get.put(VerifyCodeSignupDeliveryControllerImp());

    return Scaffold(
      appBar: AppBar(
        title: const Text("Verification Code"),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 40),
              const Text(
                "Enter the code sent to your email",
                style: TextStyle(fontSize: 18),
              ),
              const SizedBox(height: 10),
              Text(
                email,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 40),

              // Code Field
              TextFormField(
                controller: controller.codeController,
                keyboardType: TextInputType.number,
                maxLength: 6,
                decoration: const InputDecoration(
                  labelText: "Verification Code",
                  prefixIcon: Icon(Icons.lock_clock),
                  counterText: "",
                ),
              ),
              const SizedBox(height: 30),

              // Verify Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    controller.checkCode();

                    // هنا تحقق من الكود بقا
                    Get.snackbar("Success", "Verification Successful");
                    // Get.offAllNamed("");
                    child:
                    const Text("Verify");
                  },
                  child: const Text("Verify"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

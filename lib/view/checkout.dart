import 'package:ecommercee/controller/checkout_controller.dart';
import 'package:ecommercee/core/class/statusrequest.dart';
import 'package:ecommercee/core/constant/color.dart';
import 'package:ecommercee/core/constant/imgaeasset.dart';
import 'package:ecommercee/view/widget/checkout/carddeliveerytype.dart';
import 'package:ecommercee/view/widget/checkout/cardpaymentmethod.dart';
import 'package:ecommercee/view/widget/checkout/cardshippingaddresss.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Checkout extends StatelessWidget {
  const Checkout({super.key});


  @override
  Widget build(BuildContext context) {
    CheckoutController controller = Get.put(CheckoutController());

    return Scaffold(
      appBar: AppBar(title: const Text('Checkout')),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(15),
        child: MaterialButton(
          color: AppColor.secoundColor,
          textColor: Colors.white,
          onPressed: () {
            if (controller.paymentMethod == null) {
              Get.snackbar("تنبيه", "اختر طريقة الدفع");
              return;
            }
            if (controller.deliveryType == null) {
              Get.snackbar("تنبيه", "اختر نوع التوصيل");
              return;
            }
            if (controller.deliveryType == "0" && controller.addressid == null) {
              Get.snackbar("تنبيه", "اختر عنوان التوصيل");
              return;
            }

            controller.checkout();
          },
          child: const Text(
            "تأكيد الطلب",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
        ),
      ),
      body: GetBuilder<CheckoutController>(
        builder: (controller) {
          if (controller.statusRequest == StatusRequest.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          return ListView(
            padding: const EdgeInsets.all(10),
            children: [
              _buildSectionTitle("اختر وسيلة الدفع"),
              _buildPaymentMethods(controller),
              const SizedBox(height: 20),
              _buildSectionTitle("اختر نوع التوصيل"),
              _buildDeliveryTypes(controller),
              const SizedBox(height: 20),
              if (controller.deliveryType == "0") _buildShippingAddresses(controller),
            ],
          );
        },
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: TextStyle(
        color: AppColor.secoundColor,
        fontWeight: FontWeight.bold,
        fontSize: 16,
      ),
    );
  }

  Widget _buildPaymentMethods(CheckoutController controller) {
    return Column(
      children: [
        InkWell(
          onTap: () => controller.choosePaymentMethod("0"),
          child: CardPaymentMethodCheckout(
            title: "الدفع عند الاستلام",
            isActive: controller.paymentMethod == "0", onTap: () { 
              controller.choosePaymentMethod("0");
             },
          ),
        ),
        const SizedBox(height: 10),
        InkWell(
          onTap: () => controller.choosePaymentMethod("1"),
          child: CardPaymentMethodCheckout(
            title: "بطاقة الدفع",
      onTap: () => controller.choosePaymentMethod("1"),
            isActive: controller.paymentMethod == "1",
            
          ),
        ),
      ],
    );
  }

  Widget _buildDeliveryTypes(CheckoutController controller) {
    return Row(
      children: [
        InkWell(
          onTap: () => controller.chooseDeliveryType("0"),
          child: CardDeliveryTypeCheckout(
            imagename: AppImageAsset.logo,
            title: "توصيل",
            active: controller.deliveryType == "0", onTap: () {  
              controller.chooseDeliveryType("0");
            },
          ),
        ),
        const SizedBox(width: 10),
        InkWell(
          onTap: () => controller.chooseDeliveryType("1"),
          child: CardDeliveryTypeCheckout(
            imagename: AppImageAsset.logo,
            title: "استلام من الفرع",
            onTap: () => controller.chooseDeliveryType("1"), active: controller.deliveryType == "1",
          ),
        ),
      ],
    );
  }

  Widget _buildShippingAddresses(CheckoutController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle("عنوان الشحن"),
        const SizedBox(height: 10),
        ...controller.dataaddress.map((address) {
          return InkWell(
            onTap: () {
              controller.chooseShippingAddress(address.addressid.toString());
            },
            child: Cardshippingaddress(
              title: address.name,
              body: "${address.city} - ${address.street}",
              isactive: controller.addressid == address.addressid.toString(),
            ),
          );
        }),
      ],
    );
  }
}

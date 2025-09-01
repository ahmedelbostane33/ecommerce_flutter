// ignore_for_file: prefer_const_constructors


import 'package:ecommercee/controller/cart_controller.dart';
import 'package:ecommercee/core/constant/color.dart';
import 'package:ecommercee/core/constant/routes.dart';
import 'package:ecommercee/view/widget/cart/buttoncart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BottomNavgationBarCart extends StatelessWidget {
  final String price;               // قبل الخصم
  final String priceAfterDiscount;  // بعد الخصم
  final String discountValue;       // الخصم
  final String shipping;
  final String totalprice;
  

  const BottomNavgationBarCart({
    super.key,
    required this.price,
    required this.priceAfterDiscount,
    required this.discountValue,
    required this.shipping,
    required this.totalprice,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<CartController>();
    return Container(
      padding: const EdgeInsets.all(10),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _row("السعر قبل الخصم", price, strike: true),
          _row("قيمة الخصم", "-$discountValue", color: Colors.green),
          _row("السعر بعد الخصم", priceAfterDiscount, bold: true, color: Colors.red),
          _row("الشحن", shipping),
          const Divider(),
          _row("الإجمالي", totalprice, bold: true, color: AppColor.primaryColor),
          const SizedBox(height: 10),
          CustomButtonCart(
  textbutton: "إتمام الطلب",
  onPressed: () {
    Get.toNamed(AppRoute.checkout, arguments: {
      "couponid": controller.couponid ?? "0",
      "priceorder": controller.totalPriceAfterDisc.toString(),
      "discountcoupon": controller.discountcoupon.toString(),
    });
  },
)
        ],
      ),
    );
  }

  Widget _row(String label, String value,
      {bool bold = false, bool strike = false, Color? color}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(fontSize: 15)),
        Text(
          "$value ج.م",
          style: TextStyle(
            fontSize: 15,
            fontWeight: bold ? FontWeight.bold : FontWeight.normal,
            color: color,
            decoration: strike ? TextDecoration.lineThrough : null,
          ),
        ),
      ],
    );
  }
}

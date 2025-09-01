import 'package:ecommercee/core/constant/color.dart';
import 'package:flutter/material.dart';

class CardDeliveryTypeCheckout extends StatelessWidget {
  final String imagename;
  final String title;
  final bool active;
  final VoidCallback onTap;

  const CardDeliveryTypeCheckout({
    super.key,
    required this.imagename,
    required this.title,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 120,
        width: 120,
        margin: const EdgeInsets.symmetric(horizontal: 8),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: active ? AppColor.secoundColor : Colors.white,
          border: Border.all(color: AppColor.secoundColor),
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            if (active)
              BoxShadow(
                color: AppColor.secoundColor.withOpacity(0.2),
                blurRadius: 6,
                offset: const Offset(0, 3),
              ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              // imagename,
              "assets/svg/img/delivery.png",
              width: 50,
              color: active ? Colors.white : AppColor.secoundColor,
            ),
            const SizedBox(height: 10),
            Text(
              title,
              style: TextStyle(
                color: active ? Colors.white : AppColor.secoundColor,
                fontWeight: FontWeight.bold,
              ),
            )
          ],
        ),
      ),
    );
  }
}

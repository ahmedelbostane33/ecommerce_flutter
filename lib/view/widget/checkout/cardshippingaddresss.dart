import 'package:ecommercee/core/constant/color.dart';
import 'package:flutter/material.dart';

class Cardshippingaddress extends StatelessWidget {
  final String title;
  final String body;
  final bool isactive;

  const Cardshippingaddress({
    super.key,
    required this.title,
    required this.body,
    required this.isactive,
  });

  @override
  Widget build(BuildContext context) {
    final Color bgColor = isactive ? ( Colors.blue) : Colors.white;
    final Color textColor = isactive ? Colors.white : (AppColor.secoundColor ?? Colors.black);
    final Color borderColor =  Colors.grey;

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              color: textColor,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            body,
            style: TextStyle(
              color: textColor.withOpacity(0.9),
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}

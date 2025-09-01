import 'package:ecommercee/core/constant/color.dart';
import 'package:flutter/material.dart';

class CardShippingAddress extends StatelessWidget {
  final String title;
  final String body;
  final bool isActive;


  const CardShippingAddress({
    super.key,
    required this.title,
    required this.body,
    required this.isActive,

  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
  
      child: Card(
        color: isActive ? AppColor.backgroundcolor : Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        child: ListTile(
          title: Text(
            title,
            style: TextStyle(
              color: isActive ? Colors.white : Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
          subtitle: Text(
            body,
            style: TextStyle(
              color: isActive ? Colors.white70 : Colors.grey[700],
            ),
          ),
        ),
      ),
    );
  }
}

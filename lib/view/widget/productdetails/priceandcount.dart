import 'package:flutter/material.dart';
import 'package:ecommercee/core/constant/color.dart';

class PriceAndCountItems extends StatelessWidget {
  final VoidCallback? onAdd;
  final VoidCallback? onRemove;
  final double price;
  final int count;

  const PriceAndCountItems({
    super.key,
    required this.onAdd,
    required this.onRemove,
    required this.price,
    required this.count,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // 👈 وحدة تعديل الكمية
        Row(
          children: [
            IconButton(
              onPressed: onAdd,
              icon: const Icon(Icons.add),
              splashRadius: 20,
              tooltip: "زيادة الكمية",
            ),
            Container(
              width: 50,
              alignment: Alignment.center,
              padding: const EdgeInsets.symmetric(vertical: 6),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                count.toString(),
                style: const TextStyle(fontSize: 20, height: 1.2),
              ),
            ),
            IconButton(
              onPressed: onRemove,
              icon: const Icon(Icons.remove),
              splashRadius: 20,
              tooltip: "تقليل الكمية",
            ),
          ],
        ),
        const Spacer(),
        // 👉 السعر الإجمالي
        Text(
          "${price.toStringAsFixed(2)} ج.م",
          style: const TextStyle(
            color: AppColor.primaryColor,
            fontSize: 28,
            fontWeight: FontWeight.bold,
            height: 1.2,
          ),
        ),
      ],
    );
  }
}

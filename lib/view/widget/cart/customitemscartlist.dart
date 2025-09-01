import 'package:ecommercee/controller/cart_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';

class CustomItemsCartList extends StatelessWidget {
  final String name;
  final double price; // ← السعر الأصلي
  final double priceAfterDiscount; // ← السعر بعد الخصم
  final String count;
  final String imagename;
  final void Function()? onAdd;
  final void Function()? onRemove;

  const CustomItemsCartList({
    super.key,
    required this.name,
    required this.price,
    required this.priceAfterDiscount,
    required this.count,
    required this.imagename,
    required this.onAdd,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: [
            // 🖼️ الصورة
            Expanded(
              flex: 2,
              child: Image.network(imagename, height: 80, fit: BoxFit.cover),
            ),

            const SizedBox(width: 10),

            // 📄 الاسم والأسعار
            Expanded(
              flex: 3,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: const TextStyle(fontSize: 15)),
                  const SizedBox(height: 5),
                  Text(
                    "${priceAfterDiscount.toStringAsFixed(2)} ج.م",
                    style: const TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.bold,
                      fontSize: 17,
                    ),
                  ),
                  if (price != priceAfterDiscount)
                    Text(
                      "${price.toStringAsFixed(2)} ج.م",
                      style: const TextStyle(
                        color: Colors.grey,
                        fontSize: 14,
                        decoration: TextDecoration.lineThrough,
                      ),
                    ),
                ],
              ),
            ),

            // ➕➖ وحدة الكمية
            Expanded(
              child: Column(
                children: [
                  IconButton(onPressed: onAdd, icon: const Icon(Icons.add)),
                  GetBuilder<CartController>(
                    builder: (controller) {
                      return Text(
                        count,
                        style: const TextStyle(fontFamily: "sans"),
                      );
                    },
                  ),
                  IconButton(
                      onPressed: onRemove, icon: const Icon(Icons.remove)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

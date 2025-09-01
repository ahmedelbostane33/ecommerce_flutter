import 'package:ecommercee/core/constant/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ecommercee/controller/cart_controller.dart';
import 'package:ecommercee/core/class/statusrequest.dart';
import 'package:ecommercee/view/widget/cart/customitemscartlist.dart';

class Cart extends StatelessWidget {
  const Cart({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(CartController());

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("🛒 السلة"),
        backgroundColor: Colors.teal,
        centerTitle: true,
        elevation: 0,
      ),
      body: GetBuilder<CartController>(
        builder: (controller) {
          if (controller.statusRequest == StatusRequest.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (controller.cartItems.isEmpty) {
            return const Center(
              child: Text(
                "السلة فارغة ",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
              ),
            );
          }

          return Column(
            children: [
              // 🛍️ قائمة المنتجات
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.all(12),
                  itemCount: controller.cartItems.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    final item = controller.cartItems[index];
                    return Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 2,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: CustomItemsCartList(
                          name: item.itemsName,
                          price: item.itemsPrice,
                          priceAfterDiscount: item.priceAfterDiscount,
                          count: item.quantity.toString(),
                          imagename: item.itemsImage,
                          onAdd: () async => await controller.addItem(item.itemId!),
                          onRemove: () async => await controller.removeItem(item.itemId!),
                        ),
                      ),
                    );
                  },
                ),
              ),

              // 📊 ملخص الأسعار
              Container(
                padding: const EdgeInsets.all(16),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                  boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("إجمالي المنتجات: ${controller.totalItemCount}",
                        style: const TextStyle(fontSize: 16)),
                    const SizedBox(height: 5),
                    Text("السعر قبل الخصم: ${controller.totalPriceBeforeDisc} ج.م",
                        style: const TextStyle(color: Colors.grey)),
                    Text("الخصم: ${controller.totalDiscount} ج.م",
                        style: const TextStyle(color: Colors.redAccent)),
                    const Divider(thickness: 1),
                    Text(
                      "الإجمالي: ${controller.totalPriceAfterDisc} ج.م",
                      style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                          color: Colors.teal),
                    ),
                    const SizedBox(height: 15),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.teal,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        onPressed: () {
                          Get.toNamed(AppRoute.checkout);
                        },
                        child: const Text(
                          "إتمام الشراء ✅",
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

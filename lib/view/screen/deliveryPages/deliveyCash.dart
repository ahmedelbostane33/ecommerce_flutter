import 'package:ecommercee/controller/delivery/cash_controller.dart';
import 'package:ecommercee/controller/delivery/deliveryApproving_controller.dart';
import 'package:ecommercee/controller/delivery/homeDelivery_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class Deliveycash extends StatelessWidget {
  const Deliveycash({super.key});

  @override
  Widget build(BuildContext context) {
    CashController controller =
        Get.put(CashController());
    return Scaffold(
      appBar: AppBar(
        title: const Text('كاش  '),
        backgroundColor: Colors.blue,
      ),
      body: GetBuilder<CashController>(
        builder: (controller) {
          if (controller.orders.isEmpty ) {
            return const Center(
              child: Text(
                "لايوجد مال تم تحصيله",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: controller.orders.length,
            itemBuilder: (context, index) {
              var order = controller.orders[index];

              return Card(
                margin: const EdgeInsets.symmetric(vertical: 10),
                elevation: 5,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // 🔹 العنوان الرئيسي للطلب
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "طلب رقم: ${order.ordersId}",
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                                color: Colors.black87,
                              ),
                            ),
                            Icon(
                              order.statusIcon,
                              color: order.statusColor,
                            ),
                            Text(order.statusText,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                  color: order.statusColor,
                                ))
                          ],
                        ),
                        const Divider(height: 20),

                        // 🔹 بيانات المنتج
                        Text(
                          "🛒 المنتج: ${order.firstItemName}",
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          "💰 السعر: ${order.totalprice} ج.م",
                          style: const TextStyle(
                            fontSize: 15,
                            color: Colors.deepPurple,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text("📅 التاريخ: ${order.ordersDate}"),

                        const Divider(height: 20),

                        // 🔹 بيانات العميل
                        Text("👤 العميل: ${order.userName}"),
                        Text("📞 الهاتف: ${order.userPhone ?? "غير متاح"}"),
                        Text(
                            "📍 المدينة: ${order.address?.city ?? "غير متوفر"}"),
                        Text(
                            "🏠 الشارع: ${order.address?.street ?? "غير متوفر"}"),

                        const SizedBox(height: 15),

                        // 🔹 الأزرار
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            const SizedBox(width: 10),
                            OutlinedButton.icon(
                              onPressed: () {
                                // controller.showOrderDetails(order);
                              },
                              style: OutlinedButton.styleFrom(
                                side:
                                    const BorderSide(color: Colors.deepPurple),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              icon: const Icon(Icons.info,
                                  color: Colors.deepPurple),
                              label: const Text(
                                "تفاصيل",
                                style: TextStyle(color: Colors.deepPurple),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                      ]),
                ),
              );
            },
          );
        },
      ),
      bottomNavigationBar: GetBuilder<CashController>(
        builder: (controller) {
          return BottomNavigationBar(
            type: BottomNavigationBarType.fixed,
            currentIndex: controller.currentIndex,
            onTap: (index) => controller.changeTab(index),
            selectedItemColor: Colors.deepPurple,
            unselectedItemColor: Colors.grey,
            backgroundColor: Colors.white,
            selectedLabelStyle: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
            unselectedLabelStyle: const TextStyle(fontSize: 12),
            iconSize: 20,
            items: const [
              BottomNavigationBarItem(
                  icon: Icon(Icons.home), label: 'الرئيسية'),
              BottomNavigationBarItem(
                  icon: Icon(Icons.add_task), label: 'الموافق عليها'),
              BottomNavigationBarItem(icon: Icon(Icons.person), label: 'الملف'),
            
              BottomNavigationBarItem(
                  icon: Icon(Icons.notifications), label: 'الإشعارات'),
              BottomNavigationBarItem(
                  icon: Icon(Icons.monetization_on), label: 'نقدية'),
              BottomNavigationBarItem(
                  icon: Icon(Icons.star_rate_outlined), label: 'التقييم'),
            ],
          );
        },
      ),
    );
  }
}

import 'package:ecommercee/controller/delivery/deliveryApproving_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class deliveryApproving extends StatelessWidget {
  const deliveryApproving({super.key});

  @override
  Widget build(BuildContext context) {
    DeliveryApprovingController controller =
        Get.put(DeliveryApprovingController());
    return Scaffold(
      appBar: AppBar(
        title: const Text('الطلبات الموافق عليها'),
        backgroundColor: Colors.blue,
      ),
      body: GetBuilder<DeliveryApprovingController>(
        builder: (controller) {
          if (controller.orders.isEmpty) {
            return const Center(
              child: Text(
                "لا توجد طلبات موافق عليها بعد ",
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
                        "💰 السعر: ${order.firstItemPrice} ج.م",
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
                      Text("📍 المدينة: ${order.address?.city ?? "غير متوفر"}"),
                      Text(
                          "🏠 الشارع: ${order.address?.street ?? "غير متوفر"}"),

                      const SizedBox(height: 15),

                      // 🔹 الأزرار
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          ElevatedButton.icon(
                            onPressed: () {
                              controller.completeOrder(order.ordersId);
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            icon: const Icon(Icons.done, color: Colors.white),
                            label: const Text(" تم التوصيل "),
                          ),
                          const SizedBox(width: 10),
                          OutlinedButton.icon(
                            onPressed: () {
                              // controller.showOrderDetails(order);
                            },
                            style: OutlinedButton.styleFrom(
                              side: const BorderSide(color: Colors.deepPurple),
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
                      if (controller.isDeliverd) ...[
                        ElevatedButton.icon(
                          onPressed: () {
                            controller.CollectCaseh(order.ordersId);
                            // لو عايز تخفي الزر بعد الضغط
                            controller.isDeliverd = false;
                            controller.update();
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                                const Color.fromARGB(255, 76, 91, 175),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          icon: const Icon(Icons.done,
                              color: Color.fromARGB(255, 249, 245, 245)),
                          label: const Text(" تم التحصيل "),
                        ),
                      ]
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
      bottomNavigationBar: GetBuilder<DeliveryApprovingController>(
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

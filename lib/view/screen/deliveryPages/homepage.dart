import 'package:ecommercee/controller/delivery/homeDelivery_controller.dart';
import 'package:ecommercee/core/class/statusrequest.dart';
import 'package:ecommercee/core/constant/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class deliveryhome extends StatelessWidget {
  const deliveryhome({super.key});

  @override
  Widget build(BuildContext context) {
    HomeDeliveryController controller = Get.put(HomeDeliveryController());

    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8),
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.logout),
          onPressed: () => Get.back(),
        ),
        title: const Text(
          'الطلابات المتاحة',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.deepPurple,
      ),
      body: GetBuilder<HomeDeliveryController>(
        builder: (controller) {
          if (controller.statusRequest == StatusRequest.loading) {
            return const Center(child: CircularProgressIndicator());
          } else if (controller.statusRequest == StatusRequest.failure) {
            return const Center(child: Text('لايوجد   البيانات '));
          } else {
            return ListView.builder(
              itemCount: controller.orders.length,
              itemBuilder: (context, index) {
                final order = controller.orders[index];

                return Card(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          order.firstItemName,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text('رقم الطلب: ${order.ordersId}'),
                        const SizedBox(height: 8),
                        Text(
                          '💰 السعر: ${order.firstItemPrice} ج.م',
                          style: const TextStyle(fontSize: 16),
                        ),
                        const Divider(height: 20),
                        Text(
                          '👤 اسم العميل: ${order.userName}',
                          style: const TextStyle(fontSize: 14),
                        ),
                        Text(
                          '📞 رقم الهاتف: ${order.userPhone ?? 'غير متاح'}',
                          style: const TextStyle(fontSize: 14),
                        ),
                        Text(
                          '📍 العنوان: ${order.address?.city ?? 'غير متوفر'}',
                          style: const TextStyle(fontSize: 14),
                        ),
                        Text(
                          '📍 لشارع: ${order.address?.street ?? 'غير متوفر'}',
                          style: const TextStyle(fontSize: 14),
                        ),
                        const SizedBox(height: 15),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            ElevatedButton(
                              onPressed: () {
                                controller
                                    .acceptOrders(order.ordersId.toString());
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.green,
                              ),
                              child: const Text("موافقة"),
                            ),
                            const SizedBox(width: 10),
                            ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                backgroundColor:
                                    const Color.fromARGB(255, 157, 124, 189),
                              ),
                              child: const Text("تفاصيل"),
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                );
              },
            );
          }
        },
      ),

      //     void changeTab(int index) {
      //   currentIndex = index;
      //   update();
      //   switch (index) {
      //     case 0:
      //       Get.toNamed(AppRoute.deliveryhome);

      //       break;
      //     case 1:
      //       Get.toNamed(AppRoute.ApprovedOrders);

      //       break;
      //     case 2:
      //       Get.toNamed(AppRoute.Deliversettings);
      //       break;
      //     case 3:
      //       Get.toNamed(AppRoute.Deliverynotifications);
      //       break;
      //     case 4:
      //      Get.toNamed(AppRoute.CashOrders);
      //       break;
      //       case 5:
      //       Get.toNamed(AppRoute.Deliveryprofile);
      //       break;
      //       case 6:
      //       Get.toNamed(AppRoute.rating);
      //   }
      // }

      // // ─────────── Bottom‑Navigation ───────────
      // void changepage(int index) {
      //   currentIndex = index;
      //   update();
      // }

      bottomNavigationBar: GetBuilder<HomeDeliveryController>(
        builder: (controller) {
          return BottomNavigationBar(
            type: BottomNavigationBarType.fixed, // أو shifting حسب التصميم
            currentIndex: controller.currentIndex,
            onTap: (index) => controller.changeTab(index),

            // 🎨 ألوان النصوص والأيقونات
            selectedItemColor: Colors.deepPurple,
            unselectedItemColor: Colors.grey,
            backgroundColor: Colors.white,

            // 🎨 حجم النص
            selectedLabelStyle: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
            unselectedLabelStyle: const TextStyle(
              fontSize: 12,
            ),

            // 🎨 حجم الأيقونات
            iconSize: 20,
            selectedFontSize: 14,
            unselectedFontSize: 12,

            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.home),
                label: 'الرئيسية',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.add_task),
                label: 'الموافق عليها',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.person),
                label: 'الملف',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.notifications),
                label: 'الإشعارات',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.monetization_on),
                label: 'نقدية',
              ),
           
              BottomNavigationBarItem(
                icon: Icon(Icons.star_rate_outlined),
                label: 'التقييم',
              ),
            ],
          );
        },
      ),
    );
  }
}

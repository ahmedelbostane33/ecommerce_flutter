import 'package:ecommercee/controller/Orders/pending_controller.dart';
import 'package:ecommercee/core/class/statusrequest.dart';
import 'package:ecommercee/view/screen/orders/rating_dialog.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OrdersPending extends StatelessWidget {
  const OrdersPending({super.key});

  @override
  Widget build(BuildContext context) {
    final OrdersPendingController controller =
        Get.find<OrdersPendingController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Pending Orders'),
      ),
      body: GetBuilder<OrdersPendingController>(
        builder: (controller) {
          switch (controller.statusRequest) {
            case StatusRequest.loading:
              return const Center(child: CircularProgressIndicator());

            case StatusRequest.success:
              if (controller.data.isEmpty) {
                return const Center(child: Text('No Pending Orders'));
              }

              return ListView.separated(
                itemCount: controller.data.length,
                separatorBuilder: (_, __) => const Divider(height: 0),
                itemBuilder: (context, index) {
                  final order = controller.data[index];

                  return Card(
                    margin:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    elevation: 2,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: ListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text("🆔 Order ID: ${order.ordersId}",
                            style: TextStyle(fontWeight: FontWeight.bold)),
                        subtitle: Padding(
                          padding: const EdgeInsets.only(top: 8.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              buildInfoRow(
                                  "📦 Type",
                                  controller.printOrderType(
                                      order.ordersType.toString())),
                              buildInfoRow(
                                  "💵 Price", "${order.ordersPrice} \$"),
                              buildInfoRow("🚚 Delivery",
                                  "${order.ordersPricedelivery} \$"),
                              buildInfoRow(
                                  "💳 Payment",
                                  controller.printPaymentMethod(
                                      order.ordersPaymentmethod.toString())),
                              buildInfoRow(
                                  "📊 Status",
                                  controller.printOrderStatus(
                                      order.ordersStatus.toString())),
                              buildInfoRow(
                                  "📅 Date", order.ordersDate.toString()),
                            ],
                          ),
                        ),
                     trailing: Row(
  mainAxisSize: MainAxisSize.min,
  children: [
    IconButton(
      icon: const Icon(Icons.star, color: Colors.amber),
      onPressed: () {
        showRatingDialog(context, order.ordersId.toString());
      },
    ),
    IconButton(
      icon: const Icon(Icons.delete, color: Colors.red),
      onPressed: () =>
          controller.deletOrder(order.ordersId.toString()),
    ),
    ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.blue,
        shape: const CircleBorder(),
        padding: const EdgeInsets.all(12),
      ),
      onPressed: () {
        Get.toNamed('ordersdetails', arguments: {
          'ordersmodel': order,
        });
      },
      child: const Icon(Icons.info, color: Colors.white),
    )
  ],
),
                        onTap: () {
                          Get.toNamed('ordersdetails', arguments: {
                            'ordersmodel': order,
                          });
                        },
                      ),
                    ),
                  );
                },
              );

            default:
              return const Center(child: Text('⚠️ Error loading orders.'));
          }
        },
      ),
    );
  }

  Widget buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          Text("$label: ", style: const TextStyle(fontWeight: FontWeight.w500)),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}

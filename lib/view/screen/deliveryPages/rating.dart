import 'package:ecommercee/controller/delivery/homeDelivery_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class deliveryRating extends StatelessWidget {
  const deliveryRating({super.key});

  @override
  Widget build(BuildContext context) {
    HomeDeliveryController controller = Get.put(HomeDeliveryController());
   return Scaffold(
      appBar: AppBar(
        title: const Text("Rating"),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Obx(
        () {
          return ListView.builder(
            itemCount: controller.rating.length,
            itemBuilder: (context, index) {
              return Container(
                padding: const EdgeInsets.all(10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      controller.rating[index].name,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      controller.rating[index].rating.toString(),
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
import 'package:ecommercee/controller/home_controller.dart';
import 'package:ecommercee/view/widget/home/listitemshome.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';

class TopSellingItemsList extends GetView<HomeControllerImp> {
  const TopSellingItemsList({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Text(
            "الأكثر مبيعًا 🔥",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
        SizedBox(
          height: 160,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: controller.itemTopSelling.length,
            padding: const EdgeInsets.symmetric(horizontal: 10),
            itemBuilder: (context, index) {
              return ItemsHome(itemsModel: controller.itemTopSelling[index]);
            },
          ),
        ),
      ],
    );
  }
}

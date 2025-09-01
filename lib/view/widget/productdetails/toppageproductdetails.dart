import 'package:ecommercee/controller/productdetails_controller.dart';
import 'package:ecommercee/core/constant/color.dart';
import 'package:ecommercee/model/itemsmodel.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TopProductPageDetails extends GetView<ProductDetailsControllerImp> {
  const TopProductPageDetails({super.key});
  @override
  Widget build(BuildContext context) {
    final ItemsModel? item = controller.item;

    if (item == null) {
      return Center(
        child: Text(
          'لا توجد بيانات للمنتج',
          style: TextStyle(color: Colors.red, fontSize: 18),
        ),
      );
    }

    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          height: 180,
          decoration: BoxDecoration(color: AppColor.secoundColor),
        ),
        Positioned(
          top: 30.0,
          right: Get.width / 8,
          left: Get.width / 8,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 10,
                  offset: Offset(0, 5),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.network(
                item.imageUrl,
                height: 250,
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

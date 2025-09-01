
import 'package:ecommercee/controller/items_controller.dart';
import 'package:ecommercee/core/constant/color.dart';
import 'package:ecommercee/core/functions/translatefatabase.dart';
import 'package:ecommercee/model/categoriesmodel.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ListCategoriesItems extends GetView<ItemsControllerImp> {
  const ListCategoriesItems({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100,
      child: ListView.separated(
        separatorBuilder: (context, index) => const SizedBox(width: 10),
        itemCount: controller.categories.isNotEmpty ? controller.categories.length : 0,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          return Categories(
            i: index,
            categoriesModel: CategoriesModel.fromJson(controller.categories[index]),
          );
        },
      ),
    );
  }
}

class Categories extends GetView<ItemsControllerImp> {
  final CategoriesModel categoriesModel;
  final int? i;
  const Categories({super.key, required this.categoriesModel, required this.i});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        if (i != null && categoriesModel.categoriesId!.isNotEmpty) {
          controller.changeCat(i!, categoriesModel.categoriesId!);
        } else {
          debugPrint("⚠️ تحذير: i أو categoriesId غير صالحة.");
        }
      },
      child: Column(
        children: [
          GetBuilder<ItemsControllerImp>(
            builder: (controller) => Container(
              padding: const EdgeInsets.only(right: 10, left: 10, bottom: 5),
              decoration: controller.selectedCat == i
                  ? const BoxDecoration(
                      border: Border(bottom: BorderSide(width: 3, color: AppColor.primaryColor)))
                  : null,
              child: Text(
                translateDatabase(categoriesModel.categoriesNameAr, categoriesModel.categoriesName),
                style: const TextStyle(fontSize: 20, color: AppColor.grey),
              ),
            ),
          )
        ],
      ),
    );
  }
}

import 'package:ecommercee/controller/home_controller.dart';
import 'package:ecommercee/core/constant/color.dart';
import 'package:ecommercee/core/functions/translatefatabase.dart';
import 'package:ecommercee/model/categoriesmodel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class ListCategoriesHome extends GetView<HomeControllerImp> {
  const ListCategoriesHome({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: controller.categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (context, index) {
          final category =
              CategoriesModel.fromJson(controller.categories[index]);
          return Categories(
            index: index,
            model: category,
          );
        },
      ),
    );
  }
}

class Categories extends GetView<HomeControllerImp> {
  final CategoriesModel model;
  final int index;

  const Categories({super.key, required this.model, required this.index});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => controller.getItems(
        categories: controller.categories,
        selectedCat: index,
        categoryId: model.categoriesId!,
      ),
      child: Column(
        children: [
          Container(
            height: 60,
            width: 60,
            // padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              // color: AppColor.secoundColor,
              borderRadius: BorderRadius.circular(20),
            ),
            child: SvgPicture.network(
              "http://127.0.0.1:8000/${model.categoriesImage}",

              // color: AppColor.secoundColor,
              fit: BoxFit.contain,
              placeholderBuilder: (_) =>
                  const CircularProgressIndicator(strokeWidth: 1),
            ),
          ),
          const SizedBox(height: 5),
          Text(
            translateDatabase(model.categoriesNameAr, model.categoriesName),
            style: const TextStyle(fontSize: 13, color: AppColor.black),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          )
        ],
      ),
    );
  }
}

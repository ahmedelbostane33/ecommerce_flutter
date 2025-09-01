import 'package:ecommercee/controller/favorite_controller.dart';
import 'package:ecommercee/controller/items_controller.dart';
import 'package:ecommercee/core/constant/color.dart';
import 'package:ecommercee/core/functions/translatefatabase.dart';
import 'package:ecommercee/model/itemsmodel.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomListItems extends StatelessWidget {
  final ItemsModel itemsModel;
  const CustomListItems({super.key, required this.itemsModel});

  @override
  Widget build(BuildContext context) {
    final itemId = itemsModel.itemsId.toString();

    return InkWell(
      onTap: () =>
          Get.find<ItemsControllerImp>().goToPageProductDetails(itemsModel),
      child: Card(
        elevation: 3,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: Hero(
                  tag: itemId,
                  child: itemsModel.itemsImage.isNotEmpty
                      ? Image.network(
                          "http://127.0.0.1:8000/uploads/items/${itemsModel.itemsImage.split('/').last}",
                          fit: BoxFit.contain,
                        )
                      : const SizedBox(),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                translateDatabase(itemsModel.itemsNameAr, itemsModel.itemsName),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: AppColor.black,
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Flexible(
                    child: Text(
                      "Rating: 3.5",
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: List.generate(
                      5,
                      (index) => Icon(
                        Icons.star,
                        size: 15,
                        color: index < 3 ? Colors.amber : Colors.grey,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: Text(
                      "${itemsModel.itemsPrice} \$",
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppColor.primaryColor,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        fontFamily: "sans",
                      ),
                    ),
                  ),
                  GetBuilder<FavoriteController>(
                    builder: (favController) {
                      final isFav = favController.isFavorite[itemId] == "1";

                      return IconButton(
                        constraints: const BoxConstraints(),
                        padding: EdgeInsets.zero,
                        onPressed: () {
                          final newValue = isFav ? "0" : "1";
                          favController.setFavorite(itemId, newValue);

                          isFav
                              ? favController.removeFavorite(itemId)
                              : favController.addFavorite(itemId);
                        },
                        icon: Icon(
                          isFav ? Icons.favorite : Icons.favorite_border,
                          color: AppColor.primaryColor,
                        ),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

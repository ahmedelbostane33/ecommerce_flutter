import 'package:ecommercee/constants.dart' as AppColor;
import 'package:ecommercee/controller/favorite_controller.dart';
import 'package:ecommercee/controller/home_controller.dart';
import 'package:ecommercee/model/itemsmodel.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ListItemsHome extends GetView<HomeControllerImp> {
  const ListItemsHome({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 160,
      child: ListView.builder(
        itemCount: controller.filteredItems.length,
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        itemBuilder: (context, i) {
          return ItemsHome(itemsModel: controller.filteredItems[i]);
        },
      ),
    );
  }
}

class ItemsHome extends StatelessWidget {
  final ItemsModel itemsModel;

  const ItemsHome({super.key, required this.itemsModel});

  get itemId => itemsModel.itemsId.toString();

  @override
  Widget build(BuildContext context) {
    final homeController = Get.find<HomeControllerImp>();
    final favController = Get.find<FavoriteController>();

    return GestureDetector(
      onTap: () => homeController.goToProductDetails(itemsModel),
      child: Container(
        width: 180,
        margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.15),
              blurRadius: 6,
              offset: const Offset(0, 3),
            )
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Stack(
            children: [
              // الصورة
              Image.network(
                "http://127.0.0.1:8000/uploads/items/${itemsModel.itemsImage.split('/').last}",
                height: 180,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
              // مساحة مظللة تحت الصورة
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.6),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // اسم المنتج
                      Text(
                        itemsModel.itemsName,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      // السعر
                      Text(
                        "${itemsModel.itemsPrice} ج.م",
                        style: const TextStyle(
                          color: Colors.orangeAccent,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      // الأزرار (المفضلة + السلة)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // زر المفضلة
                          GetBuilder<FavoriteController>(
                            builder: (_) {
                              final isFav =
                                  favController.isFavorite[itemId] == "1";
                              return IconButton(
                                icon: Icon(
                                  isFav
                                      ? Icons.favorite
                                      : Icons.favorite_border,
                                  color: Colors.redAccent,
                                  size: 20,
                                ),
                                onPressed: () {
                                  final newValue = isFav ? "0" : "1";
                                  favController.setFavorite(itemId, newValue);
                                  isFav
                                      ? favController.removeFavorite(itemId)
                                      : favController.addFavorite(itemId);
                                },
                              );
                            },
                          ),
                          // أزرار السلة
                          GetBuilder<HomeControllerImp>(
                            builder: (_) {
                              return Row(
                                children: [
                                  IconButton(
                                    icon: const Icon(
                                      Icons.add_shopping_cart,
                                      color: AppColor.primaryColor,
                                      size: 20,
                                    ),
                                    onPressed: () {
                                      homeController.AddCart(itemId);
                                    },
                                  ),
                                  IconButton(
                                    icon: const Icon(
                                      Icons.remove_circle,
                                      color: AppColor.primaryColor,
                                      size: 20,
                                    ),
                                    onPressed: () {
                                      homeController.RemoveChart(itemId);
                                    },
                                  ),
                                ],
                              );
                            },
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

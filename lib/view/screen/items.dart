import 'package:ecommercee/controller/favorite_controller.dart';
import 'package:ecommercee/controller/items_controller.dart';
import 'package:ecommercee/core/class/handlingdataview.dart';
import 'package:ecommercee/model/itemsmodel.dart';
import 'package:ecommercee/view/widget/ListItemsSearch.dart';
import 'package:ecommercee/view/widget/customappbar.dart';
import 'package:ecommercee/view/widget/home/iteme/customlistitems.dart';
import 'package:ecommercee/view/widget/home/iteme/listcategoirseitems.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Items extends StatelessWidget {
  const Items({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ItemsControllerImp());
    final controllerFav = Get.put(FavoriteController());

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.black,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            CustomAppBar(
              titleappbar: "ابحث عن منتج...",
              mycontroller: controller.searchController,
              onChanged: controller.checkSearch,
              onPressedSearch: controller.onSearchItems,
      
            ),
            const SizedBox(height: 20),
            const ListCategoriesItems(),
            Expanded(
              
              child: GetBuilder<ItemsControllerImp>(
                builder: (c) => HandlingDataView(
                  statusRequest: c.statusRequest,
                  widget: c.isSearch
                      ? ListItemsSearch(listdatamodel: c.searchResult)
                      : GridView.builder(
                          shrinkWrap: true,
                          physics: const BouncingScrollPhysics(),
                          itemCount: c.data.length,
                          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            childAspectRatio: 0.7,
                          ),
                          itemBuilder: (context, index) {
                            final item = ItemsModel.fromJson(c.data[index]);
                            controllerFav.isFavorite[item.itemsId] = c.data[index]['favorite'] ?? false;
                            return CustomListItems(itemsModel: item);
                          },
                          
                        ),
                  
                ),
                
              ),
            ),
          ],
        ),
      ),
    );
  }
}

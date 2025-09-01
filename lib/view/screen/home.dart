import 'package:ecommercee/controller/home_controller.dart';

import 'package:ecommercee/core/class/handlingdataview.dart';
import 'package:ecommercee/core/constant/routes.dart';
import 'package:ecommercee/model/offer_model.dart';
import 'package:ecommercee/view/widget/ListItemsSearch.dart';
import 'package:ecommercee/view/widget/customappbar.dart';
import 'package:ecommercee/view/widget/home/TopRating.dart';
import 'package:ecommercee/view/widget/home/TopSellingItemsList.dart';
import 'package:ecommercee/view/widget/home/customcardhome.dart';
import 'package:ecommercee/view/widget/home/customtitlehome.dart';
import 'package:ecommercee/view/widget/home/listcategorieshome.dart';
import 'package:ecommercee/view/widget/home/listitemshome.dart';
import 'package:ecommercee/view/widget/home/listnewproduct.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeControllerImp>(
      builder: (controller) => Scaffold(
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: controller.currentIndex,
          onTap: controller.changeTab,
          selectedItemColor: Colors.blueAccent,
          unselectedItemColor: Colors.grey,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'الرئيسية',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.favorite),
              label: 'المفضلة',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.settings),
              label: 'الإعدادات',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.notifications),
              label: 'الاشعارات',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.local_offer),
              label: 'العروض',
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () => Get.toNamed(AppRoute.cart),
          backgroundColor: Colors.blueAccent,
          child: const Icon(Icons.shopping_cart_outlined),
        ),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Column(
              children: [
                const SizedBox(height: 15),
                CustomAppBar(
                  titleappbar: "ابحث عن منتج...",
                  mycontroller: controller.searchController,
                  onChanged: controller.applySearch,
                ),
                const SizedBox(height: 10),
                Expanded(
                  // 👈 مهم جدًا علشان ما يحصلش Overflow
                  child: controller.isSearch
                      ? controller.filteredItems.isEmpty
                          ? const Center(child: Text("لا توجد نتائج"))
                          : ListItemsSearch(
                              listdatamodel: controller.filteredItems,
                            )
                      : HandlingDataView(
                          statusRequest: controller.statusRequest,
                          widget: SingleChildScrollView(
                            physics: const BouncingScrollPhysics(),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const CustomTitleHome(title: "العروض"),
                                SizedBox(
                                  height: 180,
                                  child: ListView.builder(
                                    scrollDirection: Axis.horizontal,
                                    itemCount: controller.offer.length,
                                    itemBuilder: (context, index) {
                                      final offer = controller.offer[index];
                                      return CustomCardHome(
                                        title: offer.offerTitle,
                                        desc: offer.offerDesc,
                                        discount:
                                            offer.offerDiscount.toString(),
                                            onTap: (context) => controller.goToOfferDetails(),
                                            

                                    
                                        // imageUrl: "http://127.0.0.1:8000/uploads/offers/offer2.png",
                                        imageUrl:
                                            "http://127.0.0.1:8000/uploads/offers/${offer.offerImage.split('/').last}",  
                                      );
                                    },
                                  ),
                                ),
                                const CustomTitleHome(
                                    title: "المنتجات الجديدة"),
                                const CustomTitleHome(title: "الفئات"),
                                const ListCategoriesHome(),
                                const CustomTitleHome(title: "الخصومات"),
                                const ListItemsHome(),
                                const TopSellingItemsList(),
                                const TopRatingItemsList(),
                                const ListnewItems(),
                              ],
                            ),
                          ),
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

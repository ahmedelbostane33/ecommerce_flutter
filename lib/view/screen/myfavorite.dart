import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ecommercee/controller/home_controller.dart';
import 'package:ecommercee/controller/myfavoritecontroller.dart';
import 'package:ecommercee/core/class/handlingdataview.dart';
import 'package:ecommercee/view/widget/customappbar.dart';
import 'package:ecommercee/view/widget/myfavorite/customlistfavoriteitems.dart';


class MyFavorite extends StatelessWidget {
  const MyFavorite({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(MyFavoriteController());
    final homeController = Get.find<HomeControllerImp>();

    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: homeController.currentIndex,
        onTap: homeController.changeTab,
        selectedItemColor: Colors.blueAccent,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'الرئيسية'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'المفضلة'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'الملف الشخصي'),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: GetBuilder<MyFavoriteController>(
            builder: (controller) => Column(
              children: [
                CustomAppBar(
                  titleappbar: "ابحث في المفضلة...",
                  mycontroller: controller.searchController,
                  onChanged: controller.checkSearch,
                ),
                const SizedBox(height: 10),
                Expanded(
                  child: HandlingDataView(
                    statusRequest: controller.statusRequest,
                    widget: controller.searchResult.isEmpty
                        ? const Center(child: Text("لا توجد نتائج"))
                        : GridView.builder(
                            itemCount: controller.searchResult.length,
                            physics: const BouncingScrollPhysics(),
                            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              childAspectRatio: 0.7,
                            ),
                            itemBuilder: (context, index) {
                              return CustomListFavoriteItems(
                                myFavoriteModel: controller.searchResult[index],
                              );
                            },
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

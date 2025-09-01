
import 'package:ecommercee/controller/SettingsController.dart';
import 'package:ecommercee/controller/home_controller.dart';
import 'package:ecommercee/core/constant/color.dart';
import 'package:ecommercee/core/constant/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Settings extends StatelessWidget {
  const Settings({super.key});

  @override
 @override
Widget build(BuildContext context) {
  SettingsController controller = Get.put(SettingsController());
Get.put(SettingsController());
  return Scaffold(
    bottomNavigationBar: BottomNavigationBar(
      currentIndex: Get.find<HomeControllerImp>().currentIndex,
      onTap: (index) {
        Get.find<HomeControllerImp>().changeTab(index);
      },
      selectedItemColor: Colors.blueAccent,
      unselectedItemColor: Colors.grey,
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: 'الرئيسية',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.favorite_border),
          label: 'المفضلة',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person),
          label: 'الملف الشخصي',
        ),
      ],
    ),
    body: ListView(
      children: [
        Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.center,
          children: [
            Container(height: Get.width / 3, color: AppColor.primaryColor),
            Positioned(
              top: Get.width / 3.9,
              child: Container(
                padding: EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(100),
                ),
                child: CircleAvatar(
                  radius: 40,
                  backgroundColor: Colors.grey[100],
                  // backgroundImage: AssetImage(AppImageAsset.avatar),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 100),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Card(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                
                

             ListTile(
  trailing: Obx(() => Switch(
    value: controller.isDarkMode.value,
    onChanged: (val) {
      controller.toggleTheme();
    },
  )),
  title: Text("الوضع الليلي"),
),


                ListTile(
                  trailing: Switch(onChanged: (val) {}, value: true),
                  title: const Text("Disable Notifications"),
                ),
                ListTile(
                    
                  onTap: () {
                    Get.toNamed(AppRoute.addressview)  ;
                  },
                       trailing: Icon(Icons.location_on_outlined),
                  title: Text("Address"),
                
                ),



           ListTile(
                  onTap: () {
                    Get.toNamed(AppRoute.orderspending);
                  },
                  trailing: Icon(Icons.shopping_cart_outlined),
                  title: Text("Orders"),
                ),
                ListTile(
                  onTap: () {
                    Get.toNamed(AppRoute.ordersarchive );
                  },
                  trailing: Icon(Icons.archive_outlined),
                  title: Text("Archive"),
                ),



                ListTile(
                  onTap: () {},
                  trailing: const Icon(Icons.help_outline_rounded),
                  title: const Text("About us"),
                ),
                ListTile(
                  onTap: () {},
                  trailing: const Icon(Icons.phone_callback_outlined),
                  title: const Text("Contact us"),
                ),
                ListTile(
                  onTap: () {
                    controller.logout();
                  },
                  title: const Text("Logout"),
                  trailing: const Icon(Icons.exit_to_app),
                ),
              ],
 

            ),
            
          ),
          
        ),
      ],
      
    ),
    
  );
}
}
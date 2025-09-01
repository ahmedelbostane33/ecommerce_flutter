
import 'package:ecommercee/view/screen/home.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class HomeScreenController extends GetxController {
  void changePage(int currentpage);
}

class HomeScreenControllerImp extends HomeScreenController {
  int currentpage = 0;

  List<Widget> listPage = [
    const HomePage(),
    Center(child: Text("Notifications")),
    Center(child: Text("Profile")),
    Center(child: Text("Settings")),
  ];

  List<Map<String, dynamic>> bottomappbar = [
    {"title": "Home", "icon": Icons.home},
    {"title": "Notifications", "icon": Icons.notifications_active_outlined},
    {"title": "Profile", "icon": Icons.person_pin_sharp},
    {"title": "Settings", "icon": Icons.settings},
  ];

  @override
  void changePage(int i) {
    currentpage = i;
    update();
  }
}

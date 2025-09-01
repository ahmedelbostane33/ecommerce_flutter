import 'package:ecommercee/core/class/statusrequest.dart';
import 'package:ecommercee/core/functions/handingdatacontroller.dart';
import 'package:ecommercee/core/services/services.dart';
import 'package:ecommercee/data/datasource/favorite_data.dart';
import 'package:get/get.dart';

import 'package:flutter/material.dart';

class FavoriteController extends GetxController {
  FavoriteData favoriteData = FavoriteData(Get.find());

  List data = [];

  late StatusRequest statusRequest;

  MyServices myServices = Get.find();

  Map isFavorite = {};

  setFavorite(id, val) {
    isFavorite[id] = val;
    update();
  }

  Future<void> addFavorite(String itemsid) async {
    final userId = myServices.sharedPreferences.getString("user_id");
    if (userId == null) {
      debugPrint("⚠️ لم يتم العثور على معرف المستخدم.");
      return;
    }

    data.clear();
    statusRequest = StatusRequest.loading;
    update();

    final response = await favoriteData.addFavorite(userId, itemsid);
    print("📥 addFavorite Response => $response");
    statusRequest = handlingData(response);

    if (statusRequest == StatusRequest.success) {
      if (response['success'] == true) {
        Get.rawSnackbar(
          title: "اشعار",
          messageText: const Text("تم اضافة المنتج من المفضلة"),
        );
      } else {
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  Future<void> removeFavorite(String itemsid) async {
    final userId = myServices.sharedPreferences.getString("user_id");
    if (userId == null) {
      debugPrint("⚠️ لم يتم العثور على معرف المستخدم.");
      return;
    }

    data.clear();
    statusRequest = StatusRequest.loading;
    update();

    final response = await favoriteData.removeFavorite(userId, itemsid);
    print("📤 removeFavorite Response => $response");
    statusRequest = handlingData(response);

    if (statusRequest == StatusRequest.success) {
      if (response['success'] == true) {
        Get.rawSnackbar(
          title: "اشعار",
          messageText: const Text("تم حذف المنتج من المفضلة"),
        );
      } else {
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }
}

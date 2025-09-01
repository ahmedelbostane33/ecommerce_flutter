import 'package:ecommercee/core/class/statusrequest.dart';
import 'package:ecommercee/core/functions/handingdatacontroller.dart';
import 'package:ecommercee/core/services/services.dart';
import 'package:ecommercee/data/datasource/myfavorite_data.dart';
import 'package:ecommercee/model/myfavorite.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class MyFavoriteController extends GetxController {
  MyFavoriteData favoriteData = MyFavoriteData(Get.find());

  List<MyFavoriteModel> data = [];
  List<MyFavoriteModel> searchResult = [];

  StatusRequest statusRequest = StatusRequest.none;
  final TextEditingController searchController = TextEditingController();

  MyServices myServices = Get.find();
  bool isSearch = false;

  @override
  void onInit() {
    getData();
    super.onInit();
  }

  Future<void> getData() async {
    try {
      data.clear();
      statusRequest = StatusRequest.loading;
      update();

      final userId = myServices.sharedPreferences.getString("user_id");
      if (userId == null) {
        statusRequest = StatusRequest.failure;
        update();
        return;
      }

      final response = await favoriteData.getData(userId);
      print("📡 Response from backend: $response");

      statusRequest = handlingData(response);

      if (statusRequest == StatusRequest.success) {
        if (response['success'] == true) {
          List responseData = response['data'];
          data = responseData.map((e) => MyFavoriteModel.fromJson(e)).toList();
          searchResult = [...data]; // نسخة للبحث
        } else {
          statusRequest = StatusRequest.failure;
        }
      }
    } catch (e) {
      statusRequest = StatusRequest.failure;
      print("❌ Exception in getData: $e");
    }

    update();
  }

  void checkSearch(String query) {
    if (query.trim().isEmpty) {
      isSearch = false;
      searchResult = [...data];
    } else {
      isSearch = true;
      searchResult = data.where((item) =>
        item.itemsName.toLowerCase().contains(query.toLowerCase())
      ).toList();
    }
    update();
  }

  Future<void> deleteFromFavorite(String favoriteId) async {
    try {
      final response = await favoriteData.deleteData(favoriteId);

      if (response['success'] == true) {
        data.removeWhere((item) => item.favoriteId == favoriteId);
        searchResult.removeWhere((item) => item.favoriteId == favoriteId);
        Get.snackbar("تم الحذف", "تم حذف العنصر من المفضلة");
      } else {
        Get.snackbar("فشل", "لم يتم حذف العنصر");
      }
    } catch (e) {
      Get.snackbar("خطأ", "حدث خطأ أثناء حذف العنصر");
    }

    update();
  }

  void goToPageProductDetails(MyFavoriteModel itemsModel) {
    Get.toNamed("productdetails", arguments: {"itemsmodel": itemsModel});
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}

extension on String? {
  toLowerCase() {}
}

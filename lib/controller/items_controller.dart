import 'package:ecommercee/core/class/statusrequest.dart';
import 'package:ecommercee/core/constant/routes.dart';
import 'package:ecommercee/core/functions/handingdatacontroller.dart';
import 'package:ecommercee/core/services/services.dart';
import 'package:ecommercee/data/datasource/items_data.dart';
import 'package:ecommercee/model/itemsmodel.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class ItemsController extends GetxController {
  void initialData();
  void changeCat(int val, String catval);
  void getItems(String categoryid);

  final TextEditingController searchController = TextEditingController();
  bool isLoaded = false;
  

  void goToPageProductDetails(ItemsModel itemsModel);
}

class ItemsControllerImp extends ItemsController {
  //────────────────── State ──────────────────
  List categories = [];
  String? catid;
  int? selectedCat;
  List data = [];

  get name => null;

  get itemsDiscount => null;

  get itemsPrice => null;


  final ItemsData itemsApi = ItemsData(Get.find());
  StatusRequest statusRequest = StatusRequest.none;
  final MyServices myServices = Get.find();

  List<ItemsModel> searchResult = [];
  bool isSearch = false;



  //────────────────── Lifecycle ───────────────
  @override
  void onInit() {
    initialData();
    super.onInit();
  }

  @override
  void initialData() {
    final args = Get.arguments ?? {};
    categories  = args['categories']  ?? [];
    selectedCat = args['selectedcat'] ?? 0;
    catid       = args['catid']       ?? '';

    isLoaded = true;
    if (catid?.isNotEmpty == true) getItems(catid!);
  }

  //────────────────── UI Actions ──────────────
  @override
  void changeCat(int val, String catval) {
    selectedCat = val;
    catid = catval;
    if (catid!.isNotEmpty) getItems(catid!);
    update();
  }

  //────────────────── API Call ────────────────
  @override
  Future<void> getItems(String categoryId) async {
    data.clear();
    statusRequest = StatusRequest.loading;
    update();

    final userId = myServices.sharedPreferences.getString("id") ?? '';
    final either = await itemsApi.getData(categoryId, userId);

    either.fold(
      // ⬅️ لو حصل خطأ فى الاتصال
      (failure) {
        statusRequest = failure;          // ممكن يكون serverFailure … إلخ
      },
      // ⬅️ لو الاتصال نجح واستقبلنا Map
      (response) {
        statusRequest = handlingData(response);
        if (statusRequest == StatusRequest.success &&
            response['success'] == true &&
            response['data'] is List) {
          data = response['data'];
        } else {
          statusRequest = StatusRequest.failure;
        }
      },
    );

    update();
  }

  //────────────────── Search ──────────────────
  void checkSearch(String val) {
    if (val.trim().isEmpty) {
      isSearch = false;
      update();
      return;
    }

    isSearch = true;
    searchResult = data
        .map((e) => ItemsModel.fromJson(e))
        .where((item) =>
            item.itemsName.toLowerCase().contains(val.toLowerCase()))
        .toList();
    update();
  }

  void onSearchItems() => checkSearch(searchController.text);

  //────────────────── Navigation ──────────────
  @override
  void goToPageProductDetails(ItemsModel item) {
    Get.toNamed(
      AppRoute.productdetails,
      arguments: {"item": item},   // ✳️ بنمرّر الـ Model نفسه
    );
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}

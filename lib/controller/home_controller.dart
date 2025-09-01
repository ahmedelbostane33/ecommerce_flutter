import 'package:ecommercee/core/class/statusrequest.dart';
import 'package:ecommercee/core/constant/routes.dart';
import 'package:ecommercee/core/functions/handingdatacontroller.dart';
import 'package:ecommercee/core/services/services.dart';
import 'package:ecommercee/data/datasource/cart_data.dart';
import 'package:ecommercee/data/datasource/favorite_data.dart';
import 'package:ecommercee/data/datasource/home_data.dart';
import 'package:ecommercee/model/itemsmodel.dart';
import 'package:ecommercee/model/myfavorite.dart';
import 'package:ecommercee/view/screen/OfferPage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ecommercee/model/offer_model.dart';

class HomeControllerImp extends GetxController {
  // ─────────── الخدمات والـ DataSource ───────────
  final MyServices _services = Get.find();
  final HomeData _homeData = HomeData(Get.find());
  final CartData _cartApi = CartData(Get.find());
  final FavoriteData favoriteData = FavoriteData(Get.find());
  // late final TextEditingController mycontroller;
  final int count = 0;
  late final String _itemId;
  StatusRequest status = StatusRequest.none;

  bool isLoaded = false;

  // ─────────── الـ State ───────────
  final TextEditingController searchController = TextEditingController();

  /// حالة الاتصال
  StatusRequest statusRequest = StatusRequest.none;
  late MyFavoriteModel myFavoriteModel; 
  List<ItemsModel> itemTopSelling = [];
  List<ItemsModel> itemNew = [];
  List<ItemsModel> itemMostViewed = [];
  List<ItemsModel> toprating = [];
  List<OfferModel> offer = [];

  final List<Map<String, dynamic>> categories = [];

  final List<ItemsModel> _allItems = [];

  final List<ItemsModel> filteredItems = [];

  /// الـ Bottom‑Navigation index
  int currentIndex = 0;
  get images =>
      _allItems.map((item) => item.itemsImage ?? 'default.png').toList();

  /// هل المستخدم في وضع البحث؟
  bool get isSearch => searchController.text.trim().isNotEmpty;

  String get userId => _services.sharedPreferences.getString("user_id")!;

  // ─────────── Lifecycle ───────────
  @override
  void onInit() {
    // mycontroller = TextEditingController();
    super.onInit();

    _logUser(); // Debug فقط
    _fetchHomeData(); // تحميل البيانات

    // استمع للبحث مع Debounce
    debounce<String>(
      searchController.text.obs,
      (_) => applySearch(searchController.text),
      time: const Duration(milliseconds: 300),
    );

    // كل تغيير على الـ TextField يحدّث الـ debounce
    searchController.addListener(() {
      searchController.text.obs.value = searchController.text;
    });
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }

  // ─────────── تحميل البيانات ───────────
  Future<void> _fetchHomeData() async {
    statusRequest = StatusRequest.loading;
    update();

    try {
      final response = await _homeData.getData();
      print("🌟 Full response: $response"); // 🔹 debug كامل

      statusRequest = handlingData(response);

      if (statusRequest == StatusRequest.success &&
          response?['success'] == true) {
        // ─── الفئات ───
        final categoriesJson = response['categories'] as List<dynamic>? ?? [];
        categories
          ..clear()
          ..addAll(categoriesJson.map((e) => Map<String, dynamic>.from(e)));

        // ─── جميع المنتجات ───
        final itemsJson = response['items'] as List<dynamic>? ?? [];
        _allItems
          ..clear()
          ..addAll(itemsJson.map((e) => ItemsModel.fromJson(e)).toList());

        // ─── المنتجات الأكثر مبيعًا ───
        final topSellingJson =
            response['topSellingItems'] as List<dynamic>? ?? [];
        itemTopSelling
          ..clear()
          ..addAll(topSellingJson.map((e) => ItemsModel.fromJson(e)).toList());

        // ─── المنتجات الجديدة ───
        final newItemsJson = response['newItems'] as List<dynamic>? ?? [];
        itemNew
          ..clear()
          ..addAll(newItemsJson.map((e) => ItemsModel.fromJson(e)).toList());

        // ─── المنتجات الأعلى تقييمًا ───
        final topRatedJson = response['topRatedItems'] as List<dynamic>? ?? [];
        toprating
          ..clear()
          ..addAll(topRatedJson.map((e) => ItemsModel.fromJson(e)).toList());

        // ─── العروض ───
        final offersJson = response['offer'] as List<dynamic>? ?? [];
        offer
          ..clear()
          ..addAll(offersJson.map((e) {
            if (e is Map<String, dynamic>) {
              return OfferModel.fromJson(e);
            } else {
              print("⚠️ Unexpected offer item type: ${e.runtimeType}");
              return OfferModel(
                id: 0,
                offerTitle: '',
                offerTitleAr: '',
                offerDesc: '',
                offerDescAr: '',
                offerImage: '',
                offerDiscount: 0,
                startDate: '',
                endDate: '',
                active: 0,
              );
            }
          }).toList());

        // ─── في البداية نعرض كل المنتجات في البحث ───
        filteredItems
          ..clear()
          ..addAll(_allItems);

        // ─── Debug counts ───
        print("🔥 Categories: ${categories.length}");
        print("🔥 All Items: ${_allItems.length}");
        print("🔥 Top Selling: ${itemTopSelling.length}");
        print("🔥 New Items: ${itemNew.length}");
        print("🔥 Top Rated: ${toprating.length}");
        print("🔥 Offers: ${offer.length}");
      } else {
        statusRequest = StatusRequest.failure;
        print("⚠️ API returned success=false or statusRequest != success");
      }
    } catch (e, st) {
      statusRequest = StatusRequest.serverfailure;
      print("❌ Exception in _fetchHomeData: $e");
      print(st);
    }

    update();
  }

  // ─────────── البحث ───────────
  void applySearch(String query) {
    if (query.trim().isEmpty) {
      filteredItems
        ..clear()
        ..addAll(_allItems);
    } else {
      filteredItems
        ..clear()
        ..addAll(
          _allItems.where((item) =>
              item.itemsName.toLowerCase().contains(query.toLowerCase())),
        );
    }
    update();
  }

  void changeTab(int index) {
    currentIndex = index;
    update();
    switch (index) {
      case 0:
        Get.toNamed(AppRoute.homepage);

        break;
      case 1:
        Get.toNamed(AppRoute.myfavroite); // ✅ تأكد الاسم صح
        break;
      case 2:
        Get.toNamed(AppRoute.settings);
        break;
      case 3:
        Get.toNamed(AppRoute.NotificationsPage);
        break;
      case 4:
        Get.toNamed(AppRoute.offers);
        break;
    }
  }

  // ─────────── Bottom‑Navigation ───────────
  void changepage(int index) {
    currentIndex = index;
    update(); // يكفى لأن الـ body فى الـ HomePage يعتمد على currentIndex
  }

  void getItems({
    required List<Map<String, dynamic>> categories,
    required int selectedCat,
    required String categoryId,
  }) {
    Get.toNamed(
      '/items',
      arguments: {
        "categories": categories,
        "selectedcat": selectedCat,
        "catid": categoryId,
      },
    );
  }

  // void goToProductDetails(ItemsModel item) {
  //   Get.toNamed('/productdetails', arguments: {"itemsModel": item.toJson()});
  // }

  // ─────────── Debug ───────────
  void _logUser() {
    final prefs = _services.sharedPreferences;
    debugPrint(
      '👤 user_id=${prefs.getString("user_id")}, '
      'name=${prefs.getString("name")}',
    );
  }

  void goToProductDetails(ItemsModel itemsModel) {
    Get.toNamed(
      AppRoute.productdetails,
      arguments: {"item": itemsModel.toJson()},
    );
  }

  void AddCart(String itemId) {
    _cartApi.addCart(userId, itemId);
    Get.snackbar('تم اضافة المنتج', 'تمت إضافة المنتج بنجاح');
    update();

  }

  void RemoveChart(String itemId) {
    _cartApi.deleteCart(userId, itemId);
    Get.snackbar('تم حذف المنتج', 'تمت حذف المنتج بنجاح');
    update();
  
  }

  void AddFav(String itemId) {
    favoriteData.addFavorite(userId, itemId);
    Get.snackbar('تم اضافة المنتج', 'تمت إضافة المنتج بنجاح');
    update();

  }

  void RemoveFav(String itemId) {
    favoriteData.removeFavorite(userId, itemId);
    Get.snackbar('تم حذف المنتج', 'تمت حذف المنتج بنجاح');
    update();
 
  }



void goToOfferDetails( ) {
    Get.toNamed('offers');
  }



}

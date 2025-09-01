import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../core/class/statusrequest.dart';
import '../core/functions/handingdatacontroller.dart';
import '../core/services/services.dart';
import '../data/datasource/cart_data.dart';
import '../model/itemsmodel.dart';

class ProductDetailsControllerImp extends GetxController {
  final MyServices _services = Get.find();
  final CartData _cartApi = CartData(Get.find());
 

  ItemsModel? item;
  late final String _itemId;
  StatusRequest status = StatusRequest.none;
  int count = 0;
  bool isLoaded = false;
  double get priceAfterDiscount => item?.priceAfterDiscount ?? 0.0;
  double get itemOriginalPrice => item?.itemOriginalPrice ?? 0.0;

  final List<Map<String, dynamic>> subItems = [
    {"name": "red", "id": 1, "active": false},
    {"name": "yellow", "id": 2, "active": false},
    {"name": "black", "id": 3, "active": true},
  ];

  @override
  void onInit() {
    super.onInit();




    final args = Get.arguments as Map<String, dynamic>?;

    if (args == null || args['item'] == null) {
      _showSnack('خطأ', 'لم يتم تمرير بيانات المنتج');
      return;
    }

    final data = args['item'];
    if (data is ItemsModel) {
      item = data;  // تعيين القيمة مباشرة
    } else if (data is Map<String, dynamic>) {
      item = ItemsModel.fromJson(data);
    } else {
      _showSnack('خطأ', 'صيغة بيانات المنتج غير صالحة');
      if (kDebugMode) print('❌ صيغة غير صالحة: $data');
      return;
    }











    // final args = Get.arguments as Map<String, dynamic>?;
    // if (args == null || args['item'] == null) {
    //   _showSnack('خطأ', 'لم يتم تمرير بيانات المنتج');
    //   return;
    // }

    // final data = args['item'];
    // if (data is ItemsModel) {
    //   item = data;
    // } else if (data is Map<String, dynamic>) {
    //   item = ItemsModel.fromJson(data);
    // } else {
    //   _showSnack('خطأ', 'صيغة بيانات المنتج غير صالحة');
    //   if (kDebugMode) print('❌ صيغة غير صالحة: $data');
    //   return;
    // }
    

    _itemId = item!.itemsId.toString();
    isLoaded = true;

    _initCartCount();
  }

  Future<void> _initCartCount() async {
    final userId = _services.sharedPreferences.getString('user_id');
    if (userId == null) return;

    await _handleRequest(
      request: () => _cartApi.getCountCart(userId, _itemId),
      onSuccess: (data) => count = int.tryParse('$data') ?? 0,
    );
  }

  void add() {
    count++;
    update();
    _modifyCart(
      action: () => _cartApi.addCart(_userId, _itemId),
      message: 'تم إضافة المنتج إلى السلة',
    );
  }

  void remove() {
    if (count == 0) return;
    count--;
    update();
    _modifyCart(
      action: () => _cartApi.deleteCart(_userId, _itemId),
      message: 'تم إزالة المنتج من السلة',
    );
  }

  Future<void> _modifyCart({
    required Future<dynamic> Function() action,
    required String message,
  }) async {
    await _handleRequest(
      request: action,
      onSuccess: (_) => _showSnack('إشعار', message),
    );
  }

  String get _userId => _services.sharedPreferences.getString('user_id') ?? '';

  int get countItems => count;

  StatusRequest get statusRequest => status;

  void selectColor(int id) {
    for (var m in subItems) {
      m['active'] = (m['id'] == id);
    }
    update();
  }

  Future<void> _handleRequest({
    required Future<dynamic> Function() request,
    required void Function(dynamic data) onSuccess,
  }) async {
    status = StatusRequest.loading;
    update();

    try {
      final response = await request();
      status = handlingData(response);

      if (status == StatusRequest.success &&
          response is Map &&
          response['success'] == true) {
        onSuccess(response['data']);
      } else {
        _showSnack('خطأ', 'استجابة غير متوقعة من الخادم');
      }
    } catch (_) {
      status = StatusRequest.serverfailure;
      _showSnack('خطأ', 'حدث خطأ أثناء الاتصال بالخادم');
    }

    update();
  }

  void _showSnack(String title, String msg) {
    Get.rawSnackbar(title: title, messageText: Text(msg));
  }

  void changeActive(int index) {
    for (var i = 0; i < subItems.length; i++) {
      if (i == index) {
        subItems[i]['active'] = true;
      } else {
        subItems[i]['active'] = false;
      }
    }
    update();
  }
}

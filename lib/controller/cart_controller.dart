import 'package:ecommercee/core/class/statusrequest.dart';
import 'package:ecommercee/core/functions/handingdatacontroller.dart';
import 'package:ecommercee/core/services/services.dart';
import 'package:ecommercee/data/datasource/cart_data.dart';
import 'package:ecommercee/model/cartmodel.dart';
import 'package:ecommercee/model/couponmodel.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CartController extends GetxController {
  final CartData cartData = CartData(Get.find());
  final MyServices _myServices = Get.find();
  TextEditingController? controllercoupon;
   int? discountcoupon = 0;
  String? couponname;
  CouponModel? couponModel;

  late StatusRequest statusRequest;
  List<CartModel> cartItems = [];
int totalItemCount = 0;
double totalPrice = 0.0;

double totalPriceBeforeDisc  = 0.0; // السعر الأصلي لكل السلة
double totalPriceAfterDisc   = 0.0; // السعر بعد الخصم (كان totalPrice سابقاً)
double totalDiscount         = 0.0; // قيمة الخصم = قبل − بعد


  String get userId => _myServices.sharedPreferences.getString("user_id")!;

  get couponid => null;

  @override
   void onInit() {
    super.onInit();
    fetchCart(); // يجيب السلة أول ما الكنترولر يتبني
  }

  Future<void> addItem(String itemId) async {
    await _handleCartAction(
      action: () => cartData.addCart(userId, itemId),
      successMessage: "تم إضافة المنتج إلى السلة",
    );
  }

  Future<void> removeItem(String itemId) async {
    await _handleCartAction(
      action: () => cartData.deleteCart(userId, itemId),
      successMessage: "تم إزالة المنتج من السلة",
    );
  }

  Future<int> getItemCount(String itemId) async {
    statusRequest = StatusRequest.loading;
    final response = await cartData.getCountCart(userId, itemId);
    statusRequest = handlingData(response);

    if (statusRequest == StatusRequest.success &&
        response['success'] == true) {
      return int.tryParse(response['data'].toString()) ?? 0;
    }
    return 0;
  }

  Future<void> _handleCartAction({
    required Future<dynamic> Function() action,
    required String successMessage,
  }) async {
    statusRequest = StatusRequest.loading;
    update();

    final response = await action();
    statusRequest = handlingData(response);

    if (statusRequest == StatusRequest.success &&
        response['success'] == true) {
      Get.rawSnackbar(title: "إشعار", message: successMessage);
      await fetchCart(); // تحديث تلقائي بعد الإجراء
    }

    update();
  }

Future<void> fetchCart() async {
  statusRequest = StatusRequest.loading;
  update();

  final response = await cartData.viewCart(userId);
  statusRequest = handlingData(response);

  if (statusRequest == StatusRequest.success && response['success'] == true) {
    final List<dynamic> itemsData = List.from(response['data'] ?? []);
    final Map<String, dynamic> summary = Map<String, dynamic>.from(response['countprice'] ?? {});

    cartItems = itemsData.map((e) => CartModel.fromJson(e)).toList();

    totalItemCount       = int.tryParse("${summary['totalcount']}") ?? 0;
    totalPriceBeforeDisc = double.tryParse("${summary['totalprice_before_discount']}") ?? 0.0;
    totalPriceAfterDisc  = double.tryParse("${summary['totalprice_after_discount']}") ?? 0.0;
    totalDiscount        = double.tryParse("${summary['total_discount']}") 
                           ?? (totalPriceBeforeDisc - totalPriceAfterDisc);

    // نحسب الإجمالي الفعلي (بعد الخصم + الشحن مثلاً)
    totalPrice = totalPriceAfterDisc; 

    // 🔍 Debug
    debugPrint("✅ عدد المنتجات: $totalItemCount");
    debugPrint("💰 السعر قبل الخصم: $totalPriceBeforeDisc");
    debugPrint("💰 الخصم: $totalDiscount");
    debugPrint("💰 السعر بعد الخصم: $totalPriceAfterDisc");
  } else {
    statusRequest = StatusRequest.failure;
    debugPrint("❌ فشل في جلب بيانات السلة: ${response['message']}");
  }

  update();
}


  checkcoupon() async {
  statusRequest = StatusRequest.loading;
  update();

  var response = await cartData.checkCoupon(controllercoupon!.text);
  print("=============================== Controller $response ");
  statusRequest = handlingData(response);

  if (statusRequest == StatusRequest.success) {
    if (response['success'] == true) {
      Map<String, dynamic> datacoupon = response['data'];
      couponModel = CouponModel.fromJson(datacoupon);
      if (couponModel!.couponExpireDate.isBefore(DateTime.now())) {
          discountcoupon = 0;
            couponname = null;
          Get.snackbar("خطأ", "انتهت صلاحية الكوبون.");
       update();
        return;
}
      discountcoupon = couponModel!.couponDiscount;
      couponname = couponModel!.couponName;
    } else {
      discountcoupon = 0;
      couponname = null;
    }
  }

  update();
}






















  void resetCart() {
    cartItems.clear();
    totalPrice = 0.0;
    totalItemCount = 0;
  }

  void refreshCart() {
    resetCart();
    fetchCart();
  }
    void clearCart() {
    cartItems.clear();
    update();
  }
}

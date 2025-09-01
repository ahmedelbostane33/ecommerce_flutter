import 'package:ecommercee/controller/cart_controller.dart';
import 'package:ecommercee/core/class/statusrequest.dart';
import 'package:ecommercee/core/constant/routes.dart';
import 'package:ecommercee/core/functions/handingdatacontroller.dart';
import 'package:ecommercee/core/services/services.dart';
import 'package:ecommercee/data/address_data.dart';
import 'package:ecommercee/data/datasource/checkout_date.dart'; // تأكد من اسم الملف
import 'package:ecommercee/model/address_model.dart';
import 'package:ecommercee/model/cartmodel.dart';
import 'package:get/get.dart';

class CheckoutController extends GetxController {
  // ───────────── Dependencies ─────────────
  // الأفضل لو مُسجلين في bindings تستخدم Get.find()
  final AddressData addressData = AddressData(Get.find());
  final CheckoutData checkoutData = CheckoutData(Get.find());
  final MyServices myServices = Get.find();
  List<CartModel> cartItems = [];

  // اختياري: لو CartController مش مُسجّل، متعطّلش الكونترولر
  final CartController? cartController =
      Get.isRegistered<CartController>() ? Get.find<CartController>() : null;

  // ───────────── State ─────────────
  StatusRequest statusRequest = StatusRequest.none;
  String? paymentMethod; // تم تصحيح الاسم
  String? deliveryType;
  String? addressid;
  List<AddressModel> dataaddress = [];
  String? couponid;
  double priceorders = 0.0;
  String? coupondiscount;
  String defaultaddress = "";

  // ───────────── Lifecycle ─────────────
  @override
  void onInit() {
    final args = Get.arguments;

    couponid = (args?['couponid'] ?? "0").toString();
    priceorders =
        double.tryParse(args?['priceorder']?.toString() ?? "0") ?? 0.0;
    coupondiscount = (args?['discountcoupon'] ?? "0").toString();

    print("✅ Arguments: ${Get.arguments}");

    getShippingAddress();
    super.onInit();
  }

  // ───────────── Actions ─────────────
  void choosePaymentMethod(String val) {
    paymentMethod = val;
  switch(val){
    case "1":
    Get.toNamed(AppRoute.Paymentcardpage);
    break;
    case "0":
    break;
  }


    update();
  }

  void chooseDeliveryType(String val) {
    deliveryType = val;
    update();
  }

  void chooseShippingAddress(String val) {
    addressid = val;
    update();
  }

  Future<void> getShippingAddress() async {
    statusRequest = StatusRequest.loading;
    update();

    try {
      final userId = myServices.sharedPreferences.getString("user_id");
      if (userId == null) {
        statusRequest = StatusRequest.failure;
        update();
        Get.snackbar("Error", "User not logged in");
        return;
      }

      final response = await addressData.getData(userId);
      print('🟡 Response: $response');

      statusRequest = handlingData(response);

      if (statusRequest == StatusRequest.success &&
          response['success'] == true) {
        final List listdata = response['data'] ?? [];
        dataaddress = listdata.map((e) => AddressModel.fromJson(e)).toList();

        if (dataaddress.isNotEmpty) {
          defaultaddress =
              dataaddress.first.addressid.toString(); // ✅ id بدل addressid
          addressid = defaultaddress; // ✅ عيّن عنوان افتراضي
        } else {
          defaultaddress = "";
          addressid = null;
        }
      } else {
        statusRequest = StatusRequest.failure;
      }
    } catch (e) {
      print("❌ Error while loading addresses: $e");
      statusRequest = StatusRequest.serverfailure;
    }

    update();
  }

  checkout() async {
    if (paymentMethod == null) {
      Get.snackbar("Error", "Please select a payment method");
      return;
    }
    if (deliveryType == null) {
      Get.snackbar("Error", "Please select a order Type");
      return;
    }
    if (addressid == null) {
      Get.snackbar("Error", "Please select a address");
      return;
    }

    // نوع البيانات موحّد
    final int couponIdNum = int.tryParse(couponid ?? "0") ?? 0;
    final double couponDiscountNum =
        double.tryParse(coupondiscount ?? "0") ?? 0.0;

    Map data = {
      "user_id": myServices.sharedPreferences.getString("user_id"),
      "address_id": addressid,
      "orders_type": deliveryType,
      "pricedelivery": 10,
      "orders_price": priceorders,
      "couponid": couponid ?? 0,
      "coupondiscount": coupondiscount ?? "0",
      "paymentmethod": paymentMethod,
    };

    var response = await checkoutData.checkout(data);

    print("=============================== Controller $response ");

    statusRequest = handlingData(response);

    if (StatusRequest.success == statusRequest) {
      if (response['success'] == true) {
        cartController?.clearCart();
        Get.offAllNamed(AppRoute.homepage);
        // cartController.clearCart();
        Get.snackbar("Success", "the order was successfully");
      } else {
        statusRequest = StatusRequest.none;
        Get.snackbar("Error", "try again");
      }
    }
    update();
  }
}

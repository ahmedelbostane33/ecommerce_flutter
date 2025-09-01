import 'package:ecommercee/core/class/statusrequest.dart';
import 'package:ecommercee/core/constant/routes.dart';
import 'package:ecommercee/core/functions/handingdatacontroller.dart';
import 'package:ecommercee/core/services/services.dart';
import 'package:ecommercee/data/datasource/deliveryData/deliveryData.dart';
import 'package:ecommercee/model/order_model.dart';
import 'package:get/get.dart';

class HomeDeliveryController extends GetxController {
  // استدعاء API
  Deliverydata deliverydata = Deliverydata(Get.find());
  AcceptOrder acceptOrder = AcceptOrder(Get.find());
  DeliverAprove deliverAprove = DeliverAprove(Get.find());

  // خدمة التخزين المحلي
  MyServices myServices = Get.find();
    int currentIndex = 0;

  // حالة الطلب الحالية
  StatusRequest statusRequest = StatusRequest.none;

  // قائمة البيانات الراجعة
  List<OrderModel> orders = [];

  get rating => null;

  get notifications => null;


  /// جلب البيانات من السيرفر
  getData() async {
    statusRequest = StatusRequest.loading;
    update();

    var response = await deliverydata.getData();
    statusRequest = handlingData(response);
    print("📦 البيانات الخام الراجعة من السيرفر: ${response['data']}");
    print("📦 حالة الطلب الحالية: $statusRequest");

    if (statusRequest == StatusRequest.success &&
        response['success'] == true &&
        response['data'] is List) {
      orders = (response['data'] as List)
          .map((e) => OrderModel.fromJson(e))
          .toList();
    } else {
      statusRequest = StatusRequest.failure;
    }

    update();
  }

  void acceptOrders(String orderid) async {
    statusRequest = StatusRequest.loading;
    update();

    // جلب بيانات المستخدم من SharedPreferences
    // String? userId = myServices.sharedPreferences.getString("user_id");
    String? deliveryId = myServices.sharedPreferences.getString("delivery_id");

    // التحقق من القيم
    if (deliveryId == null) {
      Get.snackbar("خطأ", "معلومات المستخدم غير موجودة");
      print(" deliveryId: $deliveryId");
      update();
      return;
    }

    var response = await acceptOrder.getData(
      orderid,
      // userId: userId,
      deliveryId: deliveryId,
    );

    statusRequest = handlingData(response);

    if (response['success'] == true && response['order'] != null) {
      final order = response['order'];

      await myServices.sharedPreferences
          .setString("delivery_id", order['delivery_id'].toString());
      await myServices.sharedPreferences
          .setString("delivery_name", order['delivery_name'] ?? "");
      await myServices.sharedPreferences
          .setString("delivery_phone", order['delivery_phone'] ?? "");

      Get.snackbar("نجاح", response['message']);
      await getData();
      // تحديث قائمة الطلبات
    } else {
      Get.snackbar("خطأ", response['message'] ?? "حدث خطأ ما");
    }

    update();
  }

  void aproveOrders(String deliveryId) async {
  statusRequest = StatusRequest.loading;
  update();

  var response = await deliverAprove.getData(deliveryId);
  statusRequest = handlingData(response);

  if (statusRequest == StatusRequest.success && response['success'] == true) {
    if (response['orders'] != null && (response['orders'] as List).isNotEmpty) {
      // لو فيه بيانات
      orders = (response['orders'] as List)
          .map((e) => OrderModel.fromJson(e))
          .toList();
          print("🔥 Orders Count: ${orders.length}");
    } else {
      // لو الـ orders راجعة فاضية
      orders = [];
      Get.snackbar("تنبيه", response['message'] ?? "لا توجد طلبات حالياً");
    }
  } else {
    statusRequest = StatusRequest.failure;
    Get.snackbar("خطأ ❌", response['message'] ?? "فشل في تحميل الطلبات");
  }

  update();
}





void changeTab(int index) {
    currentIndex = index;
    update();
    switch (index) {
      case 0:
        Get.toNamed(AppRoute.deliveryhome);

        break;
      case 1:
        Get.toNamed(AppRoute.ApprovedOrders);
     
        break;
      case 2:
        Get.toNamed(AppRoute.Deliversettings);
        break;
      case 3:
        Get.toNamed(AppRoute.Deliverynotifications);
        break;
      case 4:
       Get.toNamed(AppRoute.CashOrders);
        break;
        case 5:
        Get.toNamed(AppRoute.Deliversettings);
        break;
        case 6:
        Get.toNamed(AppRoute.rating);
    }
  }

  // ─────────── Bottom‑Navigation ───────────
  void changepage(int index) {
    currentIndex = index;
    update();
  }





  /// يتم استدعاؤها تلقائيًا عند تحميل الصفحة
  @override
  void onInit() {
    getData();

    super.onInit();
  }

  void approveOrder(int ordersId) {}

  void deliveredOrder(int ordersId) {

  }
}

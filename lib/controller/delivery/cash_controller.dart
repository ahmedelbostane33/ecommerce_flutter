import 'package:ecommercee/core/constant/routes.dart';
import 'package:ecommercee/data/datasource/deliveryData/deliveryData.dart';
import 'package:ecommercee/model/order_model.dart';
import 'package:get/get.dart';
import 'package:ecommercee/core/class/statusrequest.dart';
import 'package:ecommercee/core/functions/handingdatacontroller.dart';
import 'package:ecommercee/core/services/services.dart';

class CashController extends GetxController {
  StatusRequest statusRequest = StatusRequest.none;
  List<OrderModel> orders = [];
  DeliverAprove deliverAprove = DeliverAprove(Get.find());
  DeliveryComplete deliveryComplete = DeliveryComplete(Get.find());
  CollectCash collectCash = CollectCash(Get.find());
  GetCash getCash = GetCash(Get.find());
  bool isDeliverd = false;

  MyServices myServices = Get.find();

  int currentIndex = 0;

  @override
  void onInit() {
    super.onInit();
    String? deliveryId = myServices.sharedPreferences.getString("delivery_id");
    if (deliveryId != null) {
      CashCollect(deliveryId);
    }
  }

  // جلب الطلبات الموافق عليها

  // تأكيد التوصيل

  void CashCollect(String deliveryId) async {
    statusRequest = StatusRequest.loading;
    update();

    // هات deliveryId من SharedPreferences
    String? deliveryId = myServices.sharedPreferences.getString("delivery_id");

    if (deliveryId == null) {
      Get.snackbar("خطأ ❌", "لم يتم العثور على المندوب");
      statusRequest = StatusRequest.failure;
      update();
      return;
    }

    var response = await getCash.getData(deliveryId);
    statusRequest = handlingData(response);

    if (statusRequest == StatusRequest.success && response['success'] == true) {
      if (response['data'] != null && (response['data'] as List).isNotEmpty) {
        // لو فيه بيانات
        orders = (response['data'] as List)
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
}

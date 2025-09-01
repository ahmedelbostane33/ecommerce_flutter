import 'package:ecommercee/core/class/statusrequest.dart';
import 'package:ecommercee/core/functions/handingdatacontroller.dart';
import 'package:ecommercee/core/services/services.dart';
import 'package:ecommercee/data/datasource/Admin/orderData.dart';
import 'package:ecommercee/model/order_model.dart';
import 'package:get/get.dart';

class AdminOrdersController extends GetxController {
  OrderData orderData = OrderData(Get.find());
  AcceptOrder acceptOrder = AcceptOrder(Get.find());
  List<OrderModel> orders = [];
  bool isLoading = true;
  MyServices myServices = Get.find();
  StatusRequest statusRequest = StatusRequest.none;

  @override
  void onInit() {
    getOrders();
    super.onInit();
  }

  void acceptOrders(String orderid) async {
    statusRequest = StatusRequest.loading;
    update();

    String? adminId = myServices.sharedPreferences.getString("admin_id");

    if (adminId == null) {
      Get.snackbar("خطأ", "معلومات المدير غير موجودة");
      statusRequest = StatusRequest.failure;
      update();
      return;
    }

    var response = await acceptOrder.AccpaptedOrder(orderid, AdminId: adminId);

    statusRequest = handlingData(response);
    if (statusRequest == StatusRequest.success) {
      if (response['success'] == true) {
        Get.snackbar("نجاح", "تم قبول الطلب بنجاح");
        getOrders(); // عشان يجيب الطلبات بعد التحديث
      } else {
        Get.snackbar("خطأ", response['message']);
      }
    }
    update();
  }

  getOrders() async {
    try {
      isLoading = true;
      update();

      var response = await orderData.getData();
      if (response['success'] == true && response['data'] != null) {
        orders = List<OrderModel>.from(
          response['data'].map((e) => OrderModel.fromJson(e)),
        );
      } else {
        orders.clear();
      }
    } catch (e) {
      orders.clear();
      print("Error fetching orders: $e");
    } finally {
      isLoading = false;
      update();
    }
  }
}
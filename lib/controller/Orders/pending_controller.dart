
import 'package:ecommercee/core/class/statusrequest.dart';
import 'package:ecommercee/core/functions/handingdatacontroller.dart';
import 'package:ecommercee/core/services/services.dart';
import 'package:ecommercee/data/datasource/Orders/pending_data.dart';
import 'package:ecommercee/model/order_model.dart';
import 'package:ecommercee/model/ordersmodel.dart';
import 'package:get/get.dart';

class OrdersPendingController extends GetxController {
  List<OrderModel> data = [];
  StatusRequest statusRequest = StatusRequest.loading;
  MyServices myServices = Get.find();
  OrdersPendingData ordersPendingData = OrdersPendingData(Get.find());
  
  @override
  void onInit() {
    getOrders();
    super.onInit();
  }

  String printOrderType(String val) {
    if (val == "0") {
      return "delivery";
    } else {
      return "recviev";
    }
  }

  String printPaymentMethod(String val) {
    if (val == "0") {
      return "cash on delivery";
    } else {
      return "payment card";
    }
  }

  String printOrderStatus(String val) {
    if (val == "0") {
      return "Pending Approval";
    } else if (val == "1") {
      return "The Order is being Prepared ";
    } else if (val == "2") {
      return "Ready To Picked up by Delivery man";
    } else if (val == "3") {
      return "On The Way";
    } else {
      return "Archive";
    }
  }

 getOrders() async {
  try {
    statusRequest = StatusRequest.loading;
    update();

    final userId = myServices.sharedPreferences.getString("user_id");
    print("🟢 Step 1 - User ID: $userId");

    if (userId == null) {
      print("❌ Error: User ID is null");
      statusRequest = StatusRequest.failure;
      update();
      return;
    }

    var response = await ordersPendingData.getData(userId);
    print("🟢 Step 2 - Response: $response");

    statusRequest = handlingData(response);
    print("🟢 Step 3 - Status Request: $statusRequest");

    if (statusRequest == StatusRequest.success) {
      if (response['success'] == true) {
        List listdata = response['data'];
        print("🟢 Step 4 - Orders Length: ${listdata.length}");
        data = listdata.map((e) => OrderModel.fromJson(e)).toList();
      } else {
        print("❌ Step 4 - API returned success: false");
        statusRequest = StatusRequest.failure;
        data = [];
      }
    } else {
      print("❌ Step 3 - Handling data failed");
    }
  } catch (e) {
    print("❌ Exception in getOrders: $e");
    statusRequest = StatusRequest.failure;
  }

  update();
}


deletOrder(String orderid) async {
  statusRequest = StatusRequest.loading;
  update();

  var response = await ordersPendingData.deleteData(orderid);
  print("response delete order: ${response.toString()}");

  statusRequest = handlingData(response); 

  if (statusRequest == StatusRequest.success) {
    if (response['suscess'] == true) {
      await getOrders(); // بدل ما تمسح وتستدعي تاني
    } else {
      statusRequest = StatusRequest.failure;
    }
  }
  update(); // مهم علشان تحدث الواجهة بعد العملية
}


ratingsubmit(String orderid, double rate, String comment) async {
  statusRequest = StatusRequest.loading;
  update();

  var response = await ordersPendingData.ritingData(orderid, rate.toString(), comment);
  print("response rating: ${response.toString()}");

  statusRequest = handlingData(response);

  if (statusRequest == StatusRequest.success) {
    if (response['success'] == true) {
      List listdata = response['data'];
       data.clear();
      data.addAll(listdata.map((e) => OrderModel.fromJson(e)).toList());
      statusRequest = StatusRequest.success;
      Get.back(); // Close the dialog
      getOrders(); // Refresh the orders list
    } else {
      statusRequest = StatusRequest.failure;
    }
  }
  update();
}













getOrderDetails(OrdersModel orderModel) {
    Get.toNamed("/ordersdetails", arguments: {"ordersModel": orderModel});
  }
  refrehOrder() {
    getOrders();
  }
}

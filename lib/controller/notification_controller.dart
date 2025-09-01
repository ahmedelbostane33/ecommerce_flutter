import 'package:ecommercee/core/class/statusrequest.dart';
import 'package:ecommercee/core/functions/handingdatacontroller.dart';
import 'package:ecommercee/core/services/services.dart';
import 'package:ecommercee/data/datasource/Orders/notification_data.dart';
import 'package:get/get.dart';


class NotificationController extends GetxController {
  NotificationData notificationData = NotificationData(Get.find());

  List data = [];

  late StatusRequest statusRequest;

  MyServices myServices = Get.find();

  getData() async {
    statusRequest = StatusRequest.loading;
    final userId = myServices.sharedPreferences.getString("user_id");
if (userId == null) {
  print("❌ لا يوجد user_id في SharedPreferences");
  statusRequest = StatusRequest.failure;
  update();
  return;
}

var response = await notificationData.getData(userId);
    print("=============================== Controller $response ");
    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      // Start backend
      if (response['success'] == true) {
        data.addAll(response['data']);
      } else {
        statusRequest = StatusRequest.failure;
      }
      // End
    }
    update();
  }

  
  refreshData() {
  data.clear();
  getData();
}

  @override
  void onInit() {
    getData();
    super.onInit();
  }
}
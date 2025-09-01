import 'package:ecommercee/core/class/statusrequest.dart';
import 'package:ecommercee/core/services/services.dart';
import 'package:ecommercee/data/datasource/Admin/AdminDashboardData.dart';
import 'package:ecommercee/model/Dashboard_model.dart';
import 'package:get/get.dart';

class AdmindashboardController extends GetxController {
  AdminDashboardData dashboardData = AdminDashboardData(Get.find());

  var dashboardModel = <DashboardModel>[].obs; // Observable list
  var isLoading = true.obs; // Observable loading
  MyServices myServices = Get.find();
  StatusRequest statusRequest = StatusRequest.none;

  @override
  void onInit() {
    fetchDashboardData();
    super.onInit();
  }

  fetchDashboardData() async {
    try {
      isLoading.value = true;

      var response = await dashboardData.getDashboardData();
      if (response['success'] == true && response['data'] != null) {
        // إذا response['data'] Map مش List
        dashboardModel.addAll([DashboardModel.fromJson(response['data'])]);
        statusRequest = StatusRequest.success;
      } else {
        dashboardModel.clear();
        statusRequest = StatusRequest.failure;
      }
    } catch (e) {
      dashboardModel.clear();
      statusRequest = StatusRequest.error;
      print("Error fetching dashboard: $e");
    } finally {
      isLoading.value = false;
    }
  }
}

import 'package:ecommercee/core/class/statusrequest.dart';
import 'package:ecommercee/data/datasource/custmer_data.dart';
import 'package:ecommercee/model/customer_model.dart';
import 'package:get/get.dart';

class AdminUsersController extends GetxController
  {
 
final CustomerDataSource customerDataSource = CustomerDataSource(Get.find());

  StatusRequest statusRequest = StatusRequest.none;
  List<CustomerModel> customers = [];
AddressModel? addressModel; 

  /// استدعاء البيانات
  Future<void> getUsers() async {
    statusRequest = StatusRequest.loading;
    update();

    try {
      final response = await customerDataSource.getCustomers();

      if (response['success'] == true && response['data'] != null) {
        customers = List<CustomerModel>.from(
          response['data'].map((e) => CustomerModel.fromJson(e)),
        );
        statusRequest = StatusRequest.success;
      } else {
        customers.clear();
        statusRequest = StatusRequest.failure;
      }
    } catch (e) {
      print("Error fetching customers: $e");
      customers.clear();
      statusRequest = StatusRequest.error;
    } finally {
      update();
    }
  }

  @override
  void onInit() {
    super.onInit();
    getUsers(); // ينفذ تلقائي عند فتح الصفحة
  }


}
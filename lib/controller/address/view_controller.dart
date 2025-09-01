import 'package:ecommercee/core/class/statusrequest.dart';
import 'package:ecommercee/core/functions/handingdatacontroller.dart';
import 'package:ecommercee/core/services/services.dart';
import 'package:ecommercee/data/address_data.dart';
import 'package:ecommercee/model/address_model.dart';
import 'package:get/get.dart';

class AddressViewController extends GetxController {
  AddressData addressData = AddressData(Get.find());

  List<AddressModel> data = [];

  late StatusRequest statusRequest;

  MyServices myServices = Get.find();

  deleteAddress(String addressid , ) {
    addressData.deleteData(addressid);
    data.removeWhere((element) => element.addressid == addressid);
    update();
  }

  getData() async {
  statusRequest = StatusRequest.loading;
  update();

  String? userId = myServices.sharedPreferences.getString("user_id");
  if (userId == null) {
    print("❌ لا يوجد user_id في SharedPreferences");
    statusRequest = StatusRequest.failure;
    update();
    return;
  }

  var response = await addressData.getData(userId);

  print("=============================== Controller $response ");

  statusRequest = handlingData(response);

  if (StatusRequest.success == statusRequest) {
    if (response['success'] == true) {
      List listdata = response['data'];
      data.clear(); // مهم: نظف البيانات القديمة قبل الإضافة
      data.addAll(listdata.map((e) => AddressModel.fromJson(e)));
      if (data.isEmpty) {
        statusRequest = StatusRequest.failure;
      }
    } else {
      statusRequest = StatusRequest.failure;
    }
  }

  update();
}


  @override
  void onInit() {
    getData();
    super.onInit();
  }
}
import 'package:ecommercee/core/class/statusrequest.dart';
import 'package:ecommercee/core/functions/handingdatacontroller.dart';
import 'package:ecommercee/core/services/services.dart';
import 'package:ecommercee/data/datasource/offer_data.dart';
import 'package:ecommercee/model/cartmodel.dart';
import 'package:get/get.dart';

class OfferController extends GetxController {
  OfferData offerData = OfferData(Get.find());
  MyServices myServices = Get.find();

  List<ItemModel> data = [];
  StatusRequest statusRequest = StatusRequest.none;
  get image => "assets/svg/img/" ;
  @override
  void onInit() {
    super.onInit();
    getOfferData(); // تنفيذ الدالة عند البداية
  }

  void getOfferData() async {
    statusRequest = StatusRequest.loading;
    update();

    var response = await offerData.getData();

    statusRequest = handlingData(response);

    if (statusRequest == StatusRequest.success) {
      if (response['success'] == true) {
        data = List<ItemModel>.from(
            response['data'].map((e) => ItemModel.fromJson(e)));
      } else {
        statusRequest = StatusRequest.failure;
      }
    }

    update();
  }
}

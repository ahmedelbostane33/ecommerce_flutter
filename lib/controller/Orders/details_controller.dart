
import 'package:ecommercee/core/class/statusrequest.dart';
import 'package:ecommercee/core/functions/handingdatacontroller.dart';
import 'package:ecommercee/data/datasource/Orders/details_data.dart';
import 'package:ecommercee/model/cartmodel.dart';
import 'package:ecommercee/model/order_model.dart';
import 'package:get/get.dart';

class OrdersDetailsController extends GetxController {
  OrdersDetailsData ordersDetailsData = OrdersDetailsData(Get.find());

  List<CartModel> data = [];

  late StatusRequest statusRequest;
  late OrderModel ordersModel;

  // Completer<GoogleMapController>? completercontroller;

  // List<Marker> markers = [];

  // double? lat;
  // double? long;

  // CameraPosition? cameraPosition;

  // intialData() {
  //   if (ordersModel.ordersType == "0") {
  //     cameraPosition = CameraPosition(
  //       target: LatLng(double.parse(ordersModel.addressLat!),
  //           double.parse(ordersModel.addressLong!)),
  //       zoom: 12.4746,
  //     );
  //     markers.add(Marker(
  //         markerId: MarkerId("1"),
  //         position: LatLng(double.parse(ordersModel.addressLat!),
  //             double.parse(ordersModel.addressLong!))));
  //   }
  // }

  @override
  void onInit() {
    statusRequest = StatusRequest.none;
    final arg = Get.arguments['ordersmodel'];
    if (arg != null && arg is OrderModel) {
      ordersModel = arg;
    } else {
      // التعامل مع الحالة لما تكون null أو النوع غلط
      print('❌ ordersmodel not passed or wrong type');
      Get.back(); // ترجع للشاشة السابقة أو تعرض رسالة
      return;
    }

    getData();
    super.onInit();
  }

  getData() async {
    statusRequest = StatusRequest.loading;

    var response =
        await ordersDetailsData.getData(ordersModel.ordersId.toString());

    print("=============================== Controller $response ");

    statusRequest = handlingData(response);

    if (StatusRequest.success == statusRequest) {
      // Start backend
      if (response['success'] == true && response['data'] != null) {
        List carts = response['data']['carts'] ?? [];
        data.addAll(carts.map((e) => CartModel.fromJson(e)));
      } else {
        statusRequest = StatusRequest.failure;
      }
      // End
    }
    update();
  }
}

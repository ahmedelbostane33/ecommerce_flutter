// import 'package:ecommercee/core/class/crud.dart';
// import 'package:ecommercee/core/class/statusrequest.dart';
// import 'package:ecommercee/core/functions/handingdatacontroller.dart';
// import 'package:ecommercee/linkapi.dart';
// import 'package:ecommercee/model/itemsmodel.dart';
// import 'package:get/get.dart';
// import 'package:get/get_core/src/get_main.dart';
// import 'package:get/get_state_manager/src/simple/get_controllers.dart';

// class ProductDetailsControllerImp extends GetxController {
//   late ItemsModel item;
//   StatusRequest statusRequest = StatusRequest.none;

//   @override
//   void onInit() {
//     final itemId = Get.arguments['itemId']; // ← استقبال ID
//     fetchItemFromApi(itemId); // ← جلب البيانات من السيرفر
//     super.onInit();
//   }

//   void fetchItemFromApi(String itemId) async {
//     statusRequest = StatusRequest.loading;
//     update();

//     final response = await Crud.getData(AppLink.item(itemId));

//     statusRequest = handlingData(response);
//     if (statusRequest == StatusRequest.success && response['success'] == true) {
//       item = ItemsModel.fromJson(response['data']['item']); // ✅ تم التخزين
//     } else {
//       statusRequest = StatusRequest.failure;
//     }

//     update();
//   }
// }

//   // void goToPageProductDetails(ItemsModel itemsModel) {
//   //   Get.toNamed(AppLink.productDetails, arguments: {'itemsModel': itemsModel});
//   // }



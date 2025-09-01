import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import '../../core/class/statusrequest.dart';
import '../../core/functions/handingdatacontroller.dart';
import '../../data/datasource/home_data.dart';
import '../../model/itemsmodel.dart';

class SearchMixController extends GetxController {
  List<ItemsModel> listdata = [];
  late StatusRequest statusRequest;
  final TextEditingController searchController = TextEditingController();
  late TextEditingController search;

  bool isSearch = false;

  final HomeData homedata = HomeData(Get.find());

  @override
  void onInit() {
    search = TextEditingController();
    super.onInit();
  }

  void checkSearch(String val) {
    if (val.isEmpty) {
      isSearch = false;
      listdata.clear();
      statusRequest = StatusRequest.none;
    } else {
      isSearch = true;
      searchData();
    }
    update();
  }

  void onSearchItems() {
    isSearch = true;
    searchData();
    update();
  }

 void searchData([String? keyword]) async {
  statusRequest = StatusRequest.loading;
  update();

  final query = keyword ?? search.text;

  final response = await homedata.searchData(query);
  print("🔍 Search Response: $response");

  statusRequest = handlingData(response);
  if (statusRequest == StatusRequest.success && response['success'] == true) {
    listdata.clear();
    List responsedata = response['data'];
    listdata.addAll(responsedata.map((e) => ItemsModel.fromJson(e)));
  } else {
    statusRequest = StatusRequest.failure;
  }

  update();
}
void clearSearch() {
  search.clear();
  listdata.clear();
  isSearch = false;
  statusRequest = StatusRequest.none;
  update();
}


}




// class SafeTextController {
//   static TextEditingController ensure(TextEditingController? controller) {
//     return controller ?? TextEditingController();
//   }

//   static void dispose(TextEditingController? controller) {
//     if (controller?.hasListeners ?? false) {
//       controller?.dispose();
//     }
//   }



import 'package:get/get.dart';
import 'package:ecommercee/model/cartmodel.dart';
import 'package:ecommercee/data/datasource/Admin/AdminSearchData.dart';
import 'package:ecommercee/core/class/crud.dart';

class AdminSearchController extends GetxController {
  var isLoading = false.obs;
  var searchResult = <ItemModel>[].obs;

  final AdminSearchData _adminSearchData = AdminSearchData(Crud());

  Future<void> searchItem(String query) async {
    if (query.trim().isEmpty) {
      searchResult.clear();
      return;
    }

    try {
      isLoading.value = true;

      final response = await _adminSearchData.postData(query);

      if (response['success'] == true) {
        final List data = response['data'];
        searchResult.value = data.map((item) => ItemModel.fromJson(item)).toList();
      } else {
        searchResult.clear();
        Get.snackbar("⚠️ تنبيه", response['message'] ?? "حدث خطأ غير متوقع");
      }
    } catch (e) {
      searchResult.clear();
      Get.snackbar("❌ خطأ", e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

Future<void> deleteCategory(int id, int cattid) async {
  try {
    var uri = Uri.parse("http://127.0.0.1:8000/api/deletecategory/$id");
    var response = await http.delete(uri);

    if (response.statusCode == 200) {
      print("Category deleted successfully");
      Get.snackbar("تم الحذف", "تم حذف المنتج بنجاح ✅",
          backgroundColor: Colors.green, colorText: Colors.white);
      // هنا محتاج تعيد تحميل المنتجات من السيرفر بعد الحذف
    } else {
      Get.snackbar("فشل الحذف", "حدث خطأ أثناء حذف المنتج ❌",
          backgroundColor: Colors.red, colorText: Colors.white);
    }
  } catch (e) {
    Get.snackbar("خطأ", e.toString(),
        backgroundColor: Colors.red, colorText: Colors.white);
  }
}

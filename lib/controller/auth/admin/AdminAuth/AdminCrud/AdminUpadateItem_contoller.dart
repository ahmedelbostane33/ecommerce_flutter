import 'package:ecommercee/data/datasource/Admin/itemData.dart';
import 'package:ecommercee/model/cartmodel.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart';

class AdminUpdateItemController extends GetxController {
  List<ItemModel> products = [];
  bool isLoading = false;
  Itemdata itemData = Itemdata(Get.find());

  AdminUpdateItemController(find);

  Future<bool> updateItem({
    required int id,
    required Map<String, String> fields,
    XFile? itemImage, // بدل File استخدم XFile عشان يشتغل على Web و Mobile
  }) async {
    print("📦 البيانات المرسلة:");
    fields.forEach((key, value) {
      print("   $key => $value");
    });

    try {
      Get.dialog(
        const Center(child: CircularProgressIndicator()),
        barrierDismissible: false,
      );

      var uri = Uri.parse("http://127.0.0.1:8000/api/updateitem/$id");
      var request = http.MultipartRequest('POST', uri);
      request.fields.addAll(fields);

      if (itemImage != null) {
        if (kIsWeb) {
          // في الويب بنستخدم bytes
          Uint8List bytes = await itemImage.readAsBytes();
          request.files.add(
            http.MultipartFile.fromBytes(
              'items_image',
              bytes,
              filename: itemImage.name,
            ),
          );
        } else {
          // في الموبايل بنستخدم File عادي
          var stream = http.ByteStream(itemImage.openRead());
          var length = await itemImage.length();
          var multipartFile = http.MultipartFile(
            'items_image',
            stream,
            length,
            filename: basename(itemImage.path),
          );
          request.files.add(multipartFile);
        }
      }

      var response = await request.send();
      Get.back();

      if (response.statusCode == 200) {
        Get.defaultDialog(
          title: 'تم التعديل',
          middleText: 'تم تعديل المنتج بنجاح ✅',
          backgroundColor: Colors.white,
          titleStyle:
              const TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
          middleTextStyle: const TextStyle(color: Colors.black),
        );
        return true;
      } else {
        Get.defaultDialog(
          title: 'فشل التعديل',
          middleText: 'حدث خطأ أثناء تعديل المنتج ❌',
          backgroundColor: Colors.white,
          titleStyle:
              const TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
          middleTextStyle: const TextStyle(color: Colors.black),
        );
        return false;
      }
    } catch (e) {
      Get.back();
      Get.defaultDialog(
        title: 'خطأ',
        middleText: e.toString(),
        backgroundColor: Colors.white,
        titleStyle: const TextStyle(color: Colors.red),
        middleTextStyle: const TextStyle(color: Colors.black),
      );
      return false;
    }
  }
}

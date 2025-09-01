import 'dart:typed_data';
import 'package:ecommercee/data/datasource/Admin/catgoryData.dart';
import 'package:ecommercee/model/categoriesmodel.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import 'package:image_picker/image_picker.dart';

class CategoryAdminController extends GetxController {
  final CategoryData categoryData = CategoryData(Get.find());

  List<CategoriesModel> categories = [];
  bool isLoading = false;

  @override
  void onInit() {
    fetchCategories(); // ضروري جدًا
    super.onInit();
  }

  Future<Map<String, dynamic>> addCategoryWithImageWeb({
    required Map<String, String> data,
    required String filename,
    required Uint8List imageBytes,
  }) async {
    isLoading = true;
    update();

    try {
      final request = http.MultipartRequest(
        "POST",
        Uri.parse("http://127.0.0.1:8000/api/addcatgory"),
      );

      request.fields.addAll(data);

      request.files.add(
        http.MultipartFile.fromBytes(
          'categories_image',
          imageBytes,
          filename: filename,
        ),
      );

      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);

      if (response.statusCode == 200) {
        await fetchCategories();
        print('$response.body');
        return {"success": true, "data": response.body};
      } else {
        return {
          "success": false,
          "error": response.body,
          "status": response.statusCode,
        };
      }
    } catch (e) {
      return {"success": false, "error": e.toString()};
    } finally {
      isLoading = false;
      update();
    }
  }

  Future<void> fetchCategories() async {
    isLoading = true;
    update();

    try {
      final response = await categoryData.getAllCategories();

      if (response['success'] == true && response['data'] != null) {
        categories = List<CategoriesModel>.from(
          response['data'].map((e) => CategoriesModel.fromJson(e)),
        );
      } else {
        categories.clear();
      }
    } catch (e) {
      print("Error fetching categories: $e");
      categories.clear();
    } finally {
      isLoading = false;
      update();
    }
  }

  Future<void> deleteCategory(String id, String imageName) async {
    isLoading = true;
    update();

    try {
      final response = await categoryData.deleteCategory(id, imageName);

      if (response['success'] == true) {
        await fetchCategories(); // تحديث بعد الحذف
      }
    } catch (e) {
      print("Error deleting category: $e");
    } finally {
      isLoading = false;
      update();
    }
  }


Future<void> uploadCategoryWeb(
  String name,
  String nameAr,
  String filename,
  Uint8List imageBytes,
) async {
  final uri = Uri.parse("http://127.0.0.1:8000/api/addcategory");

  // ✅ تحديد نوع الصورة ديناميكي من الامتداد
  final extension = filename.split('.').last.toLowerCase();
  String mimeType;
  switch (extension) {
    case 'png':
      mimeType = 'image/png';
      break;
    case 'jpg':
    case 'jpeg':
      mimeType = 'image/jpeg';
      break;
    case 'svg':
      mimeType = 'image/svg+xml';
      break;
    default:
      mimeType = 'application/octet-stream';
  }

  final request = http.MultipartRequest("POST", uri)
    ..fields['categories_name'] = name
    ..fields['categories_name_ar'] = nameAr
    ..files.add(
      http.MultipartFile.fromBytes(
        'categories_image',
        imageBytes,
        filename: filename,
        contentType: MediaType.parse(mimeType), // ✅ النوع حسب الامتداد
      ),
    );

  final streamedResponse = await request.send();
  final response = await http.Response.fromStream(streamedResponse);

  if (response.statusCode == 200) {
    print("✅ تمت الإضافة بنجاح: ${response.body}");
  } else {
    print("❌ فشل في الإضافة: ${response.statusCode} | ${response.body}");
  }
}


  Future<bool> updateCatgory({
    required int id,
    required Map<String, String> fields,
    XFile? catgoryimage, // استخدم XFile بدلاً من File
  }) async {
    try {
      Get.dialog(
        Center(child: CircularProgressIndicator()),
        barrierDismissible: false,
      );

      var uri = Uri.parse("http://127.0.0.1:8000/api/updatecatgory/$id");
      var request = http.MultipartRequest('POST', uri);
      request.fields.addAll(fields);

      if (catgoryimage != null) {
        final bytes = await catgoryimage.readAsBytes();
        final multipartFile = http.MultipartFile.fromBytes(
          'categories_image',
          bytes,
          filename: catgoryimage.name,
        );
        request.files.add(multipartFile);
      }

      var response = await request.send();
      Get.back();

      if (response.statusCode == 200) {
        Get.defaultDialog(
          title: 'تم التعديل',
          middleText: 'تم تعديل القسم بنجاح ✅',
          backgroundColor: Colors.white,
          titleStyle:
              TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
          middleTextStyle: TextStyle(color: Colors.black),
        );
        return true;
      } else {
        Get.defaultDialog(
          title: 'فشل التعديل',
          middleText: 'حدث خطأ أثناء تعديل القسم ❌',
          backgroundColor: Colors.white,
          titleStyle: TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
          middleTextStyle: TextStyle(color: Colors.black),
        );
        return false;
      }
    } catch (e) {
      Get.back();
      Get.defaultDialog(
        title: 'خطأ',
        middleText: e.toString(),
        backgroundColor: Colors.white,
        titleStyle: TextStyle(color: Colors.red),
        middleTextStyle: TextStyle(color: Colors.black),
      );
      return false;
    }
  }
}

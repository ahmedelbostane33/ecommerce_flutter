import 'dart:convert';
import 'package:ecommercee/core/class/crud.dart';
import 'package:ecommercee/linkapi.dart';
import 'package:http/http.dart' as http;


class CategoryData {
  final Crud crud;
  CategoryData(this.crud);

  // Future<dynamic> adddCategoryWithImage({
  //   required Map<String, String> data,
  //   required XFile image,
  // }) async {
  //   var request = http.MultipartRequest('POST', Uri.parse(AppLink.adminAddCategory));

  //   // إضافة البيانات النصية بنفس أسماء الحقول في Laravel
  //   request.fields.addAll({
  //     'catgory_name': data['catgory_name']!,
  //     'catgory_name_ar': data['catgory_name_ar']!,
  //   });

  //   // رفع الصورة باسم الحقل الصحيح
  //   var bytes = await image.readAsBytes();
  //   request.files.add(
  //     http.MultipartFile.fromBytes(
  //       'catgory_image',
  //       bytes,
  //       filename: image.name,
  //       contentType: MediaType('image', 'jpeg'),
  //     ),
  //   );

  //   var streamedResponse = await request.send();
  //   var response = await http.Response.fromStream(streamedResponse);

  //   if (response.statusCode == 200 || response.statusCode == 201) {
  //     return jsonDecode(response.body);
  //   } else {
  //     throw Exception("فشل الإضافة: ${response.statusCode}\n${response.body}");
  //   }
  // }

  Future<dynamic> deleteCategory(String id, String imageName) async {
 final response = await crud.postData("${AppLink.adminDeleteCategory}/$id", {
      "id": id,
      "categories_image": imageName,
    });
    return response.fold((l) => l, (r) => r);
  }

 Future<dynamic> updateCategoryWithImage(String id, String name, String nameAr, String? imagePath) async {
  var request = http.MultipartRequest(
    'POST',
    Uri.parse("${AppLink.adminUpdateCategory}/$id"),
  );

  request.fields['categories_name'] = name;
  request.fields['categories_name_ar'] = nameAr;

  if (imagePath != null) {
    request.files.add(await http.MultipartFile.fromPath('categories_image', imagePath));
  }

  var streamedResponse = await request.send();
  var response = await http.Response.fromStream(streamedResponse);

  if (response.statusCode == 200 || response.statusCode == 201) {
    return jsonDecode(response.body);
  } else {
    throw Exception("فشل التحديث: ${response.statusCode}\n${response.body}");
  }
}





  Future<dynamic> getAllCategories() async {
    final response = await crud.postData(AppLink.adminAllCategory, {
    
    });
    return response.fold((l) => l, (r) => r);
  }
}

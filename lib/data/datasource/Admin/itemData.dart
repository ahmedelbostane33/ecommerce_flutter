import 'dart:convert';

import 'package:ecommercee/core/class/crud.dart';
import 'package:ecommercee/linkapi.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import 'package:image_picker/image_picker.dart';

class Itemdata {
  final Crud crud;
  Itemdata(this.crud);

 Future<dynamic> addItemWithImage({
  required Map<String, String> data,
  required XFile image,
}) async {
  var request =
      http.MultipartRequest('POST', Uri.parse(AppLink.adminAddItems));

  request.fields.addAll(data);

  var bytes = await image.readAsBytes();

  // استخراج الامتداد وتحديد الـ MIME type
  final extension = image.name.split('.').last.toLowerCase();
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

  request.files.add(
    http.MultipartFile.fromBytes(
      'items_image', // لازم يطابق اسم الفيلد في Laravel
      bytes,
      filename: image.name,
      contentType: MediaType.parse(mimeType),
    ),
  );

  var streamedResponse = await request.send();
  var response = await http.Response.fromStream(streamedResponse);

  print("Status Code: ${response.statusCode}");
  print("Response Body: ${response.body}");

  if (response.statusCode == 200 || response.statusCode == 201) {
    return json.decode(response.body);
  } else {
    throw Exception("فشل الإضافة: ${response.statusCode}\n${response.body}");
  }
}

  Future<dynamic> updateItem(Map<String, dynamic> data) async {
    final response = await crud.postData(AppLink.adminUpdateItems, data);
    return response.fold((l) => l, (r) => r);
  }

  Future<dynamic> deleteItem(String id, String imageName) async {
    final response = await crud.postData(AppLink.adminDeleteItems, {
      "id": id,
      "image": imageName,
    });
    return response.fold((l) => l, (r) => r);
  }

  viewItem() async {
    final response = await crud.postData(AppLink.adminAllItems, {});
    return response.fold((l) => l, (r) => r);
  }

  // Future<dynamic> getCountCart(String adminId, String itemId) async {
  //   final response = await crud.postData(AppLink.cartgetcountitems, {
  //     "admin_id": adminId,
  //     "id": itemId,
  //   });
  //   return response.fold((l) => l, (r) => r);
  // }
}

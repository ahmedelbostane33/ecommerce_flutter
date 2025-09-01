import 'dart:io';

import 'package:http/http.dart' as http;

Future<http.StreamedResponse> uploadItemWithImage({
  required String name,
  required String desc,
  required String price,
  required String count,
  required String catId,
  required File imageFile,
}) async {
  var uri = Uri.parse("http://127.0.0.1:8000/api/upload-item"); // عدل الرابط حسب مشروعك

  var request = http.MultipartRequest("POST", uri);

  request.fields['items_name'] = name;
  request.fields['items_desc'] = desc;
  request.fields['items_price'] = price;
  request.fields['items_count'] = count;
  request.fields['items_cat'] = catId;

  var imageStream = http.MultipartFile.fromBytes(
    'items_image',
    await imageFile.readAsBytes(),
    filename: imageFile.path.split("/").last,
  );

  request.files.add(imageStream);

  var response = await request.send();
  return response;
}

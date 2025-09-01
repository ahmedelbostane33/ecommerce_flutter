import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';

Future<void> uploadProduct({
  required String name,
  required String nameAr,
  required String desc,
  required String descAr,
  required String price,
  required String? discount,
  required String categoryId,
  required bool isActive,
  required XFile image,
}) async {
  var uri = Uri.parse("http://127.0.0.1:8000/api/items");

  var request = http.MultipartRequest('POST', uri)
    ..fields['items_name'] = name
    ..fields['items_name_ar'] = nameAr
    ..fields['items_desc'] = desc
    ..fields['items_desc_ar'] = descAr
    ..fields['items_price'] = price
    ..fields['items_cat'] = categoryId
    ..fields['items_discount'] = discount ?? "0"
    ..fields['items_active'] = isActive ? "1" : "0"
    ..files.add(await http.MultipartFile.fromPath(
      'items_image',
      image.path,
      // contentType: MediaType('image', 'jpeg',),
    ));

  var response = await request.send();

  if (response.statusCode == 201) {
    print("تم إضافة المنتج بنجاح");
  } else {
    print("فشل في إضافة المنتج: ${response.statusCode}");
  }
}

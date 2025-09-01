// import 'dart:typed_data';
// import 'package:http/http.dart' as http;
// import 'package:http_parser/http_parser.dart'; // ✅ مهم جدًا

// Future<void> uploadCategoryWeb(String name, String nameAr,String filename, Uint8List imageBytes ) async {
//   final uri = Uri.parse("http://127.0.0.1:8000/api/addcategory"); // ✅ تأكد الرابط صح

//   final request = http.MultipartRequest("POST", uri)
//     ..fields['categories_name'] = name
//     ..fields['categories_name_ar'] = nameAr // لو عايز تضيف عربي منفصل غير الاسم
//     ..files.add(
//       http.MultipartFile.fromBytes(
//         'categories_image',
//         imageBytes,
//         filename: filename,
//         contentType: MediaType('image', 'svg+xml'), // ✅ اضبط النوع حسب الامتداد
//       ),
//     );

//   final streamedResponse = await request.send();
//   final response = await http.Response.fromStream(streamedResponse);

//   if (response.statusCode == 200) {
// print("✅ تمت الإضافة بنجاح: ${response.body}");

//   } else {
//     print("❌ فشل في الإضافة: ${response.statusCode} | ${response.body}");
//   }
// }

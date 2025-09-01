import 'package:http/http.dart' as http;

Future<bool> checkInternet() async {
  try {
  final response = await http.get(Uri.parse("http://127.0.0.1:8000"));

    if (response.statusCode == 200) {
      // تحقق من صحة البيانات المسترجعة إذا لزم الأمر
      return true;
    } else {
      print("Request failed with status: ${response.statusCode}");
    }
  } catch (e) {
    print("Error occurred: $e");
  }
  
  return false;
}

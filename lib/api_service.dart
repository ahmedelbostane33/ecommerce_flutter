// lib/services/api_service.dart
import 'package:http/http.dart' as http;
import 'dart:convert';

class ApiService {
  ApiService(find);

  static Future<void> verifyCode(String email, String verifycode) async {
    // تأكد من استخدام العنوان الصحيح (إذا كنت تستخدم محاكي Android، استخدم 10.0.2.2)
    var url = Uri.parse('http://127.0.0.1:8000/api/verify-code');

    try {
      var response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'email': email,
          'verifycode': verifycode,
        }),
      );

      if (response.statusCode == 200) {
        var data = json.decode(response.body);
        print("نجاح: ${data['message']}");
      } else {
        print("خطأ: ${response.body}");
      }
    } catch (e) {
      print("حدث استثناء أثناء الاتصال: $e");
    }
  }
}

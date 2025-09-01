import 'dart:convert';
import 'package:dartz/dartz.dart';
import 'package:ecommercee/core/class/statusrequest.dart';
import 'package:ecommercee/core/functions/checkinternet.dart';
import 'package:http/http.dart' as http;

class Crud {
  Future<Either<StatusRequest, Map>> postData(String linkurl, Map data) async {
    try {
      // التحقق من الاتصال بالإنترنت
      if (!await checkInternet()) {
        return const Left(StatusRequest.offlinefailure);
      }

      // إرسال الطلب باستخدام HTTP POST
      var response = await http.post(
        Uri.parse(linkurl),
        body: jsonEncode(data),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      );

      print("🔄 حالة الطلب: ${response.statusCode}");

      if (response.statusCode == 200 || response.statusCode == 201) {
        Map<String, dynamic> responseBody = jsonDecode(response.body);
        print("✅ استجابة ناجحة: $responseBody");
        return Right(responseBody);
      } else {
        print("⚠️ فشل في الخادم: ${response.body}");
        print('⚠️ حالة الطلب: ${response.statusCode}');
        print('⚠️ رسالة الخطأ: ${response.reasonPhrase}');
        print('⚠️ معلومات الطلب: ${response.headers}');
        print('⚠️ محتوى الرد: ${response.body}');
        
        return const Left(StatusRequest.serverfailure);
      }
    } catch (e) {
      print("❌ خطأ أثناء إرسال الطلب: $e");
      return const Left(StatusRequest.error);
    }
  }

  static Future getData(String item) async {}
}

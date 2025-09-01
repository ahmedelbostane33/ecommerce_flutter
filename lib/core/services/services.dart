import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MyServices extends GetxService {
  late SharedPreferences sharedPreferences;

  Future<MyServices> init() async {
    try {
      sharedPreferences = await SharedPreferences.getInstance();
      Get.log("✅ تم تحميل SharedPreferences بنجاح");
      return this;
    } catch (e) {
      Get.log("❌ فشل تحميل SharedPreferences: $e");
      return this;
    }
  }
}

Future<void> initialServices() async {
  await Get.putAsync(() => MyServices().init());
}

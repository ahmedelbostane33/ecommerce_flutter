import 'package:ecommercee/core/class/statusrequest.dart';
import 'package:ecommercee/core/functions/handingdatacontroller.dart';
import 'package:ecommercee/data/datasource/dynamic.dart';
import 'package:get/get.dart';

class TestController extends GetxController {
  final TestData testData = TestData(Get.find());
  List data = [];
  late StatusRequest statusRequest;

  Future<void> getData() async {
    // تعيين حالة الطلب إلى "loading" وتحديث الواجهة
    statusRequest = StatusRequest.loading;
    update();

    try {
      var response = await testData.getData();
      print("=============== Controller Response: $response");

      // معالجة البيانات الواردة وتحديد حالة الطلب بناءً على النتيجة
      statusRequest = handlingData(response);

      if (statusRequest == StatusRequest.success) {
        // التأكد من احتواء الرد على المفتاح 'data'
        if (response.containsKey('data')) {
          data.addAll(response['data']);
        }
      }
    } catch (error) {
      // في حال حدوث أخطاء أثناء جلب البيانات
      statusRequest = StatusRequest.failure;
      print("Error in getData: $error");
    }
    // تحديث الواجهة بعد معالجة البيانات
    update();
  }

  @override
  void onInit() {
    super.onInit();
    getData();
  }
}

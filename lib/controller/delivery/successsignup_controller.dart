import 'package:ecommercee/core/constant/routes.dart';
import 'package:get/get.dart';

abstract class SuccessSignUpDelveryController extends GetxController {
  goToPageLogin();
}

class SuccessSignUpControllerImp extends SuccessSignUpDelveryController {
  @override
  goToPageLogin() {
    Get.offAllNamed(AppRoute.login);
  }
}
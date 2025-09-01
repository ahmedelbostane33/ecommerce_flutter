import 'package:ecommercee/controller/Orders/pending_controller.dart';
import 'package:ecommercee/controller/SettingsController.dart';
import 'package:ecommercee/controller/auth/admin/AdminAuth/AdminCrud/AdminSearch_controller.dart';
import 'package:ecommercee/controller/cart_controller.dart';
import 'package:ecommercee/controller/checkout_controller.dart';
import 'package:ecommercee/controller/home_controller.dart';
import 'package:ecommercee/controller/items_controller.dart';
import 'package:ecommercee/controller/myfavoritecontroller.dart';
import 'package:ecommercee/controller/notification_controller.dart';
import 'package:ecommercee/controller/productdetails_controller.dart';
import 'package:ecommercee/core/class/crud.dart';
import 'package:get/get.dart';

class InitialBindings extends Bindings {
  @override
  void dependencies() {
    // Core services
    Get.put(Crud()); // يعيش طول فترة التطبيق
 Get.put(AdminSearchController());
    // Controllers (lazy load)
    Get.lazyPut(() => HomeControllerImp());
    Get.lazyPut(() => ItemsControllerImp());
    Get.lazyPut(() => MyFavoriteController());
    Get.lazyPut(() => ProductDetailsControllerImp());
    Get.lazyPut(() => CheckoutController());
    Get.lazyPut(() => OrdersPendingController());
    Get.lazyPut(() => SettingsController());
    Get.lazyPut(() => CartController()); // Pass Crud instance
    Get.lazyPut(() => NotificationController());
    Get.lazyPut(() => AdminSearchController());
  }
}

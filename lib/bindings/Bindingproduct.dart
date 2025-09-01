import 'package:ecommercee/core/constant/routes.dart';
import 'package:ecommercee/view/screen/productdetails.dart';
import 'package:get/get.dart';
import '../../controller/productdetails_controller.dart';

class ProductDetailsBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(ProductDetailsControllerImp());
  
  }
}
// Define your routes in a list to be used in your GetMaterialApp or routing configuration.
final List<GetPage<dynamic>> productPages = [
  GetPage(
    name: AppRoute.productDetails,
    page: () => const ProductDetails(),
    binding: ProductDetailsBinding(),
  ),

];

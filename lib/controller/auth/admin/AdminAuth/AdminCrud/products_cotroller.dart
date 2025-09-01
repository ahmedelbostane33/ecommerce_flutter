
import 'package:ecommercee/data/datasource/Admin/catgoryData.dart';
import 'package:ecommercee/data/datasource/Admin/itemData.dart';
import 'package:ecommercee/model/cartmodel.dart';
import 'package:ecommercee/model/categoriesmodel.dart';
import 'package:ecommercee/model/order_model.dart';
import 'package:get/get.dart';

import 'package:image_picker/image_picker.dart';


class AdminProductController extends GetxController {
  Itemdata itemData = Itemdata(Get.find());
  CategoryData catgoryData = CategoryData(Get.find());

  List<ItemModel> products = [];
  List<OrderModel> orders = [];
  List<CategoriesModel> catgories = [];

  bool isLoading = true;
  @override
  void onInit() {
    getproduct();
    getcatgory ();
    super.onInit();
  }

  getproduct() async {
    try {
      isLoading = true;
      update();

      // ✅ أنشئ كائن من Itemdata
      Itemdata itemdata = Itemdata(Get.find()); // لو بتستخدم GetX
      // أو: Itemdata itemdata = Itemdata(Crud()); // لو مش مستخدم GetX

      // ✅ استدعاء الدالة من الكائن
      var response = await itemdata.viewItem();

      if (response['success'] == true && response['data'] != null) {
        products = List<ItemModel>.from(
          response['data'].map((e) => ItemModel.fromJson(e)),
        );
      } else {
        products.clear();
      }
    } catch (e) {
      products.clear();
      print("Error fetching products: $e");
    } finally {
      isLoading = false;
      update();
    }
  }



  Future<dynamic> addItemWithXFile({
    required Map<String, String> data,
    required XFile image,
  }) async {
    print("📦 البيانات المرسلة:");
    print(data);
    print("📸 الصورة المرسلة:${image.path}");
    return await itemData.addItemWithImage(data: data, image: image);
  }


  Future<void> fetchitems() async {
    isLoading = true;
    update();

    try {
      final response = await itemData.viewItem();

      if (response['success'] == true && response['data'] != null) {
        products = List<ItemModel>.from(
          response['data'].map((e) => ItemModel.fromJson(e)),
        );
      } else {
        products.clear();
      }
    } catch (e) {
      print("Error fetching categories: $e");
      products.clear();
    } finally {
      isLoading = false;
      update();
    }
  }





    Future<void> getcatgory() async {
    try {
      isLoading = true;
      update();

      var response = await catgoryData.getAllCategories();

      if (response['success'] == true && response['data'] != null) {
        catgories = List<CategoriesModel>.from(
          response['data'].map((e) => CategoriesModel.fromJson(e)),
        );
      } else {
        catgories.clear();
      }
    } catch (e) {
      print("Error fetching categories: $e");
      catgories.clear();
    } finally {
      isLoading = false;
      update();
    }
  }
}


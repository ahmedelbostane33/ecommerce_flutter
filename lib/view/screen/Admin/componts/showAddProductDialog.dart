import 'package:ecommercee/controller/auth/admin/AdminAuth/AdminCrud/products_cotroller.dart';
import 'package:ecommercee/model/categoriesmodel.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

void showAddItemDialog(
  BuildContext context,
  List<CategoriesModel> categories, {
  required VoidCallback onProductAdded,
}) {
  // Controllers
  final nameEnController = TextEditingController();
  final nameArController = TextEditingController();
  final descEnController = TextEditingController();
  final descArController = TextEditingController();
  final priceController = TextEditingController();
  final discountController = TextEditingController();

  bool isActive = true;
  String? selectedCategoryId;
  XFile? selectedImage;

  showDialog(
    context: context,
    builder: (context) {
      return StatefulBuilder(builder: (context, setState) {
        return AlertDialog(
          backgroundColor: Colors.grey[900],
          title: Text("إضافة منتج", style: TextStyle(color: Colors.white)),
          content: SingleChildScrollView(
            child: Column(
              children: [
                TextField(
                    controller: nameEnController,
                    decoration:
                        InputDecoration(labelText: "اسم المنتج بالإنجليزي")),
                TextField(
                    controller: nameArController,
                    decoration:
                        InputDecoration(labelText: "اسم المنتج بالعربي")),
                TextField(
                    controller: descEnController,
                    decoration: InputDecoration(labelText: "الوصف بالإنجليزي")),
                TextField(
                    controller: descArController,
                    decoration: InputDecoration(labelText: "الوصف بالعربي")),
                TextField(
                    controller: priceController,
                    decoration: InputDecoration(labelText: "السعر")),
                TextField(
                    controller: discountController,
                    decoration: InputDecoration(labelText: "الخصم")),
                DropdownButtonFormField(
                  value: selectedCategoryId,
                  items: categories.map((cat) {
                    print(categories.map((c) => c.categoriesName).toList());

                    print(categories.map((c) => c.categoriesName).toList());

                    return DropdownMenuItem(
                      value: cat.catid.toString(),
                      child: Text(cat.categoriesName ?? "غير معروف"),
                      
                      
                    );
                  }).toList(),
                  onChanged: (val) {
                    setState(() {
                      selectedCategoryId = val!;
                    });
                  },
                  decoration: InputDecoration(labelText: "اختر القسم"),
                ),
                ElevatedButton(
                  onPressed: () async {
                    final picked = await ImagePicker()
                        .pickImage(source: ImageSource.gallery);
                    if (picked != null) {
                      setState(() {
                        selectedImage = picked;
                      });
                    }
                  },
                  child: Text("اختر صورة"),
                ),
                if (selectedImage != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: Text(
                      "تم اختيار صورة: ${selectedImage!.name}",
                      style: TextStyle(color: Colors.white70, fontSize: 12),
                    ),
                  ),
              ],
            ),
          ),
          actions: [
            ElevatedButton(
              onPressed: () async {
                if (selectedImage == null || selectedCategoryId == null) {
                  Get.snackbar("خطأ", "يجب اختيار صورة وقسم");
                  return;
                }

                try {
                  final controller = Get.find<AdminProductController>();

                  await controller.addItemWithXFile(
                    data: {
                      "items_name": nameEnController.text,
                      "items_name_ar": nameArController.text,
                      "items_desc": descEnController.text,
                      "items_desc_ar": descArController.text,
                      "items_price": priceController.text,
                      "items_discount": discountController.text,
                      "items_cat": selectedCategoryId!,
                      "items_active": isActive ? "1" : "0",
                    },
                    image: selectedImage!,
                  );

                  onProductAdded(); // callback لتحديث المنتجات بعد الإضافة
                  Get.back(); // غلق الـ Dialog
                  Get.snackbar("نجاح", "تمت إضافة المنتج بنجاح");
                } catch (e) {
                  Get.snackbar("خطأ", "حدث خطأ أثناء الإضافة: $e");
                }
              },
              child: Text("إضافة المنتج"),
            )
          ],
        );
      });
    },
  );
}


import 'package:ecommercee/controller/auth/admin/AdminAuth/AdminCrud/CatgoryAdmin_controller.dart';
import 'package:ecommercee/model/categoriesmodel.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

Future<void> updateCatgoryDialog(
  BuildContext context,
  CategoriesModel cat, {
  required VoidCallback onCatgoryUpdated,
}) async {
  final nameEnController =
      TextEditingController(text: cat.categoriesName ?? "");
  final nameArController =
      TextEditingController(text: cat.categoriesNameAr ?? "");
  XFile? selectedImage;

  

  final updateController = Get.put(CategoryAdminController());

  showDialog(
    context: context,
    builder: (context) {
      return StatefulBuilder(
        builder: (context, setState) {
          return AlertDialog(
            backgroundColor: Colors.grey[900],
            contentPadding: const EdgeInsets.all(16.0),
            actionsPadding: const EdgeInsets.all(16.0),
            title: const Text(
              "تعديل قسم",
              style: TextStyle(color: Colors.white),
            ),
            content: SingleChildScrollView(
              child: Column(
                children: [
                  TextField(
                    controller: nameEnController,
                    decoration: const InputDecoration(
                      labelText: "اسم القسم بالإنجليزي",
                    ),
                  ),
                  TextField(
                    controller: nameArController,
                    decoration: const InputDecoration(
                      labelText: "اسم القسم بالعربي",
                    ),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () async {
                      final picked = await ImagePicker()
                          .pickImage(source: ImageSource.gallery);
                      if (picked != null) {
                        setState(() => selectedImage = picked);
                      }
                    },
                    child: const Text("اختر صورة"),
                  ),
                  if (selectedImage != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: Text(
                        "تم اختيار صورة: ${selectedImage!.name}",
                        style: const TextStyle(
                            color: Colors.white70, fontSize: 12),
                      ),
                    ),
                ],
              ),
            ),
            actions: [
              ElevatedButton(
                onPressed: () async {
                  final imageFile =
                      selectedImage != null ? XFile(selectedImage!.path) : null;

                  final success = await updateController.updateCatgory(
                    id: int.parse(cat.catid.toString()),
                    fields: {
                      "categories_name": nameEnController.text,
                      "categories_name_ar": nameArController.text,
                    },
                    catgoryimage: imageFile,
                  );

                  if (success) {
                    onCatgoryUpdated(); // callback لتحديث القائمة بالخلفية
                    updateController
                        .fetchCategories(); // إعادة تحميل الأقسام لو عندك
                    Get.back(); // إغلاق الديالوج
                  }
                },
                child: const Text("تحديث القسم"),
              ),
            ],
          );
        },
      );
    },
  );
}

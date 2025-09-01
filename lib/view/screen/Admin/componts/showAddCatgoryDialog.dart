import 'package:ecommercee/controller/auth/admin/AdminAuth/AdminCrud/CatgoryAdmin_controller.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:typed_data'; // عشان نتعامل مع bytes
import 'package:flutter/material.dart';

void showAddcategory(
  BuildContext context,
  List<dynamic> currentCategories, {
  required Function oncategoryAdded,
}) {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController nameControllerAr = TextEditingController();
  XFile? selectedImage;
  Uint8List? imageBytes;
  final CategoryAdminController categoryController =
      Get.put(CategoryAdminController());

  final ImagePicker picker = ImagePicker();

  showDialog(
    context: context,
    builder: (_) {
      return StatefulBuilder(
        builder: (context, setState) {
          return AlertDialog(
            backgroundColor: Colors.grey[900],
            title: const Text(
              "إضافة قسم جديد",
              style: TextStyle(color: Colors.white),
            ),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: nameController,
                    style: const TextStyle(color: Colors.white),
                    decoration: const InputDecoration(
                      labelText: "اسم القسم",
                      labelStyle: TextStyle(color: Colors.white70),
                      border: OutlineInputBorder(),
                    ),
                  ),
                  TextField(
                    controller: nameControllerAr,
                    style: const TextStyle(color: Colors.white),
                    decoration: const InputDecoration(
                      labelText: "اسم القسم بالعربي",
                      labelStyle: TextStyle(color: Colors.white70),
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: () async {
                      final picked =
                          await picker.pickImage(source: ImageSource.gallery);
                      if (picked != null) {
                        final bytes = await picked.readAsBytes();
                        setState(() {
                          selectedImage = picked;
                          imageBytes = bytes;
                        });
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
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text("إلغاء", style: TextStyle(color: Colors.red)),
              ),
              ElevatedButton(
                onPressed: () async {
                  final name = nameController.text.trim();
                  final nameAr = nameControllerAr.text.trim();

                  if (name.isNotEmpty &&
                      selectedImage != null &&
                      imageBytes != null) {
                    await categoryController.uploadCategoryWeb(
                      name,
                      nameAr,
                      selectedImage!.name,
                      imageBytes!,
                    );

                    categoryController.fetchCategories();

                    // ✅ فحص قبل الإغلاق لتجنب Unexpected null value
                    if (context.mounted) {
                      Navigator.of(context).pop();
                    }
                  }
                },
                child: const Text("إضافة"),
              ),
            ],
          );
        },
      );
    },
  );
}

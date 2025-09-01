
import 'package:ecommercee/controller/auth/admin/AdminAuth/AdminCrud/CatgoryAdmin_controller.dart';
import 'package:ecommercee/controller/auth/admin/AdminAuth/AdminCrud/products_cotroller.dart';
import 'package:ecommercee/view/screen/Admin/componts/CardCatgory.dart';
import 'package:ecommercee/view/screen/Admin/componts/header.dart';
import 'package:ecommercee/view/screen/Admin/componts/showAddCatgoryDialog.dart';
import 'package:ecommercee/view/screen/Admin/componts/sidebar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class CategoriesPage extends StatelessWidget {
  const CategoriesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(CategoryAdminController());
    Get.put(AdminProductController());

    return Scaffold(
      backgroundColor: const Color(0xFF1E1E2C),
      body: GetBuilder<CategoryAdminController>(
        builder: (controller) {
          if (controller.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Sidebar
              Container(
                width: 200,
                color: Colors.grey[900],
                child: const SideBar(),
              ),

              // Main Content
              Expanded(
                flex: 5,
                child: Container(
                  padding: const EdgeInsets.all(16),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Header(),
                        const SizedBox(height: 20),
                        Text(
                          "جميع الأقسام",
                          style: Theme.of(context)
                              .textTheme
                              .titleLarge
                              ?.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                        const SizedBox(height: 20),

                        // عرض الأقسام
                        CardCategory(catgory: controller.categories),

                        const SizedBox(height: 20),

                        // زر الإضافة
                        ElevatedButton.icon(
                          onPressed: () {
                            showAddcategory(
                              context,
                              controller.categories,
                              oncategoryAdded: (String name,nameAr , XFile image) async {
                                final bytes = await image.readAsBytes();

                                final result = await controller.addCategoryWithImageWeb(
                                  data: {
                                    'categories_name': name,
                                    'categories_name_ar': nameAr, // عدّل حسب الحاجة
                                  },
                                  filename: image.name,
                                  imageBytes: bytes,
                                );

                                if (result['success']) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(content: Text("تمت إضافة القسم بنجاح")),
                                  );
                                } else {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text("فشل في الإضافة: ${result['error'] ?? ''}")),
                                  );
                                }
                              },
                            );
                          },
                          icon: const Icon(Icons.add),
                          label: const Text("إضافة قسم"),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green,
                            foregroundColor: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

import 'package:ecommercee/controller/auth/admin/AdminAuth/AdminCrud/products_cotroller.dart';
import 'package:ecommercee/model/categoriesmodel.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

void showAddProductDialog(AdminProductController controller,
    BuildContext context, List<CategoriesModel> categories) {
  final nameController = TextEditingController();
  final nameArController = TextEditingController();
  final descController = TextEditingController();
  final descArController = TextEditingController();
  final priceController = TextEditingController();
  final discountController = TextEditingController();

  String? selectedCategory;
  bool isActive = true;
  XFile? selectedImage;

  showDialog(
    context: context,
    builder: (context) {
      return StatefulBuilder(
        builder: (BuildContext context, setState) {
          return AlertDialog(
            title: Text("إضافة منتج"),
            content: SingleChildScrollView(
              child: Column(
                children: [
                  TextField(
                    controller: nameController,
                    decoration: InputDecoration(labelText: "اسم المنتج"),
                  ),
                  TextField(
                    controller: nameArController,
                    decoration: InputDecoration(labelText: "اسم المنتج (عربي)"),
                  ),
                  TextField(
                    controller: descController,
                    decoration: InputDecoration(labelText: "الوصف"),
                  ),
                  TextField(
                    controller: descArController,
                    decoration: InputDecoration(labelText: "الوصف (عربي)"),
                  ),
                  TextField(
                    controller: priceController,
                    decoration: InputDecoration(labelText: "السعر"),
                    keyboardType: TextInputType.number,
                  ),
                  TextField(
                    controller: discountController,
                    decoration: InputDecoration(labelText: "الخصم (%)"),
                    keyboardType: TextInputType.number,
                  ),
                  DropdownButton<String>(
                    isExpanded: true,
                    value: selectedCategory,
                    hint: Text("اختر القسم"),
                    items: categories.map((cat) {
                      return DropdownMenuItem<String>(
                        value: cat.catid.toString(),
                        child: Text(cat.categoriesName ?? "غير معروف"),
                      );
                    }).toList(),
                    onChanged: (val) {
                      setState(() {
                        // ✅ لازم عشان يعيد بناء الـ Widget
                        selectedCategory = val;
                      });
                    },
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      const Text("الحالة: "),
                      Switch(
                        value: isActive,
                        onChanged: (val) {
                          isActive = val;
                        },
                      ),
                      Text(isActive ? "نشط" : "غير نشط"),
                    ],
                  ),
                  ElevatedButton.icon(
                    icon: Icon(Icons.image),
                    label: Text("اختيار صورة"),
                    onPressed: () async {
                      final picked = await ImagePicker()
                          .pickImage(source: ImageSource.gallery);
                      if (picked != null) {
                        selectedImage = picked;
                      }
                    },
                  ),
                ],
              ),
            ),
            actions: [
              ElevatedButton(
                onPressed: () {
                  // هنا تقدر تبعت البيانات لـ API
                  print("اسم المنتج: ${nameController.text}");
                  print("القسم: $selectedCategory");
                  print("الصورة: ${selectedImage?.path}");
                  Navigator.of(context).pop();
                },
                child: Text("إضافة"),
              ),
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text("إلغاء"),
              ),
            ],
          );
        },
      );
    },
  );
}

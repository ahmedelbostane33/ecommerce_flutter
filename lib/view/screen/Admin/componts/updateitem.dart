
import 'package:ecommercee/controller/auth/admin/AdminAuth/AdminCrud/AdminUpadateItem_contoller.dart';
import 'package:ecommercee/model/cartmodel.dart';
import 'package:ecommercee/model/categoriesmodel.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

Future<void> showAddOrEditItemDialog(
    BuildContext context,
    ItemModel? item, // لو تعديل هيجي هنا، لو إضافة يبقى null
    List<CategoriesModel> categories, dynamic find, // الأقسام
    {required VoidCallback onProductUpdated}) async {
  final nameEnController = TextEditingController(text: item?.itemsName ?? "");
  final nameArController = TextEditingController(text: item?.itemsNameAr ?? "");
  final descEnController = TextEditingController(text: item?.itemsDesc ?? "");
  final descArController = TextEditingController(text: item?.itemsDescAr ?? "");
  final priceController =
      TextEditingController(text: item?.itemsPrice.toString() ?? "");
  final discountController =
      TextEditingController(text: item?.itemsDiscount.toString() ?? "");
  final countController =
      TextEditingController(text: item?.itemsCount.toString() ?? "");

  bool isActive = item?.itemsActive ?? true;
  String? selectedCategoryId = item?.itemsCat.toString();
  XFile? selectedImage;

  final updateController = AdminUpdateItemController(find);

  showDialog(
    context: context,
    builder: (context) {
      return StatefulBuilder(
        builder: (context, setState) {
          return AlertDialog(
            backgroundColor: Colors.grey[900],
            contentPadding: EdgeInsets.all(16.0),
            actionsPadding: EdgeInsets.all(16.0),
            title: Text(
              item != null ? "تعديل منتج" : "إضافة منتج",
              style: TextStyle(color: Colors.white),
            ),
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
                      decoration:
                          InputDecoration(labelText: "الوصف بالإنجليزي")),
                  TextField(
                      controller: descArController,
                      decoration: InputDecoration(labelText: "الوصف بالعربي")),
                  TextField(
                      controller: priceController,
                      decoration: InputDecoration(labelText: "السعر")),
                  TextField(
                      controller: discountController,
                      decoration: InputDecoration(labelText: "الخصم")),
                  TextField(
                      controller: countController,
                      decoration: InputDecoration(labelText: "العدد")),
                  SwitchListTile(
                    value: isActive,
                    onChanged: (value) {
                      setState(() => isActive = value);
                    },
                    title: Text("فعال"),
                  ),
                  DropdownButtonFormField(
                    value: selectedCategoryId,
                    items: categories.map((cat) {
                      return DropdownMenuItem(
                        value: cat.catid.toString(),
                        child: Text(cat.categoriesName ?? "غير معروف",
                            style: TextStyle(color: Colors.black)),
                      );
                    }).toList(),
                    onChanged: (val) {
                      setState(() => selectedCategoryId = val as String);
                    },
                    decoration: InputDecoration(labelText: "اختر القسم"),
                  ),
                  ElevatedButton(
                    onPressed: () async {
                      final picked = await ImagePicker()
                          .pickImage(source: ImageSource.gallery);
                      if (picked != null) {
                        setState(() => selectedImage = picked);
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
                  if (selectedCategoryId == null) {
                    Get.snackbar("خطأ", "يجب اختيار قسم");
                    return;
                  }

                  final fields = {
                    "items_name": nameEnController.text,
                    "items_name_ar": nameArController.text,
                    "items_desc": descEnController.text,
                    "items_desc_ar": descArController.text,
                    "items_price": priceController.text,
                    "items_cat": selectedCategoryId.toString(),
                    "items_active": isActive ? "1" : "0",
                    "items_discount": discountController.text,
                    "items_count": countController.text,
                    "items_date": DateTime.now()
                        .toString()
                        .substring(0, 10), // 2025-08-04
                  };

                  if (item != null) {
                    // تعديل منتج
                    final imageFile = selectedImage != null
                        ? XFile(selectedImage!.path)
                        : null;
                    final success = await updateController.updateItem(
                      id: int.parse(item.itemsId.toString()),
                      fields: fields,
                      itemImage: imageFile,
                    );
                    if (success) {
                      onProductUpdated(); // ← استدعاء الكولباك
               
                      Get.snackbar("نجاح", "تم تحديث المنتج بنجاح");
                      Get.back(); // إغلاق الديالوج
                    }
                  } else {
                    // إضافة منتج جديد
                    Get.snackbar("تنبيه", "وظيفة الإضافة مش مربوطة هنا لسه");
                  }
                },
                child: Text(item != null ? "تعديل المنتج" : "إضافة المنتج"),
              )
            ],
          );
        },
      );
    },
  );
}

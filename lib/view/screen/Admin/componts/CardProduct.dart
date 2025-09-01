import 'package:ecommercee/constants.dart';
import 'package:ecommercee/controller/auth/admin/AdminAuth/AdminCrud/AdminUpadateItem_contoller.dart';
import 'package:ecommercee/controller/auth/admin/AdminAuth/AdminCrud/deletitem_controller.dart';
import 'package:ecommercee/model/cartmodel.dart';
import 'package:ecommercee/model/categoriesmodel.dart';
import 'package:ecommercee/view/screen/Admin/componts/updateitem.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CardProduct extends StatelessWidget {
  final List<ItemModel> products;
  final List<CategoriesModel> categories;
  @override
  const CardProduct({
    super.key,
    required this.products,
    required this.categories,
  });

  @override
  Widget build(BuildContext context) {
    final updateController = AdminUpdateItemController(Get.find);
    return Container(
      padding: EdgeInsets.all(defaultPadding),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 127, 127, 136),
        borderRadius: const BorderRadius.all(Radius.circular(10)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "المنتاجات",
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: const Color.fromARGB(255, 52, 51, 51),
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: DataTable(
              columnSpacing: defaultPadding,
              headingRowColor: WidgetStateColor.resolveWith(
                (states) => Colors.grey.shade700,
              ),
              columns: const [
                DataColumn(label: Text("ID")),
                DataColumn(label: Text("اسم المنتج")),
                DataColumn(label: Text("الصورة")),
                DataColumn(label: Text("السعر")),
                DataColumn(label: Text("الكمية")),
                DataColumn(label: Text("تاريخ الإضافة")),
                DataColumn(label: Text("الحالة")),
                DataColumn(label: Text("العمليات")),
                DataColumn(label: Text("الحذف")),
              ],
              rows:
                  products.map((products) => ProductDataRow(products)).toList(),
            ),
          ),
        ],
      ),
    );
  }

  DataRow ProductDataRow(ItemModel prodcts) {
    return DataRow(
      cells: [
        DataCell(Text(
          prodcts.itemsId.toString(),
          style: TextStyle(
              fontWeight: FontWeight.bold, fontSize: 14, color: Colors.black),
        )),
        DataCell(Text(prodcts.itemsName.toString(),
            style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
                color: Colors.black))),
        DataCell(
          Image.network(
        "http://127.0.0.1:8000/${prodcts.itemsImage}",

            width: 50,
            height: 50,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) =>
                Icon(Icons.broken_image),
          ),
        ),
        DataCell(Text(
          prodcts.itemsPrice.toString(),
          style: TextStyle(
              fontWeight: FontWeight.bold, fontSize: 14, color: Colors.black),
        )),
        DataCell(Text(prodcts.itemsCount.toString(),
            style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
                color: Colors.black))),
        DataCell(Text(
          prodcts.itemsDate.toString(),
          style: TextStyle(
              fontWeight: FontWeight.bold, fontSize: 14, color: Colors.black),
        )),
        DataCell(Text(prodcts.itemsActive ? "نشط" : "غير نشط",
            style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
                color: prodcts.itemsActive ? Colors.green : Colors.red))),
        DataCell(
          ElevatedButton.icon(
            icon: Icon(Icons.edit),
            label: Text("تعديل"),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
            onPressed: () {
              showAddOrEditItemDialog(
                Get.context!,
                prodcts,
                categories,
                true,
                onProductUpdated: () {},
              );
            },
          ),
        ),
        DataCell(
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              _confirmDelete(Get.context!, prodcts.itemsId);
            },
            child: Text("حذف"),
          ),
        ),
      ],
    );
  }

  void _confirmDelete(BuildContext context, int itemId) {
    Get.defaultDialog(
      title: "تأكيد الحذف",
      middleText: "هل أنت متأكد أنك تريد حذف هذا المنتج؟",
      textConfirm: "نعم",
      textCancel: "إلغاء",
      confirmTextColor: Colors.white,
      onConfirm: () async {
        Navigator.of(context).pop(); // اقفل الـ Dialog
        await deleteItem(itemId, 0); // نفذ الحذف
        Get.back(); // ارجاع المستخدم للخلف
      },
    );
  }
}

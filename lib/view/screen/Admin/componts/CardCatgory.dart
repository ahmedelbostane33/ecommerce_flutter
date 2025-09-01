import 'package:ecommercee/constants.dart';
import 'package:ecommercee/controller/auth/admin/AdminAuth/AdminCrud/CatgoryAdmin_controller.dart';
import 'package:ecommercee/model/categoriesmodel.dart';
import 'package:ecommercee/view/screen/Admin/componts/updatCatgory.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

class CardCategory extends StatelessWidget {
  final List<CategoriesModel> catgory;

  const CardCategory({
    super.key,
    required this.catgory,
  });

  final String linkImageRoot =
      "http://127.0.0.1:8000/storage/uploads/images/categories/";

  @override
  Widget build(BuildContext context) {
    print("عدد الأقسام المحملة: ${catgory.length}");
    CategoryAdminController updateController = CategoryAdminController();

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
            "الأقسام",
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: DataTable(
              columnSpacing: defaultPadding,
              headingRowColor: WidgetStateColor.resolveWith(
                (states) => Colors.grey.shade800,
              ),
              dataRowColor: WidgetStateColor.resolveWith(
                (states) => Colors.grey.shade300,
              ),
              columns: const [
                DataColumn(
                    label: Text("ID",
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold))),
                DataColumn(
                    label: Text("اسم القسم",
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold))),
                DataColumn(
                    label: Text("الصورة",
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold))),
                DataColumn(
                    label: Text("تاريخ الإضافة",
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold))),
                // لو عايز تضيف زر حذف/تعديل
                DataColumn(
                    label: Text("العمليات",
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold))),
              ],
              rows: catgory.map((catgory) => catgoryDataRow(catgory)).toList(),
            ),
          ),
        ],
      ),
    );
  }

  DataRow catgoryDataRow(CategoriesModel catgory) {
    return DataRow(
      cells: [
        DataCell(Text(
          catgory.catid.toString(),
          style: TextStyle(
              fontWeight: FontWeight.bold, fontSize: 14, color: Colors.black),
        )),
        DataCell(Text(
          catgory.categoriesName.toString(),
          style: TextStyle(
              fontWeight: FontWeight.bold, fontSize: 14, color: Colors.black),
        )),
        DataCell(
          SvgPicture.network(
        "http://127.0.0.1:8000/${catgory.categoriesImage}",
            width: 50,
            height: 50,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) =>
                Icon(Icons.broken_image, color: Colors.red),
          ),
        ),
        DataCell(Text(
          catgory.categoriesDatetime.toString(),
          style: TextStyle(
              fontWeight: FontWeight.bold, fontSize: 14, color: Colors.black),
        )),
        DataCell(
          Row(
            children: [
              ElevatedButton.icon(
                icon: Icon(Icons.edit),
                label: Text("تعديل"),
                 style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blueAccent,
          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
                onPressed: () {
                  updateCatgoryDialog(
                    Get.context!,
                    catgory,
                    onCatgoryUpdated: () {
                      // اعمل التحديث بعد الحفظ
                    },
                  );
                },
              ),
              const SizedBox(width: 8),
              ElevatedButton.icon(
                icon: Icon(Icons.delete),
                label: Text("حذف"),
                 style: ElevatedButton.styleFrom(
          backgroundColor: Colors.redAccent,
          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
                onPressed: () {
                  _confirmDelete(Get.context!,int.parse(catgory.catid!) );
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}
void _confirmDelete(BuildContext context, int catId) {
  Get.defaultDialog(
    title: "تأكيد الحذف",
    middleText: "هل أنت متأكد أنك تريد حذف هذا القسم؟",
    textConfirm: "نعم",
    textCancel: "إلغاء",
    confirmTextColor: Colors.white,
    onConfirm: () async {
      Navigator.of(context).pop(); // اغلق الحوار
   await Get.find<CategoryAdminController>().deleteCategory(catId.toString(), "");
 // نفذ عملية الحذف
      Get.back(); // ارجع خطوة للخلف بعد التنفيذ
    },
  );
}
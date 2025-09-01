import 'package:ecommercee/constants.dart' as AppColor;
import 'package:ecommercee/controller/auth/admin/AdminAuth/AdminCrud/Adminusers_controller.dart';
import 'package:ecommercee/core/class/statusrequest.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomersPage extends StatelessWidget {
  const CustomersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.bgColor, // خلفية الصفحة كلها
      appBar: AppBar(
        title: const Text('العملاء'),
        backgroundColor: AppColor.bgColor,
        centerTitle: true,
      ),
      body: GetBuilder<AdminUsersController>(
        init: AdminUsersController(),
        builder: (controller) {
          if (controller.statusRequest == StatusRequest.loading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (controller.statusRequest == StatusRequest.failure ||
              controller.statusRequest == StatusRequest.error) {
            return const Center(child: Text('فشل في تحميل البيانات',
                style: TextStyle(color: Colors.white)));
          }
          if (controller.customers.isEmpty) {
            return const Center(
                child: Text('لا يوجد عملاء',
                    style: TextStyle(color: Colors.white)));
          }

          return SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: DataTable(
              headingRowColor: WidgetStateProperty.all(AppColor.secondaryColor),
              dataRowColor:
                  WidgetStateProperty.all(AppColor.bgColor.withOpacity(0.9)),
              border: TableBorder.all(color: Colors.grey.shade700, width: 0.5),
              columns: const [
                DataColumn(
                    label: Text('الاسم',
                        style: TextStyle(
                            color: Colors.white, fontWeight: FontWeight.bold))),
                DataColumn(
                    label: Text('البريد الإلكتروني',
                        style: TextStyle(
                            color: Colors.white, fontWeight: FontWeight.bold))),
                DataColumn(
                    label: Text('رقم الهاتف',
                        style: TextStyle(
                            color: Colors.white, fontWeight: FontWeight.bold))),
                DataColumn(
                    label: Text('المدينة',
                        style: TextStyle(
                            color: Colors.white, fontWeight: FontWeight.bold))),
                DataColumn(
                    label: Text('الشارع',
                        style: TextStyle(
                            color: Colors.white, fontWeight: FontWeight.bold))),
              ],
              rows: controller.customers.asMap().entries.map(
                (entry) {
                  final index = entry.key;
                  final c = entry.value;

                  // صف بلون فاتح وصف بلون غامق
                  final rowColor = index.isEven
                      ? AppColor.bgColor.withOpacity(0.8)
                      : AppColor.secondaryColor.withOpacity(0.8);

                  final textColor =
                      index.isEven ? Colors.white : Colors.white;

                  return DataRow(
                    color: WidgetStateProperty.all(rowColor),
                    cells: [
                      DataCell(Text(c.name,
                          style: TextStyle(color: textColor))),
                      DataCell(Text(c.email,
                          style: TextStyle(color: textColor))),
                      DataCell(Text(c.phone,
                          style: TextStyle(color: textColor))),
                      DataCell(Text(c.address?.city ?? '---',
                          style: TextStyle(color: textColor))),
                      DataCell(Text(c.address?.street ?? '---',
                          style: TextStyle(color: textColor))),
                    ],
                  );
                },
              ).toList(),
            ),
          );
        },
      ),
    );
  }
}

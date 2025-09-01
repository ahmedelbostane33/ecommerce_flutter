import 'package:ecommercee/constants.dart';
import 'package:ecommercee/controller/auth/admin/AdminAuth/AdminCrud/AdminOrders_controller.dart';
import 'package:ecommercee/model/order_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CardOrder extends StatelessWidget {
  final List<OrderModel> order;

  const CardOrder({
    super.key,
    required this.order,
  });

  @override
  Widget build(BuildContext context) {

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
            "الطلبات",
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
                DataColumn(
                    label: Text("رقم الطلب",
                        style:
                            TextStyle(color: Color.fromARGB(255, 20, 20, 20)))),
                DataColumn(
                    label: Text("المستخدم",
                        style: TextStyle(color: Colors.white))),
                DataColumn(
                    label: Text("أول منتج",
                        style: TextStyle(color: Colors.white))),
                DataColumn(
                    label: Text("السعر الإجمالي",
                        style: TextStyle(color: Colors.white))),
                DataColumn(
                    label:
                        Text("التاريخ", style: TextStyle(color: Colors.white))),
                DataColumn(
                    label:
                        Text("الحالة", style: TextStyle(color: Colors.white))),
                DataColumn(
                    label: Text("تفاصيل",
                        style: TextStyle(color: Colors.white))),
                DataColumn(
                    label: Text("حذف",
                        style: TextStyle(color: Colors.white))),
                DataColumn(
                    label: Text("الموافقة",
                        style: TextStyle(color: Colors.white))),  
              ],
              rows: order.map((order) => orderDataRow(order)).toList(),
            ),
          ),
        ],
      ),
    );
  }

  DataRow orderDataRow(OrderModel order) {
    AdminOrdersController controller = Get.find<AdminOrdersController>();
    return DataRow(
      cells: [
        DataCell(Text(
          order.ordersId.toString(),
          style: TextStyle(
              fontWeight: FontWeight.bold, fontSize: 14, color: Colors.black),
        )),
        DataCell(
          Text(order.userName,
              style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                  color: Colors.black)),
        ),
        DataCell(Text(
          order.firstItemName,
          style: TextStyle(
              fontWeight: FontWeight.bold, fontSize: 14, color: Colors.black),
        )),
        DataCell(Text(
          "${order.ordersTotalprice} ج.م",
          style: TextStyle(
              fontWeight: FontWeight.bold, fontSize: 14, color: Colors.black),
        )),
        DataCell(Text(
          order.ordersDate,
          style: TextStyle(
              fontWeight: FontWeight.bold, fontSize: 14, color: Colors.black),
        )),
        DataCell(
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: getStatusColor(order.ordersStatus),
              borderRadius: BorderRadius.circular(5),
            ),
            child: Text(
              getStatusText(order.ordersStatus),
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ),
        DataCell(
          ElevatedButton(
            onPressed: () {
              // Handle the button press
            },
            child: const Text("تفاصيل"),
          ),
        ),
        DataCell(
          ElevatedButton(
            onPressed: () {
              // controller.deletOrder(order.ordersId.toString());
            },
            child: const Text("حذف"),
          ),
        ),
        DataCell(
          ElevatedButton(
            onPressed: () {
          controller.acceptOrders( order.ordersId.toString());
            },
            child: const Text("الموافقة"),
          ),
        ),
      ],
    );
  }

  String getStatusText(int status) {
    switch (status) {
      case 0:
        return "قيد المراجعة";
      case 1:
        return "قيد التنفيذ";
      case 2:
        return "تم التسليم";
      case 3:
        return "ملغي";
      default:
        return "غير معروف";
    }
  }

  Color getStatusColor(int status) {
    switch (status) {
      case 0:
        return Colors.orange;
      case 1:
        return Colors.blue;
      case 2:
        return Colors.green;
      case 3:
        return Colors.red;
      default:
        return Colors.grey;
    }
  }
}

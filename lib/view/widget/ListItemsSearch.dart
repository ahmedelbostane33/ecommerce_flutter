import 'package:ecommercee/model/itemsmodel.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ListItemsSearch extends StatelessWidget {
  final List<ItemsModel> listdatamodel;


  const ListItemsSearch({super.key, required this.listdatamodel});

  @override
  Widget build(BuildContext context) {
    if (listdatamodel.isEmpty) {
      return const Center(
        child: Text(
          "لا توجد نتائج مطابقة 🔍",
          style: TextStyle(fontSize: 16, color: Colors.grey),
        ),
      );
    }

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: listdatamodel.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.7,
      ),
      itemBuilder: (context, index) {
   return Card(
  child: Column(
    children: [
      Image.network(
      listdatamodel[index].imageUrl,
        height: 120,
        width: double.infinity,
        fit: BoxFit.cover,
      ),
      const SizedBox(height: 8),
      Text(
        listdatamodel[index].itemsName ?? "اسم غير متوفر",
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      Text('${listdatamodel[index].itemsPrice ?? "?"} \$'),
      const SizedBox(height: 8),
      ElevatedButton(
  onPressed: () {
  Get.toNamed(
    '/productdetails',
    arguments: {"item": listdatamodel[index].toJson()}, // map
  );
},
        child: const Text("عرض المنتج"),
      ),
    ],
  ),
);

      },
    );
  }
}

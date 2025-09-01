import 'package:ecommercee/controller/myfavoritecontroller.dart';
import 'package:ecommercee/core/constant/color.dart';
import 'package:ecommercee/core/functions/translatefatabase.dart';
import 'package:ecommercee/model/myfavorite.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomListFavoriteItems extends GetView<MyFavoriteController> {
  final MyFavoriteModel myFavoriteModel;

  const CustomListFavoriteItems({
    super.key,
    required this.myFavoriteModel,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        controller.goToPageProductDetails(myFavoriteModel);
      },
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 4,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            mainAxisSize: MainAxisSize.min, // 👈 مهم يمنع الـ Overflow
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Hero(
                tag: "${myFavoriteModel.itemsId}",
                child: (myFavoriteModel.itemsImage != null &&
                        myFavoriteModel.itemsImage!.isNotEmpty)
                    ? Image.network(
                        "http://127.0.0.1:8000/uploads/items/${myFavoriteModel.itemsImage!.split('/').last}",
                        height: 100,
                        width: double.infinity, // 👈 عشان يوسع جوه الكارت
                        fit: BoxFit.cover,
                      )
                    : const SizedBox(height: 100),
              ),
              const SizedBox(height: 10),
              Text(
                translateDatabase(
                    myFavoriteModel.itemsNameAr, myFavoriteModel.itemsName),
                textAlign: TextAlign.center,
                maxLines: 1, // 👈 يمنع النص يخرج برا
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: AppColor.black,
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Rating: 3.5"),
                  Row(
                    children: List.generate(
                      5,
                      (index) => Icon(
                        Icons.star,
                        size: 15,
                        color: index < 3 ? Colors.amber : Colors.grey,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "${myFavoriteModel.itemsPrice} \$",
                    style: const TextStyle(
                      color: AppColor.primaryColor,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      fontFamily: "sans",
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      if (myFavoriteModel.favoriteId != null) {
                        Get.defaultDialog(
                          title: "هل أنت متأكد؟",
                          middleText: "سيتم حذف العنصر من المفضلة",
                          textCancel: "إلغاء",
                          textConfirm: "نعم، احذف",
                          confirmTextColor: Colors.white,
                          onConfirm: () {
                            controller.deleteFromFavorite(
                                myFavoriteModel.favoriteId!);
                            Get.back();
                          },
                        );
                      }
                    },
                    icon: const Icon(
                      Icons.delete_outline_outlined,
                      color: AppColor.primaryColor,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

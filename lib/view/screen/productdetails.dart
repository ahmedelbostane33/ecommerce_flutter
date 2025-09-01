import 'package:ecommercee/controller/productdetails_controller.dart';
import 'package:ecommercee/core/class/handlingdataview.dart';
import 'package:ecommercee/core/constant/color.dart';
import 'package:ecommercee/core/constant/routes.dart';
import 'package:ecommercee/view/widget/productdetails/priceandcount.dart';
import 'package:ecommercee/view/widget/productdetails/subitemslist.dart';
import 'package:ecommercee/view/widget/productdetails/toppageproductdetails.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProductDetails extends StatelessWidget {
  const ProductDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProductDetailsControllerImp>(
      builder: (controller) {
        if (!controller.isLoaded || controller.item == null) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final item = controller.item!;

        return Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            title: Text(
              item.itemsName,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
            centerTitle: true,
            backgroundColor: AppColor.primaryColor,
            elevation: 2,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () => Get.back(),
            ),
          ),
          bottomNavigationBar: _buildBottomBar(),
          body: HandlingDataView(
            statusRequest: controller.statusRequest,
            widget: _buildBody(context, controller, item),
          ),
        );
      },
    );
  }

  Widget _buildBottomBar() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      height: 55,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColor.primaryColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 4,
        ),
        onPressed: () => Get.toNamed(AppRoute.cart),
        child: const Text(
          "الذهاب إلى السلة",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: 17,
          ),
        ),
      ),
    );
  }

  Widget _buildBody(BuildContext context, ProductDetailsControllerImp controller, item) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 80),
      children: [
        const TopProductPageDetails(),
        const SizedBox(height: 25),

        // اسم المنتج
        Text(
          item.itemsName,
          style: Theme.of(context).textTheme.displayLarge?.copyWith(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppColor.fourthColor,
              ),
        ),

        const SizedBox(height: 15),

        // السعر وعدد القطع
        PriceAndCountItems(
          onAdd: controller.add,
          onRemove: controller.remove,
          price: item.itemsPrice,
          count: controller.countItems,
        ),

        const SizedBox(height: 25),

        // وصف المنتج
        Text(
          "الوصف:",
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
        ),
        const SizedBox(height: 10),
        Text(
          item.itemsDesc,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                fontSize: 15,
                color: AppColor.grey,
                height: 1.6,
              ),
        ),

        const SizedBox(height: 25),

        // الألوان (لو موجودة)
        if (controller.subItems.isNotEmpty) ...[
          Text(
            "اختر اللون",
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                ),
          ),
          const SizedBox(height: 10),
          const SubitemsList(),
        ],
      ],
    );
  }
}

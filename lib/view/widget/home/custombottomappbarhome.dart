
import 'package:ecommercee/controller/homescreen_controller.dart';
import 'package:ecommercee/view/widget/home/custombuttonappbar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomBottomAppBarHome extends StatelessWidget {
  const CustomBottomAppBarHome({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeScreenControllerImp>(
      builder: (controller) => BottomAppBar(
        shape: const CircularNotchedRectangle(),
        
        notchMargin: 8,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(controller.bottomappbar.length + 1, (index) {
            if (index == 2) return const SizedBox(width: 50); // مكان الـ FAB
            int i = index > 2 ? index - 1 : index;

            return CustomButtonAppBar(
              textbutton: controller.bottomappbar[i]['title'],
              icondata: controller.bottomappbar[i]['icon'],
              onPressed: () => controller.changePage(i),
              active: controller.currentpage == i,
            );
          }),
        ),
      ),
    );
  }
}

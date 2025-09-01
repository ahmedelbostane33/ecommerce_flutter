import 'package:ecommercee/constants.dart';
import 'package:ecommercee/controller/auth/admin/AdminAuth/AdminCrud/AdminSearch_controller.dart';
import 'package:ecommercee/responsive.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class Header extends StatelessWidget {
  const Header({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        if (!Responsive.isDesktop(context))
          IconButton(icon: Icon(Icons.menu), onPressed: () {}),
        if (!Responsive.isMobile(context))
          Text(
            "Dashboard",
            style: Theme.of(context).textTheme.titleLarge,
          ),
        if (!Responsive.isMobile(context))
          Spacer(flex: Responsive.isDesktop(context) ? 2 : 1),
        Expanded(child: SearchField()),
        ProfileCard()
      ],
    );
  }
}

class ProfileCard extends StatelessWidget {
  const ProfileCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(left: defaultPadding),
      padding: EdgeInsets.symmetric(
        horizontal: defaultPadding,
        vertical: defaultPadding / 2,
      ),
      decoration: BoxDecoration(
        color: secondaryColor,
        borderRadius: const BorderRadius.all(Radius.circular(10)),
        border: Border.all(color: Colors.white10),
      ),
      child: Row(
        children: [
          Image.asset(
            "assets/AdminDashboard/images/profile_pic.png",
            height: 38,
          ),
          if (!Responsive.isMobile(context))
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: defaultPadding / 2),
              child: Text("ِAhmed elbosstane"),
            ),
          Icon(Icons.keyboard_arrow_down),
        ],
      ),
    );
  }
}

class SearchField extends StatelessWidget {
  const SearchField({super.key});

  @override
  Widget build(BuildContext context) {
    // كنترولر النص الخاص بالبحث
    final TextEditingController searchInput = TextEditingController();

 
    final AdminSearchController searchController = Get.find<AdminSearchController>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // حقل البحث نفسه
        TextField(
          controller: searchInput,
          onChanged: (value) {
            searchController.searchItem(value);
          },
          decoration: InputDecoration(
            hintText: "Search",
            fillColor: secondaryColor,
            filled: true,
            border: OutlineInputBorder(
              borderSide: BorderSide.none,
              borderRadius: BorderRadius.all(Radius.circular(10)),
            ),
            suffixIcon: InkWell(
              onTap: () {
                searchController.searchItem(searchInput.text);
              },
              child: Container(
                padding: EdgeInsets.all(defaultPadding * 0.75),
                margin: EdgeInsets.symmetric(horizontal: defaultPadding / 2),
                decoration: BoxDecoration(
                  color: primaryColor,
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                ),
                child: SvgPicture.asset("assets/AdminDashboard/icons/Search.svg"),
              ),
            ),
          ),
        ),

        SizedBox(height: 16),

        // عرض النتائج أو اللودر أو لا شيء
        Obx(() {
          if (searchController.isLoading.value) {
            return Center(child: CircularProgressIndicator());
          }

          if (searchController.searchResult.isEmpty) {
            return SizedBox(); // لا نتائج
          }

          return ListView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: searchController.searchResult.length,
            itemBuilder: (context, index) {
              final item = searchController.searchResult[index];
              return ListTile(
                title: Text(item.itemsName),
                subtitle: Text(item.itemsDesc),
                trailing: SvgPicture.asset("assets/AdminDashboard/icons/arrow-right.svg"),
                onTap: () {
                  // Get.toNamed(Routes.adminProductDetails, arguments: item.id);
                },
              );
            },
          );
        }),
      ],
    );
  }
}
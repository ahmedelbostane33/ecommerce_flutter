import 'package:ecommercee/bindings/intialbindings.dart';
import 'package:ecommercee/controller/favorite_controller.dart';
import 'package:ecommercee/controller/home_controller.dart';
import 'package:ecommercee/core/class/crud.dart';
import 'package:ecommercee/core/localization/changelocal.dart';
import 'package:ecommercee/core/localization/translation.dart';
import 'package:ecommercee/core/services/services.dart';

import 'package:ecommercee/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initialServices();
  WidgetsFlutterBinding.ensureInitialized();
  await Get.putAsync(() => MyServices().init());
  Get.put(Crud());
    Get.put(HomeControllerImp());
      Get.put(FavoriteController()); 
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final LocaleController controller = Get.put(LocaleController());
    MaterialApp();

    return GetMaterialApp(
      translations: MyTranslation(),
      debugShowCheckedModeBanner: false,
      title: 'Ecommerce App',
      locale: controller.language,
      theme: controller.appTheme,
      initialBinding: InitialBindings(),


       
    




      //  theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: ThemeMode.light, // initial
      getPages: routes,
    );
  }
}

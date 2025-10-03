import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_app/common/app_colors.dart';
import 'package:my_app/pages/button/common/button_bindings.dart';
import 'package:my_app/pages/button/view/button_page.dart';
import 'package:my_app/pages/home/common/home_bindings.dart';
import 'package:my_app/pages/home/view/home_page.dart';

import 'common/app_controller.dart';

void main() {
  Get.lazyPut(() => AppController());
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      initialRoute: _initialRoute,
      debugShowCheckedModeBanner: false,
      themeMode: AppController.to.themeMode.value,
      getPages: [
        GetPage(name: "/", page: HomePage.new, binding: HomeBindings()),
        GetPage(
          name: _buttonsPage,
          page: ButtonPage.new,
          binding: ButtonBinding(),
        ),
      ],
      theme: _lightTheme,
      darkTheme: _darkTheme,
    );
  }

  ThemeData get _lightTheme => ThemeData(
    colorScheme: AppColors.light,
    useMaterial3: true,
    extensions: [AppThemeTokens.light(AppColors.light)],
  );

  ThemeData get _darkTheme => ThemeData(
    colorScheme: AppColors.dark,
    useMaterial3: true,
    extensions: [AppThemeTokens.dark(AppColors.dark)],
  );

  String get _initialRoute => "/";
  String get _buttonsPage => "/buttons";
}

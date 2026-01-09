import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wiseme/foundation/themes/colors/colors.dart';

import 'features/cart_page/cart_page.dart';
import 'features/landing_page/landing_page_bottom_navigation.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'bicycle Shop',
      home: LandingPage(),
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        textTheme:  TextTheme(headlineSmall: TextStyle(fontSize: 10.0, letterSpacing: 0.2, color: AppColors.headlineSmallColor),bodySmall: TextStyle(fontSize: 12.0, letterSpacing: 0.15, color: AppColors.textColor1), bodyMedium: TextStyle(fontSize: 14.5, letterSpacing: 0.15, color: AppColors.textColor1))
      ),
    );
  }
}


import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wiseme/foundation/themes/colors/colors.dart';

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
      title: 'Mantra',
      home: LandingPage(),
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        textTheme:  TextTheme(headlineSmall: TextStyle(fontSize: 14.5, letterSpacing: 0.15, color: AppColors.headlineSmallColor))
      ),
    );
  }
}


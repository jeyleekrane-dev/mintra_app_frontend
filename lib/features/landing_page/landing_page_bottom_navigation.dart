import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wiseme/features/cart_page/cart_page.dart';
import 'package:wiseme/features/homepage/homepage.dart';
import 'package:wiseme/features/landing_page/controllers/landing_page_controller_when_user_has_token.dart';
import 'package:wiseme/features/search_page/search_page.dart';
import 'package:wiseme/features/user_profile_page/user_profile%20page.dart';
import '../../foundation/bottom_navigation_bar_spicons/bottom_navigation_sp_icons.dart';
import 'controllers/landing_page_bottom_navigation_controller.dart';

class LandingPage extends StatelessWidget {
   LandingPage({super.key});
  final List <Widget> pages = [Homepage(),CategoryPage(),SearchPage(),UserProfilePage(),];

  @override
  Widget build(BuildContext context) {
    LandingPageBottomNavigationController  landingPageBottomNavigationController = Get.put(LandingPageBottomNavigationController());
    LandingPageControllerWhenUserHasToken landingPageControllerWhenUserHasToken = Get.put(LandingPageControllerWhenUserHasToken());
    return Scaffold(
      body: Obx(()=>pages[landingPageBottomNavigationController.currentIndex.toInt()]),
      bottomNavigationBar: Obx(()=>  BottomNavigationBar(
          currentIndex: landingPageBottomNavigationController.currentIndex.toInt(),
          onTap: (index){
            landingPageBottomNavigationController.whenBottomNavigationIsClicked(index);
          },
          selectedItemColor: const Color(0xfffe416c),
          selectedLabelStyle: TextStyle(fontSize: 12.0),
          type: BottomNavigationBarType.fixed,
          items: [
            BottomNavigationBarItem(icon: BottomNavigationSpIcons( assetName: 'cart.png', index: 0, currentIndex: landingPageBottomNavigationController.currentIndex.value,), label: "Home" ),
            BottomNavigationBarItem(icon: BottomNavigationSpIcons( assetName: 'category.png', index: 1, currentIndex: landingPageBottomNavigationController.currentIndex.value,), label: "Category" ),
            BottomNavigationBarItem(icon: BottomNavigationSpIcons( assetName: 'search.png', index: 2, currentIndex: landingPageBottomNavigationController.currentIndex.value,), label: "search" ),
            BottomNavigationBarItem(icon: BottomNavigationSpIcons( assetName: 'user.png', index: 3, currentIndex: landingPageBottomNavigationController.currentIndex.value,), label: "User" ),
          ])),
    );
  }
}

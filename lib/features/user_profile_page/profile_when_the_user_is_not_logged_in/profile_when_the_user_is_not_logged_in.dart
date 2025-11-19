import 'package:flutter/material.dart';
import 'package:wiseme/features/user_profile_page/profite_footer_content/profile_footer_content.dart';
import 'package:wiseme/foundation/themes/colors/colors.dart';
import 'package:get/get.dart';
import '../../../foundation/list_tile_used_in_creating_the profile_page/list_tile_used_in_creating_the profile page.dart';
import '../../login/loggin_that_appears_when_u _clicked_the login_signup.dart';

class ProfileWhenTheUserIsNotLoggedIn extends StatelessWidget {
  const ProfileWhenTheUserIsNotLoggedIn({super.key});

  final double topContainerHeight = 190;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: topContainerHeight,
          child: Stack(
            children: [
              Column(
                children: [
                  Container(
                    height: topContainerHeight * 0.50,
                    color: AppColors.dummyBGColor,
                  ),
                  Container(
                    height: topContainerHeight * 0.50,
                    color: AppColors.whiteColor,
                  ),
                ],
              ),
              Positioned(
                bottom: 20,
                left: 20,
                child: Container(
                  height: 132.0,
                  width: 132.0,
                  child: Card(
                    child: Container(
                      padding: EdgeInsets.all(25.0),
                      child: Image.asset(
                        'assets/images/user.png',
                        color: AppColors.dummyBGColor,
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: 22.0,
                left: 172.0,
                child: ElevatedButton(
                  style: ButtonStyle(
                    elevation: WidgetStateProperty.all(0.0),
                    textStyle: WidgetStateProperty.all(TextStyle(fontSize: 12.0, fontWeight: FontWeight.w600)) ,
                    backgroundColor: WidgetStateProperty.all(AppColors.buttonColor)
                  ),
                  onPressed: () {
                    Get.bottomSheet(LoginThatAppearsWhenUClickedTheLoginSignUp());
                  },
                  child: Container(
                    width:Get.width - 225.0 ,
                      height: 45.0,
                      child: Center(child: Text("LOGIN / SIGNUP" ,style: TextStyle(color: AppColors.whiteColor),))),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 15.0),
        Container(
          color: AppColors.whiteColor,
          child: Column(
            children: [
              ListTileUsedInCreatingTheProfilePage(
                title: "Orders",
                assetsName: 'cart.png',
                subtitle: "check your orders",
                isLast: false,
              ),
              ListTileUsedInCreatingTheProfilePage(
                title: "Help Center",
                assetsName: 'salesman.png',
                subtitle: "Help Regarding your recent Purchase",
                isLast: false,
              ),
              ListTileUsedInCreatingTheProfilePage(
                title: "WhishList",
                assetsName: 'heart.png',
                subtitle: "Your most loved style",
                isLast: true,
              ),
            ],
          ),
        ),
        SizedBox(height: 15.0),
        Container(
          color: AppColors.whiteColor,
          child: Column(
            children: [
              ListTileUsedInCreatingTheProfilePage(
                title: "Scan for Coupon",
                assetsName: 'qr-code.png',
                isLast: false,
              ),
              ListTileUsedInCreatingTheProfilePage(
                title: "Refer a Friend",
                assetsName: 'user.png',
                isLast: true,
              ),
            ],
          ),
        ),
        SizedBox(height: 15.0),
        ProfileFooterContent(),
        SizedBox(height: 15.0),
        Text("APP VERSION 2.2.1",style: Theme.of(context).textTheme.labelSmall,),
        SizedBox(height: 15.0),
      ],
    );
  }
}

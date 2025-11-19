import 'package:flutter/material.dart';
import 'package:wiseme/features/user_profile_page/profile_when_the_user_is_not_logged_in/profile_when_the_user_is_not_logged_in.dart';
import 'package:wiseme/foundation/themes/colors/colors.dart';
class UserProfilePage extends StatelessWidget {
  const UserProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldColor,
      appBar: AppBar(
        backgroundColor: AppColors.whiteColor,
        elevation: 0,
        centerTitle: false,
        title: Padding(
          padding: const EdgeInsets.only(left: 10.0),
          child: Text('Profile', style: Theme.of(context).textTheme.headlineSmall,),
        ),
      ),
      body: SingleChildScrollView(child: ProfileWhenTheUserIsNotLoggedIn()),
    );
  }
}

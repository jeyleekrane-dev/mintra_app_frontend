import 'package:flutter/material.dart';
import 'package:wiseme/foundation/themes/colors/colors.dart';
class UserProfilePage extends StatelessWidget {
  const UserProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.whiteColor,
        elevation: 0,
        centerTitle: false,
        title: Text('Profile', style: Theme.of(context).textTheme.headlineSmall,),
      ),
      body: Center(
        child: Text("User Profile Page"),
      ),
    );
  }
}

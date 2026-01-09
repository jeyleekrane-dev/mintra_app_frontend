import 'package:flutter/material.dart';
import 'package:wiseme/features/homepage/homepage.dart';
import 'package:wiseme/features/registeration_page/registeration_controller/registration_controller.dart';
import 'package:wiseme/foundation/text_form_field_used_everywhere/text_form_field_used_every_where.dart';
import 'package:get/get.dart';
import '../../foundation/button_to_be_used_on_clicking/button_to_be_used_every_where.dart';
import '../../foundation/themes/colors/colors.dart';
import '../login/controller to hide and unhide a password/controller_to_hide_and_unhide_the_eye_icon_of_the_password_fiield.dart';

class RegistrationPage extends StatelessWidget {
  const RegistrationPage({super.key});

  @override
  Widget build(BuildContext context) {
    //registration page controller
    RegistrationController registrationController = Get.put(RegistrationController());
    //controller to hide the password
    ControllerToHidePassword controllerToHidePassword =
        ControllerToHidePassword();
    final formKey = GlobalKey<FormState>();
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Get.to(Homepage());
          },
          icon: Icon(Icons.close),
        ),
        title: Text(
          "Complete Your Registration",
          style: TextTheme.of(context).titleSmall,
        ),
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Form(
            key: formKey,
            child: Column(
              children: [
                Row(
                  // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(30.0),
                      ),
                      child: CircleAvatar(
                        backgroundColor: Colors.white,

                        child: Image.asset(
                          "assets/images/user.png",
                          height: 70.0,
                          width: 70.0,
                          color: AppColors.buttonColor,
                        ),
                      ),
                    ),
                    SizedBox(width: 14.0),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [Text("Good Morning"), Text("admin@gmail.com")],
                    ),
                    Spacer(),

                  ],
                ),
                SizedBox(height: 30.0),
                TextFormFieldUsedEveryWhere(
                  controller:  registrationController.usernameTextEditingController,
                  label: "Username",
                  validation: (value) {
                    if (value!.isEmpty) {
                      return "Username cannot be empty";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 10.0),
                TextFormFieldUsedEveryWhere(
                  controller: registrationController.firstnameTextEditingController,
                  label: "First Name",
                  validation: (value) {
                    if (value!.isEmpty) {
                      return "Please Enter your First Name";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 10.0),
                TextFormFieldUsedEveryWhere(
                  controller: registrationController.lastnameTextEditingController,
                  label: "Surname Name",
                  validation: (value) {
                    if (value!.isEmpty) {
                      return "Please Enter your Surname Name";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 10.0),

                TextFormFieldUsedEveryWhere(
                  controller: registrationController.emailTextEditingController,
                  label: "Email",
                  validation: (value) {
                    if (value!.isEmpty) {
                      return "Please Enter your Email address";
                    }
                    return null;
                  },
                  prefixIcon: Padding(
                    padding: const EdgeInsets.only(left: 10, top: 12.0),
                    child: Text(
                      "@ |",
                      style: TextStyle(
                        color: AppColors.captionColor,
                        fontSize: 13.0,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 10.0),
                Obx(
                  () => TextFormFieldUsedEveryWhere(
                    controller: registrationController.passwordTextEditingController,
                    obscureText: controllerToHidePassword.obscure.value,

                    label: "Password",
                    validation: (value) {
                      if (value!.isEmpty) {
                        return "Please Enter your password";
                      }
                      return null;
                    },
                    prefixIcon: Padding(
                      padding: const EdgeInsets.only(left: 10, top: 12.0),
                      child: Text(
                        "🔐 |",
                        style: TextStyle(
                          color: AppColors.captionColor,
                          fontSize: 13.0,
                        ),
                      ),
                    ),
                    surFixIcon: IconButton(
                      onPressed: controllerToHidePassword.whenToggled,
                      icon: Icon(
                        controllerToHidePassword.obscure.value
                            ? Icons.visibility
                            : Icons.visibility_off,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 10.0),

                Obx(
                  () => TextFormFieldUsedEveryWhere(
                    controller: registrationController.rePasswordTextEditingController,
                    obscureText:
                        controllerToHidePassword.obscureConfirmPassword.value,
                    label: "Confirm Password",
                    validation: (value) {
                      if (value!.isEmpty) {
                        return "Please confirm your password";
                      }
                      return null;
                    },
                    surFixIcon: IconButton(
                      icon: Icon(
                        controllerToHidePassword.obscureConfirmPassword.value
                            ? Icons.visibility
                            : Icons.visibility_off,
                      ),
                      onPressed:
                          controllerToHidePassword.whenToggledConfirmPassword,
                    ),
                    prefixIcon: Padding(
                      padding: const EdgeInsets.only(left: 10, top: 12.0),
                      child: Text(
                        "🔐 |",
                        style: TextStyle(
                          color: AppColors.captionColor,
                          fontSize: 13.0,
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 20.0),
               ButtonToBeUsedEveryWhere(
                 isLoading: registrationController.isRegistrationLoading,
                 text: "Create Account",
                 onPressed: () {
                   if (formKey.currentState!.validate()) {
                     registrationController.registration();
                   }
                 },
               ),
                // SizedBox(height: 10.0),
                // Row(children: [CircleAvatar(child: Image.asset(""))]),
                // SizedBox(height: 10.0),
                // Row(children: [
                //   Divider(),
                //   Text("Or Continue With"),
                //   Divider(),
                // ],),
                // SizedBox(height: 10.0),
                // Row(children: [
                //   Image.asset("assets/images/google-logo-icon-png-transparent-background-osteopathy-16.png", )
                // ],),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

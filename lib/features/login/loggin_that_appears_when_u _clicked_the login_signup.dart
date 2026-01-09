import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wiseme/features/registeration_page/registeration_controller/registration_controller.dart';
import 'package:wiseme/features/registeration_page/registration_page.dart';
import 'package:wiseme/foundation/themes/colors/colors.dart';
import '../../foundation/button_to_be_used_on_clicking/button_to_be_used_every_where.dart';
import '../../foundation/button_to_be_used_on_clicking/controller _for_the_circulation_animation_when_the_button_is_pressed/controller_when_u_tap_on_the_button.dart';
import 'controller to hide and unhide a password/controller_to_hide_and_unhide_the_eye_icon_of_the_password_fiield.dart';

class LoginThatAppearsWhenUClickedTheLoginSignUp extends StatelessWidget {
  const LoginThatAppearsWhenUClickedTheLoginSignUp({super.key});

  @override
  Widget build(BuildContext context) {
    ControllerToHidePassword controllerToHidePassword = Get.put(ControllerToHidePassword());
    CircularRotation  circularRotation = Get.put(CircularRotation());
    RegistrationController registrationController = Get.put(RegistrationController());
    return SingleChildScrollView(
      child: Container(
        height: Get.height / 2,
        width: Get.width,
        color: AppColors.whiteColor,
        padding: EdgeInsets.symmetric(vertical: 30.0, horizontal: 30.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Image.asset(
                  "assets/images/Bicycle-PNG-Transparent-Picture.png",
                  height: 45.0,
                  width: 45.0,
                ),
                IconButton(onPressed: () {
                  Get.back();
                }, icon: Icon(Icons.close, size: 30.0)),
              ],
            ),
            SizedBox(height: 10.0),
            RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: "Login ",
                    style: TextStyle(
                      color: AppColors.buttonColor,
                      fontSize: 19.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  TextSpan(
                    text: "or ",
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 13.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  TextSpan(
                    text: "Signup ",
                    style: TextStyle(
                      color: AppColors.buttonColor,
                      fontSize: 19.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 10.0),
            Column(
              children: [
                Container(
                  height: 43.0,
                  child: TextFormField(
                    controller: circularRotation.emailTextEditingController,
                    keyboardType: TextInputType.emailAddress,
                    style: TextStyle(
                      color: AppColors.captionColor,
                      fontSize: 13.0,
                    ),
                    decoration: InputDecoration(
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
                      labelText: "Email",
                      labelStyle: TextStyle(
                        color: Colors.black54,
                        fontSize: 13.0,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: AppColors.captionColor,
                          width: 1.0,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(width: 1.2, color: Colors.black54),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 10.0),
                //second Container
                Container(
                  height: 43.0,
                  child: Obx(()=> TextFormField(
                    controller: circularRotation.passwordTextEditingController,
                    obscureText:controllerToHidePassword.obscure.value,
                    // keyboardType: TextInputType.name,
                    style: TextStyle(
                      color: AppColors.captionColor,
                      fontSize: 13.0,
                    ),
                    decoration: InputDecoration(
                      suffixIcon: IconButton(
                        icon: Icon(
                          controllerToHidePassword.obscure.value
                              ? Icons.visibility
                              : Icons.visibility_off,
                        ),
                        onPressed: controllerToHidePassword.whenToggled,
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
                      labelText: "Password",
                      labelStyle: TextStyle(
                        color: Colors.black54,
                        fontSize: 13.0,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: AppColors.captionColor,
                          width: 1.0,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(width: 1.2, color: Colors.black54),
                      ),
                    ),
                  ),),
                ),
                SizedBox(height: 11.0),
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: "By continuing u agree to the  ",
                        style: TextStyle(color: Colors.black54, fontSize: 12.0),
                      ),
                      TextSpan(
                        text: "Term of use ",
                        style: TextStyle(
                          color: AppColors.buttonColor,
                          fontSize: 11.0,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      TextSpan(
                        text: "& ",
                        style: TextStyle(color: Colors.black54, fontSize: 12.0),
                      ),
                      TextSpan(
                        text: "Privacy and policy ",
                        style: TextStyle(
                          color: AppColors.buttonColor,
                          fontSize: 11.0,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 10.0,),
                ButtonToBeUsedEveryWhere(text: "Login", onPressed:  circularRotation.login, isLoading: circularRotation.isLoading,),
                SizedBox(height: 10.0,),
                ButtonToBeUsedEveryWhere(text: "Create Account", onPressed: () {
                  Get.to(()=>RegistrationPage());
                }, isLoading: registrationController.isRegistrationLoading,)
              ],
            ),
          ],
        ),
      ),
    );
  }
}

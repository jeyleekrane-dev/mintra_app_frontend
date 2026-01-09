import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:wiseme/features/Network_call_api_settings/network_handler_and_aip_call.dart';
import '../registeration _model_class/registration_model_class.dart';

class RegistrationController extends GetxController {
  RxBool isRegistrationLoading = false.obs;
  RxBool isRegistrationCreateAccount= false.obs ;


  TextEditingController usernameTextEditingController = TextEditingController();
  TextEditingController firstnameTextEditingController = TextEditingController();
  TextEditingController lastnameTextEditingController = TextEditingController();
  TextEditingController emailTextEditingController = TextEditingController();
  TextEditingController passwordTextEditingController = TextEditingController();
  TextEditingController rePasswordTextEditingController = TextEditingController();

  void createAccount(){
    isRegistrationCreateAccount.value = true ;
  }

  Future <void> registration() async {
    isRegistrationLoading.value = true;
    try {
      if (usernameTextEditingController.text.isEmpty ||
          firstnameTextEditingController.text.isEmpty ||
          lastnameTextEditingController.text.isEmpty ||
          emailTextEditingController.text.isEmpty ||
          passwordTextEditingController.text.isEmpty ||
          rePasswordTextEditingController.text.isEmpty ||
          passwordTextEditingController.text.isEmpty ||
          rePasswordTextEditingController.text.isEmpty)
      {

        Get.snackbar("Error", "All fields are compulsory");
        isRegistrationLoading.value = false;
        return ;
      }

      if (passwordTextEditingController.text !=
          rePasswordTextEditingController.text)
      {
        Get.snackbar("Error", "Password does not match");
        isRegistrationLoading.value = false;
        return ;
      }

        UserRegistration userRegistration = UserRegistration(
            username: usernameTextEditingController.text,
            firstName: firstnameTextEditingController.text,
            lastName: lastnameTextEditingController.text,
            email: emailTextEditingController.text,
            password: passwordTextEditingController.text,
            rePassword: rePasswordTextEditingController.text
        );

        var registrationResponse = await NetworkHandler.post(
            userRegistrationToJson(userRegistration), "users/");
        var data = jsonDecode(registrationResponse);
        await NetworkHandler.storeToken(data["access"]);

        if (data["access"] != null) {
          Get.snackbar("Success", "Registration Successful");
          isRegistrationLoading.value = false;
        }
        else {
          Get.snackbar("Error", "Registration Failed",showProgressIndicator: true);
          isRegistrationLoading.value = false;
        }

    } catch (e) {
      Get.snackbar("Error", e.toString());
      isRegistrationLoading.value = false;
    } finally {
      isRegistrationLoading.value = false;
    }
  }
}

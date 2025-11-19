import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:wiseme/features/Network_call_api_settings/network_handler_and_aip_call.dart';
import 'package:wiseme/features/login/model/login_model_class.dart';

import '../../../features/homepage/homepage.dart';

class CircularRotation extends GetxController{
  RxBool isLoading = false.obs;
  TextEditingController emailTextEditingController = TextEditingController();
  TextEditingController passwordTextEditingController = TextEditingController();

  Future<void> login() async {
    isLoading.value = true;

    try {
      // validate
      if (emailTextEditingController.text.isEmpty ||
          passwordTextEditingController.text.isEmpty) {
        Get.snackbar("Error", "Email or password cannot be empty");
        isLoading.value = false;
        return;
      }

      RegisterModel loginModel = RegisterModel(
        email: emailTextEditingController.text,
        password: passwordTextEditingController.text,

      );

      var response = await NetworkHandler.post(
        registerModelToJson(loginModel),
        'token/login/',
      );

      var data = jsonDecode(response);

      // correct key from DRF
      await NetworkHandler.storeToken(data["auth_token"]);
      if (data["auth_token"] != null) {
        Get.snackbar("Login Success", "Successfully logged in");
        Get.to(() => Homepage());
        // print(data["auth_token"]);
      } else {
        Get.snackbar("Login Error", "Invalid email or password");
      }
      // optional delay
      await Future.delayed(Duration(seconds: 1));
    } catch (e) {
      Get.snackbar("Login Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}

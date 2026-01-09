// import 'package:get/get.dart';
// import 'package:wiseme/features/Network_call_api_settings/network_handler_and_aip_call.dart';
//
// class LandingPageControllerWhenUserHasToken extends GetxController {
//   RxBool landingPageLoading = false.obs ;
//   RxString? token ;
//
//   @override
//   void onInit() {
//     super.onInit();
//     checkedIn();
//
//   }
//   Future <void> checkedIn () async{
//     //network call to the stored token
//     var tokenBeenStored = await NetworkHandler.getToken();
//     if(tokenBeenStored!=null){
//       token?.value = tokenBeenStored;
//       landingPageLoading.value =true;
//       print(tokenBeenStored);
//       // print(token?.value);
//       var response = await NetworkHandler.get("users/me/", tokenBeenStored);
//       print(response);
//     }
//   }
// }

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:wiseme/features/Network_call_api_settings/network_handler_and_aip_call.dart';

class LandingPageControllerWhenUserHasToken extends GetxController {
  RxBool landingPageLoading = false.obs;
  RxString token = ''.obs;

  @override
  void onInit() {
    super.onInit();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      checkedIn();
    });

  }

  Future<void> checkedIn() async {
    try {
      landingPageLoading.value = true;

      // Get stored token
      final tokenBeenStored = await NetworkHandler.getToken();

      if (tokenBeenStored == null || tokenBeenStored.isEmpty) {
        landingPageLoading.value = false;
        return;
      }

      token.value = tokenBeenStored;
      // print("Stored Token: $tokenBeenStored");

      // Call protected endpoint
      final response =
      await NetworkHandler.get("users/me/", tokenBeenStored);

      // print("User Data: $response");
    } catch (e) {
      // print("Error checking token: $e");
    } finally {
      landingPageLoading.value = false;
    }
  }
}

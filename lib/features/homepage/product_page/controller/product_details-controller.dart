// import 'dart:convert';
// import 'package:flutter/cupertino.dart';
// import 'package:get/get.dart';
// import 'package:wiseme/features/Network_call_api_settings/network_handler_and_aip_call.dart';
//
// import '../model/product_model.dart';
//
// class ProductController extends GetxController {
//   RxBool isLoading = false.obs;
//   List<ProductDetailItem> productList = [];
//
//   @override
//   void onInit() {
//
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       getDetailProduct();
//     });
//     super.onInit();
//   }
//
//   Future<void> getDetailProduct() async {
//     try {
//       isLoading.value = true;
//
//       var response = await NetworkHandler.get('products/', "");
//       ProductDetailModelClass productDetailModelClass = ProductDetailModelClass.fromJson(jsonDecode(response));
//       productList = productDetailModelClass.data;
//       print(productList);
//
//     } catch (e) {
//       Get.snackbar("Error", e.toString());
//     } finally {
//       isLoading.value = false;
//     }
//   }
// }
import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../Network_call_api_settings/network_handler_and_aip_call.dart';
import '../model/product_model.dart';
class ProductController extends GetxController {
  RxBool isLoading = false.obs;
  RxList<ProductDetailItem> productList = <ProductDetailItem>[].obs;

  @override
  void onInit() {
    super.onInit();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getDetailProduct();
    });
  }
  Future<void> getDetailProduct() async {
    try {
      isLoading.value = true;

      final token = await NetworkHandler.getToken();


      if (token == null || token.isEmpty) {
        Get.snackbar("Auth Error", "No token found");
        return;
      }

      final response = await NetworkHandler.get(
        'products/',
        token, // ✅ PASS TOKEN HERE
      );

      final model =
      ProductDetailModelClass.fromJson(jsonDecode(response));

      productList.assignAll(model.data);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }}

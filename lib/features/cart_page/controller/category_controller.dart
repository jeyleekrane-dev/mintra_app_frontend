import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../Network_call_api_settings/network_handler_and_aip_call.dart';
import '../model/main_category.dart';

class CategoryController extends GetxController {
  RxBool isLoading = false.obs;
  // RxList<CategoryModel> categoryList = <CategoryModel>[].obs;
  RxList<CategoryDetailItem> categoryList = <CategoryDetailItem>[].obs;


  @override
  void onInit() {

    WidgetsBinding.instance.addPostFrameCallback((_) {
      getCategory();
    });


    super.onInit();
  }

  Future <void> getCategory () async {
    try {
      isLoading.value = true;
      final token = await NetworkHandler.getToken();
      if (token == null || token.isEmpty) {
        Get.snackbar("Auth Error", "No token found");
        return;
      }
      final response = await NetworkHandler.get('categories/', token);

      final model = CategoryModel.fromJson(response);
      categoryList.assignAll(model.data);
      // print(model);
      // print(model.data);
      // print(model.data[0].children);
      // print(model.data[0].children[0].name);
      // print(model.data[0].children[0].description);




  } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
    }


}
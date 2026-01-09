import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wiseme/foundation/themes/colors/colors.dart';

import 'category_page_ui_screen/category_ui.dart';
import 'controller/category_controller.dart';
class CategoryPage extends StatelessWidget {
  const CategoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    CategoryController categoryController = CategoryController();

    return Scaffold(
      backgroundColor: AppColors.scaffoldColor,
      body: SafeArea(child:
         Obx((){
           if(categoryController.isLoading.value){
             return Center(child: CircularProgressIndicator(),);
           }else{
             return  ListView.builder(itemCount: categoryController.categoryList.length, shrinkWrap: true ,itemBuilder: (context, index){

               return CategoryUi(item: categoryController.categoryList[index],);
             } );

           }
         }

         ),
      ),
    );
  }
}

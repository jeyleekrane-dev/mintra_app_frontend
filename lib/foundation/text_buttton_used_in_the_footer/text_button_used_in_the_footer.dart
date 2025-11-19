import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wiseme/foundation/themes/colors/colors.dart';
class TextButtonUsedInTheFooter extends StatelessWidget {
  const TextButtonUsedInTheFooter({super.key, required this.text});
  final String text;
  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.whiteColor,
      child: InkWell(
        onTap: (){},
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 10.0,horizontal: 15.0),

          width: Get.width,
          child:
          Text(text,style: TextStyle(fontSize: 11.3,fontWeight: FontWeight.w600,color: AppColors.headlineSmallColor),),),
      ),
    );
  }
}

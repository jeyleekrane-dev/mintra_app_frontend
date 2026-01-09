import 'package:flutter/material.dart';
import 'package:get/get.dart';
// import 'package:wiseme/foundation/button_to_be_used_on_clicking/controller%20_for_the_circulation_animation_when_the_button_is_pressed/controller_when_u_tap_on_the_button.dart';
import '../themes/colors/colors.dart';

class ButtonToBeUsedEveryWhere extends StatelessWidget {
  const ButtonToBeUsedEveryWhere({super.key, required this.text, this.onPressed, required this.isLoading});
  final String text ;
  final VoidCallback? onPressed ;
  final RxBool isLoading ;

  @override
  Widget build(BuildContext context) {
    // CircularRotation circularRotation= Get.put(CircularRotation());
    return Obx(()=>ElevatedButton(
      style: ButtonStyle(
          elevation: WidgetStateProperty.all(0.0),
          textStyle: WidgetStateProperty.all(
              TextStyle(fontSize: 12.0, fontWeight: FontWeight.w600)),
          backgroundColor: WidgetStateProperty.all(AppColors.buttonColor)
      ),
      onPressed: isLoading.value?null : onPressed,
      child: Container(
          width: Get.width,
          height: 45.0,
          child: Center(child: isLoading.value
              ? CircularProgressIndicator(color: AppColors.whiteColor,)
              :
          Text(text, style: TextStyle(color: AppColors.whiteColor),))),
    ));
  }
}

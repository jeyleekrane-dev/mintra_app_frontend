import 'package:flutter/material.dart';
import '../themes/colors/colors.dart';

class TextFormFieldUsedEveryWhere extends StatelessWidget {
  const TextFormFieldUsedEveryWhere({super.key, required this.label, this.obscureText = false ,this.validation, this.prefixIcon, this.controller, this.surFixIcon, });
  final String label;
  final String? Function(String? value)? validation ;
  final Widget? prefixIcon ;
  final TextEditingController? controller ;
  final Widget? surFixIcon;
  final bool obscureText;
  @override
  Widget build(BuildContext context) {
    return Container(
      // height: 43.0,
      child: TextFormField(
        //to validate the form used for signup
        validator: validation,
        obscureText: obscureText,
        controller: controller,
        keyboardType: TextInputType.emailAddress,
        style: TextStyle(
          color: AppColors.captionColor,
          fontSize: 13.0,
        ),
        decoration: InputDecoration(
          prefixIcon: prefixIcon,
          suffixIcon: surFixIcon,
          labelText: label,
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
          errorBorder: OutlineInputBorder(
            borderSide: BorderSide(
              // color: AppColors.captionColor,
              width: 1.0,
            ),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: AppColors.buttonColor,
              width: 1.0,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(width: 1.0, color: Colors.black54),
          ),
        ),
      ),
    );
  }
}

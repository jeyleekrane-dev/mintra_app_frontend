import 'package:get/get.dart';
class ControllerToHidePassword extends GetxController{
 RxBool obscure = true.obs;
 RxBool obscureConfirmPassword = true.obs;

  void whenToggled (){
    obscure.value = ! obscure.value ;
  }
  void whenToggledConfirmPassword (){
    obscureConfirmPassword.value =! obscureConfirmPassword.value ;
  }

}
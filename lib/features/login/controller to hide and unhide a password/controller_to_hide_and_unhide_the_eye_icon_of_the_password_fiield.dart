import 'package:get/get.dart';
class ControllerToHidePassword extends GetxController{
 RxBool obscure = true.obs;

  void whenToggled (){
    obscure.value = ! obscure.value ;
  }

}
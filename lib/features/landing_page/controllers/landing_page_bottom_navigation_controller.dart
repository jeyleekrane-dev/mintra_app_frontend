
import 'package:get/get.dart';

class LandingPageBottomNavigationController extends GetxController {
  RxInt currentIndex = 0.obs  ;
  void whenBottomNavigationIsClicked(index) {
    currentIndex.value = index ;
  }
}

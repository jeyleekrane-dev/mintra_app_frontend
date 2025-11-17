import 'package:flutter/material.dart';

class BottomNavigationSpIcons extends StatelessWidget {
  const BottomNavigationSpIcons({super.key, required this.assetName, required this.index,required this.currentIndex});
  final String assetName ;
  final int index ;
  final int currentIndex ;
  @override
  Widget build(BuildContext context) {
    return Image.asset('assets/images/$assetName', width: 25.0,height: 25.0, color: index ==currentIndex? const Color(0xfffe416c): Colors.black,);
  }
}

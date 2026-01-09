import 'package:flutter/material.dart';
import 'package:get/get.dart';
class LastCategory extends StatelessWidget {
  const LastCategory({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding:  EdgeInsets.only(left: 60.0, top: 30.0, bottom: 10.0, right: 15.0),
      width: Get.width,
      child:
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Fast Bike for me"),
          Divider(thickness: 2.0,)

        ],
      ),
    );
  }
}

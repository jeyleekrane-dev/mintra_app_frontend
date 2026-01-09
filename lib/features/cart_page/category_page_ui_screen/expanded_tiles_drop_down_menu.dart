import 'package:flutter/material.dart';

import 'last_category.dart';

class ExpandedTilesDropDownMenu extends StatelessWidget {
  const ExpandedTilesDropDownMenu({super.key});
  // final Subcategory children ;

  @override
  Widget build(BuildContext context) {
    return ExpansionTile(title: Text("TopRider", style:  TextStyle(fontWeight: FontWeight.w600, fontSize: 15.0,),),

      leading:  Container(
        padding:EdgeInsets.only(top: 5.0 , bottom: 7.0  , left: 10.0, right: 10.0),

        child:Image.asset("assets/images/Bicycle-PNG-Transparent-Picture.png", height: 70.0, width: 70.0,)
      ),
      children: [
        LastCategory(),
      ],
    );
  }
}

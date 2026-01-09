import 'package:flutter/material.dart';

import '../model/main_category.dart';
import 'expanded_tiles_drop_down_menu.dart';

class CategoryUi extends StatelessWidget {

  const CategoryUi({super.key, required this.item,});

  final double height = 100.0;
  final CategoryDetailItem item ;

  @override
  Widget build(BuildContext context) {


    return ExpansionTile(
      collapsedBackgroundColor: Color(int.parse(item.backgroundColor)),
      title: Container(
        height: height,
        padding: EdgeInsets.all(5.0),

        child: Row(
          mainAxisAlignment:  MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              flex: 1,
              child: Column
                (
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    children: [
                       Text(
                        item.name,
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const Icon(Icons.arrow_drop_down_outlined),
                    ],
                  ),
                   Text(
                    item.description,
                    style: TextStyle(fontSize: 10.0, overflow: TextOverflow.ellipsis),
                  ),
                ],
              ),
            ),
            SizedBox(width: 10.0,),
            Image.asset(item.image, width: 60.0, height: 60.0,),
          ],
        ),
      ),
      // remove the default icon from the expanded tails...........
      trailing: SizedBox.shrink(),
      children: item.children.map((e) => ExpandedTilesDropDownMenu()).toList(),
    );
  }
}

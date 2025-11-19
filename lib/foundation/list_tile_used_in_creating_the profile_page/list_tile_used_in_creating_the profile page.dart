import 'package:flutter/material.dart';

import '../bottom_navigation_bar_spicons/bottom_navigation_sp_icons.dart';
class ListTileUsedInCreatingTheProfilePage extends StatelessWidget {
  const ListTileUsedInCreatingTheProfilePage({super.key, required this.title, this.subtitle, required this.assetsName, required this.isLast,});
  final String title ;
  final String? subtitle ;
  final bool isLast;
  final String assetsName;


  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 68.0,
          child: ListTile(
            leading: BottomNavigationSpIcons(assetName: assetsName,),
            trailing: InkWell(child: Icon(Icons.arrow_forward_ios,size: 12.0,),),
            title: Text(title, style:Theme.of(context).textTheme.bodySmall,),
            subtitle:subtitle!=null? Text (subtitle!, style: Theme.of(context).textTheme.bodySmall,):null,
          ),
        ),
        isLast? Container() : const Divider(),
      ],
    );
  }
}

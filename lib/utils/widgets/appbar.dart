import 'package:eghame/utils/widgets/font_family.dart';
import 'package:eghame/utils/widgets/text_styles.dart';
import 'package:flutter/material.dart';



class MyAppBar extends StatelessWidget implements PreferredSizeWidget {
  MyAppBar({this.title, super.key});

  GlobalKey statusKey = GlobalKey();
  String? title;

  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size.fromHeight(42);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 16, right: 16, top: 16),
      child: Column(
        children: [
          Text(
            title ?? "",
            style: titleStyle.copyWith(fontFamily: MyFont.bold,fontSize: 18),
          )
        ],
      ),
    );
  }
}
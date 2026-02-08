import 'package:flutter/material.dart';

import '../../data/constants/constants.dart';
import 'font_family.dart';

Padding buildRowDetail({required String title, required String desc}) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 12.0,horizontal: 8),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Flexible(child: Text(desc, style: TextStyle(color: grey, fontFamily: MyFont.bold), textDirection: TextDirection.rtl,maxLines: 4,softWrap: true,textAlign: TextAlign.left,)),
        Text(title, style: TextStyle(color: dark_black, fontFamily: MyFont.bold), textDirection: TextDirection.rtl,maxLines: 4,),
      ],
    ),
  );
}
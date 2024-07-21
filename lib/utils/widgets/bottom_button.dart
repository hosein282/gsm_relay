import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gsm_relay/utils/widgets/title_text.dart';

import '../../data/constants/constants.dart';

class BottomButton extends StatelessWidget {
  BottomButton({required this.onPressed,this.title,this.minWidth,this.height,this.bgColor,this.isLoading =  false,super.key});

  Function onPressed;
  String? title;
double? height;
Color? bgColor;
double? minWidth;
bool isLoading;
  @override
  Widget build(BuildContext context) {
    return MaterialButton(
          color: bgColor?? black,
          height: height??80,
          elevation: 5,
          minWidth: minWidth ??400,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child:
          isLoading ?
          const CircularProgressIndicator():
          TitleText(
            title: title??"ارسال",
            size: 20,
            color: Colors.white,
          ),
          onPressed: ()=>onPressed())
    ;
  }
}

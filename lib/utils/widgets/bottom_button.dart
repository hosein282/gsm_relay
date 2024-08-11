import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gsm_relay/utils/widgets/title_text.dart';

import '../../data/constants/constants.dart';

class BottomButton extends StatelessWidget {
  BottomButton({required this.onPressed,this.title,this.minWidth,this.height,this.bgColor,this.txtColor,this.isLoading =  false,super.key});

  Function onPressed;
  String? title;
double? height;
Color? bgColor;
Color? txtColor;
double? minWidth;
bool isLoading;
  @override
  Widget build(BuildContext context) {
    return MaterialButton(
          color: bgColor?? blue,
          height: height??60,
          elevation: 2,
          minWidth: minWidth ??400,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(56)),
          child:
          isLoading ?
          const CircularProgressIndicator():
          TitleText(
            title: title??"ارسال",
            size: 20,
            color:txtColor?? base,
            weight: FontWeight.w600,

          ),
          onPressed: ()=>onPressed())
    ;
  }
}

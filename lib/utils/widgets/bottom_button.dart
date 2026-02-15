import 'package:eghame/utils/widgets/title_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../data/constants/constants.dart';

class BottomButton extends StatelessWidget {
  BottomButton({required this.onPressed, this.title, this.minWidth, this.height, this.bgColor, this.txtColor, this.isLoading = false, this.padding, super.key});

  Function onPressed;
  String? title;
  double? height;
  Color? bgColor;
  Color? txtColor;
  double? minWidth;
  double? padding;
  bool isLoading;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: padding ?? 16.0),
      child: MaterialButton(
          color: bgColor ?? button_1,
          height: height ?? 60,
          elevation: 0,
          minWidth: minWidth ?? 205,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          child: isLoading
              ? const CircularProgressIndicator(
                  color: base,
                )
              : TitleText(
                  title: title ?? "ارسال",
                  size: 16,
                  color: txtColor ?? base,
                  weight: FontWeight.w600,
                ),
          onPressed: () {
            if (isLoading) {
              return;
            }
            onPressed();
          }),
    );
  }
}

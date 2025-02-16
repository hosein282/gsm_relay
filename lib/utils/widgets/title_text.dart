import 'package:flutter/material.dart';

class TitleText extends StatelessWidget {
   TitleText({required this.title,this.color,this.size,this.weight,this.textAlign,this.rightPadding,super.key});

   String title;
   Color? color;
   double? size;
   double? rightPadding;
   FontWeight? weight;
   TextAlign? textAlign;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:  EdgeInsets.only(right: rightPadding ?? 0.0),
      child: Text(
        title,
        textDirection: TextDirection.rtl,
        style: TextStyle(
          color: color,
          fontSize: size,
          fontWeight: weight,

        ),
        textAlign: textAlign?? TextAlign.center,

      ),
    );
  }
}

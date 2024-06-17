import 'package:flutter/material.dart';

class TitleText extends StatelessWidget {
   TitleText({required this.title,this.color,this.size,super.key});

   String title;
   Color? color;
   double? size;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      textDirection: TextDirection.rtl,
      style: TextStyle(
        color: color,
        fontSize: size
      ),
    );
  }
}

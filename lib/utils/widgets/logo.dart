import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../data/constants/constants.dart';

class buidLogoWidget extends StatelessWidget {
   buidLogoWidget({
    this.height,
    super.key,
  });

  double? height;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.topCenter,
      children: [
        Align(
          alignment: Alignment.topCenter,
          child: SvgPicture.asset(
            "asset/img/logo.svg",
            color: blue,
            height:height?? 130,
          ),
        ),
         Positioned(
          top: (height??130) +6,
          child: Text(
            "تجربه زندگی هوشمند",
            style: TextStyle(fontSize: (height??130) >= 130? 24 : 20, color: blue,fontWeight: FontWeight.w900),
          ),
        ),
      ],
    );
  }
}

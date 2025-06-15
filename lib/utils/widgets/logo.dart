import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lottie/lottie.dart';

import '../../data/constants/constants.dart';

class buidLogoWidget extends StatelessWidget {
   buidLogoWidget({
    this.height,
     this.color,
    super.key,
  });

  double? height;
  Color? color;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.topCenter,
      children: [
        Align(
          alignment: Alignment.topCenter,
          child:
          Lottie.asset('asset/img/Logo.json',
              height:height??130,
              animate: true,
              repeat: false,


          ),

            // TweenAnimationBuilder(
            //   duration: Duration(microseconds: 1500),
            //   tween: Tween(begin: 0.0,end: 1.0),
            //
            //   builder: (context , val , _) {
            //     // print(val);
            //     return Opacity(
            //
            //       opacity: val ,
            //       child: Transform.translate(
            //         offset: Offset(1.0,(val)*-15),
            //         child:
            //
            //         // Image.asset('asset/img/logo.png',height: height??130,color: color),
            //       ),
            //     );
            //   }
            // )
          // SvgPicture.asset(
          //   "asset/img/logo.svg",
          //  
          //   // color: white,
          //   height:height?? 130,
          // ),
        ),
        //  Positioned(
        //   top: (height??130) +6,
        //   child: Text(
        //     "تجربه زندگی هوشمند",
        //     style: TextStyle(fontSize: (height??130) >= 130? 24 : 20, color: white,fontWeight: FontWeight.w900),
        //   ),
        // ),
      ],
    );
  }
}

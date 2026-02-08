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
        // Align(
        //   alignment: Alignment.topCenter,
        //   child:
        //   Lottie.asset('asset/img/Logo.json',
        //       height:height??130,
        //       animate: true,
        //       repeat: false,
        //
        //
        //   ),

        Center(child: TweenAnimationBuilder(
          duration: Duration(seconds: 2),
          tween: Tween<double>(begin: 0.0,end: 1.0),
          curve: Curves.easeOut,
          builder: (context,v,c) {
            return Stack(
              children: [
                // Image.asset('asset/img/bg3.webp',color: color,width: 1800,
                // colorBlendMode: BlendMode.color,
                //
                // fit: BoxFit.cover,
                //
                //   alignment: Alignment(v,0.0),
                // ),
                Transform.translate(
                  
                  offset: Offset(0.0,-v*10),
                  child: Opacity(
                    opacity: v  ,
                    child: Image.asset(
                      "asset/img/logo.png",
                  
                      // color: white,
                      height:height?? 130,
                    ),
                  ),
                ),
              ],
            );
          },
        )),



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

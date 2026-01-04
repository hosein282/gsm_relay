import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:gsm_relay/screens/splash/splash_viewmodel.dart';

import '../../data/constants/constants.dart';
import '../../utils/widgets/logo.dart';

class Splash extends StatelessWidget {
  Splash({super.key});

  SplashViewModel viewModel = Get.put(SplashViewModel());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: white,
      // body: Stack(
      //   clipBehavior: Clip.none,
      //   children: [

      //     TweenAnimationBuilder(
      //       tween: Tween<double>(begin: -350, end: -300),
      //       duration: Duration(seconds: 2),
      //       builder: (BuildContext context, value, child) {
      //         return Positioned(
      //           bottom: -300 - value,
      //           left: value,
      //           child: ImageFiltered(
      //             imageFilter: ImageFilter.blur(sigmaX: 150, sigmaY: 150),
      //             child: Container(
      //               height: 500,
      //               width: 500,
      //               decoration: BoxDecoration(shape: BoxShape.circle, color: primary.withAlpha(100)),
      //             ),
      //           ),
      //         );
      //       },
      //     ),
      //     Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      //       TweenAnimationBuilder(
      //       tween: Tween<double>(begin: 0, end: 1),
      //       duration: Duration(seconds: 1),
      //       builder: (BuildContext context, value, child) {
      //         return  Opacity(
      //           opacity: value,
      //           child:  buidLogoWidget(height: 200)
      //         );
      //       },
      //         ),
      //
      //
      //     ]),
      //   ],
      // ),
    );
  }
}

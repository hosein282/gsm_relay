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
      body:
    Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children:[  buidLogoWidget(height: 100,),])
      ,);
  }
}

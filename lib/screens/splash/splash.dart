import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gsm_relay/screens/splash/splash_viewmodel.dart';

import '../../data/constants/constants.dart';

class Splash extends StatelessWidget {
   Splash({super.key});


   SplashViewModel viewModel = Get.put(SplashViewModel());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: blue,
      body:
    Center(child: const FlutterLogo(size: 60,))
      ,);
  }
}

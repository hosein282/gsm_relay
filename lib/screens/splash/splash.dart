import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gsm_relay/screens/splash/splash_viewmodel.dart';

class Splash extends StatelessWidget {
   Splash({super.key});


   SplashViewModel viewModel = Get.put(SplashViewModel());
  @override
  Widget build(BuildContext context) {
    return const FlutterLogo();
  }
}

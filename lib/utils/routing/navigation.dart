import 'package:eghame/screens/signin/singin_page.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

class AppNavigation {
  dynamic result;


  void back({bool? canPop, bool? closeOverlays, result, bool? isBack = true}) {
    if (kIsWeb) {
      if (isBack ?? true) {
        Get.back(closeOverlays: false, canPop: false, result: result);
      }
      // else {
      //   AppNavigation().goToHomeClient();
      // }
    }
    if (canPop != null) {
      Get.back(canPop: canPop, result: result);
    } else {
      Get.back(
        closeOverlays: closeOverlays ?? true,
        result: result,
      );
    }
  }

  //app
  void goToSplash({
    Transition? transition,
  }) {
    Get.offAllNamed("/");
  }



  void goToHome({
    dynamic args,
    Transition? transition,
  }) {
    Get.offAllNamed("/home", arguments: args);
    // Get.offAll(
    //   () => HomeScreen(sliders: args),
    //   transition: transition,
    // );
  }

  goToRegisterUser({
    Transition? transition,
  }) {
    Get.toNamed(
      "/register",
    );
  }


  void goToSetPasswordPage({
    dynamic args,
    Transition? transition,
  }) {
    Get.toNamed("/password", arguments: args);
  }

  void goToForgotPasswordPage({
    dynamic args,
    Transition? transition,
  }) {
    Get.toNamed("/forgot_password", arguments: args);
  }



  void goToMyPackages({
    Transition? transition,
  }) {
    Get.toNamed("/packages");
  }



  void goToLoginScreen({
    Transition? transition,
  }) {
    // Get.offNamed("/login");
    Get.to(SignInPage(),transition: Transition.leftToRight,routeName: "/login");
  }


}

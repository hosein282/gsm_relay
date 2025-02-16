import 'dart:convert';
import 'package:get/get.dart';
import '../../data/repo/local/local_source_application_impl.dart';
import '../../utils/widgets/splash_route.dart';

class SplashViewModel extends GetxController {
  LocalRepositoryApplicationImpl localRepository = Get.find(tag: "application");

  @override
  void onReady() async {
    // TODO: implement onReady
    super.onReady();

    await Future.delayed(Duration(seconds: 2),);
  // localRepository.wipe();
    MyRouter().routeIntro();
  }
}

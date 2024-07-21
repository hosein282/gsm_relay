import 'dart:convert';

import 'package:get/get.dart';

import '../../data/models/relay/relay.dart';
import '../../data/repo/local/local_source_application_impl.dart';
import '../../utils/widgets/splash_route.dart';
import '../home/home.dart';
import '../login/login.dart';
import '../login/profile_select.dart';

class SplashViewModel extends GetxController {
  LocalRepositoryApplicationImpl localRepository = Get.find(tag: "application");

  @override
  void onReady() async {
    // TODO: implement onReady
    super.onReady();


    MyRouter.routeIntro();
  }
}

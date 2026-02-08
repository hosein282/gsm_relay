import 'dart:io';

import 'package:dio/dio.dart' as dio;
import 'package:eghame/utils/routing/navigation.dart';
import 'package:eghame/utils/widgets/snack_bar.dart';
import 'package:get/get.dart';
import '../../data/models/user/user.dart';
import '../../data/repo/local/local_source_application_impl.dart';
import '../../data/repo/remote/remote_repository_impl.dart';
import '../../screens/home/home.dart';
import '../../screens/signin/singin_page.dart';
import 'api_result.dart';
import 'dialog.dart';

class MyRouter {
  routeIntro() async {


    LocalRepositoryApplicationImpl localRepository = Get.find(tag: "application");
    RemoteRepositoryImpl remoteRepository = Get.find(tag: "remote");

    User? user = localRepository.getUser();
    // AppNavigation().goToHome();

     if (user == null || user.phone == null || user.id == null) {
    } else {
      Get.put(user,tag: "user");
      }
    AppNavigation().goToHome();

    }
  }

  signIn(String phone, String password) async {
    RemoteRepositoryImpl remoteRepository = Get.find(tag: "remote");

    ApiResult<User> result = await remoteRepository.userSingIn(phone: phone, password: password);
    switch (result.status) {
      case ApiStatus.success:
        break;
      case ApiStatus.failure:
        CustomSnackBar(status: SnackStatus.error, text: "ارتباط با سرور برقرار نشد");

        break;
      case null:
        CustomSnackBar(status: SnackStatus.error, text: "ارتباط با سرور برقرار نشد");

      // TODO: Handle this case.
    }
  }



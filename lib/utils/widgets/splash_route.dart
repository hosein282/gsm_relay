import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart' as dio;
import 'package:collection/collection.dart';
import 'package:get/get.dart';
import 'package:get/get_connect/http/src/response/response.dart';
import 'package:gsm_relay/data/models/relay/input.dart';
import 'package:gsm_relay/data/models/relay/profile.dart';
import 'package:gsm_relay/data/models/relay/relay.dart';
import 'package:gsm_relay/data/models/relay/timer.dart';
import 'package:gsm_relay/data/repo/remote/remote_repository_impl.dart';
import 'package:gsm_relay/screens/home/home.dart';
import 'package:gsm_relay/utils/widgets/api_result.dart';
import 'package:gsm_relay/utils/widgets/dialog.dart';
import 'package:gsm_relay/utils/widgets/snack_bar.dart';
import '../../data/models/user/user.dart';
import '../../data/repo/local/local_source_application_impl.dart';
import '../../screens/register_device/profile_select.dart';
import '../../screens/signin/singin_page.dart';

class MyRouter {
  routeIntro() async {
    LocalRepositoryApplicationImpl localRepository = Get.find(tag: "application");
    RemoteRepositoryImpl remoteRepository = Get.find(tag: "remote");
    User? user = localRepository.getUser();
    List<Profile> list = [];

    // var data = localRepository.getDeviceData();
    //

    if (user == null || user.phone == null || user.id == null) {
      Get.to(SignInPage());
      return;
    } else {
      ApiResult<dio.Response> result = await remoteRepository.getDevices(user.id!);
      switch (result.status) {
        case ApiStatus.success:
          var data = result.data!.data;
          if (data != null && (data["devices"] as List).isNotEmpty) {
            for (var e in data['devices'] as List) {
              var item = Profile.fromJson(e);
              print("Profile =>${item.toJson()}");

              if (e['outStates'] != null) {
                item.relays = (e['outStates'] as String).split('').map((relay) {
                  return Relay(label: '', state: (relay) == '1', type: 'switch');
                }).toList();
              }
              if (e['timers'] != null) {
                List timers = e['timers'].split(',');

                timers.forEachIndexed((i, e) {
                  if(e != "-") item.relays?[i].timer = RelayTimer(timer: e);
                });
              }

              if (e['programs'] != null) {
                List prgs = e['programs'].split(',');
                prgs.forEachIndexed((i, e) {
                  if(e != "-")item.inputs?[i] = Input(value: e);
                });
              }
              if (e['inStates'] != null) {
                item.inputs = (e['inStates'] as String).split('').map((relay) {
                  return Input(label: '', state: (relay) == '1');
                }).toList();
              }
              list.add(item);
            }
          }
          if (list.length == 1) {
            Get.to(() => Home(
                  device: list.first,
                  profiles: list,
                ));
          } else {
            Get.to(() => DeviceSelect(profiles: list));
          }
        case ApiStatus.failure:
          CustomDialog(
              title: 'اینترنت',
              subTitle: 'ارتباط با سرور برقرار نشد',
              pText: 'خروج',
              isDismissible: false,
              cText: 'تلاش مجدد',
              cancelCallBack: (){
                Get.back();
                MyRouter().routeIntro();
              },
              proceedCallBack: () {
                exit(0);
              }).onWillPop();
          break;
        case null:
          break;
      }
    }

    // await Future.delayed(const Duration(seconds: 1));
    // if (list.length == 1) {
    //   Get.to(() => DeviceSelect(profiles: list));
    //   // Get.to(()=>Home(device: data.first,));
    // } else if (list.length > 1) {
    //   // print(data.first.toJson());
    //   Get.to(() => DeviceSelect(profiles: list));
    // } else {
    //   Get.to(() => DeviceSelect(profiles: list));
    //
    //   // Get.to(() => SignInPage());
    // }
  }

  signIn(String phone, String password) async {
    RemoteRepositoryImpl remoteRepository = Get.find(tag: "remote");

    ApiResult<dio.Response> result = await remoteRepository.userSingIn(phone: phone, password: password);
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
}

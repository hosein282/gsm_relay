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
import '../../data/models/relay/adc.dart';
import '../../data/models/relay/scenario.dart';
import '../../data/models/user/user.dart';
import '../../data/repo/local/local_source_application_impl.dart';
import '../../screens/register_device/profile_select.dart';
import '../../screens/signin/singin_page.dart';
import 'extensions.dart';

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
      // localRepository.wipe();
      var devices = localRepository.getDeviceData(user.id!);
      ApiResult<dio.Response> result = await remoteRepository.getDevices(user.id!);
      switch (result.status) {
        case ApiStatus.success:
          var data = result.data!.data;
          if (data != null && (data["devices"] as List).isNotEmpty) {
            Get.put(user, tag: "user");

            for (var e in data['devices'] as List) {
              var item = Profile.fromJson(e);
              // print("Profile =>${item.toJson()}");

              /// check local data
              var localDevice = devices?.firstWhereOrNull((e) => e.mac == item.mac || e.phone == item.phone);

              /// outputs and timers
              item.relays = [];
              if (e['outStates'] != null) {
                List labels = (item.o_labels ?? "").split(',');
                List states = splitStringByTwoChars(e['outStates'] as String);

                labels = [...labels, ...List.filled(states.length - labels.length, "")];
                states.forEachIndexed((i, e) {
                  item.relays?.add(
                    Relay(
                        label: labels[i] ?? localDevice?.relays?[i].label ?? '',
                        state: ((e!=null && e.isNotEmpty)?(e?[1]):"1") == '1',
                        type: (localDevice?.relays!= null && localDevice!.relays!.isNotEmpty )? (localDevice.relays![i].type) : 'switch',
                        action: (localDevice?.relays!= null && localDevice?.relays![i].action != null)? (localDevice?.relays?[i].action) : e[0] ,
                        actionTime:(localDevice?.relays!= null && localDevice?.relays![i].actionTime != null)? (localDevice!.relays![i].actionTime) : 3,
                        color:(localDevice?.relays!= null && localDevice?.relays?[i].color != null)? (localDevice?.relays?[i].color): "" )  ,
                  );
                });
              }

              if (e['timers'] != null) {
                List timers = e['timers'].split(',');
                timers.forEachIndexed((i, e) {
                  if (e != "-") item.relays?[i].timer = RelayTimer(timer: e);
                });
              }

              /// temps
              item.temps = [];
              if (e['temps'] != null) {
                List states = (e['temps'] as String).split(',');
                states.forEachIndexed((i, e) {
                  item.temps?.add(double.tryParse(e) ?? 0.0);
                });
              }

              /// inputs
              item.inputs = [];
              if (e['inStates'] != null) {
                List states =splitStringByTwoChars(e['inStates'] as String);// (e['inStates'] as String).split('');
                List labels = item.i_labels?.split(',')??[];
                labels = [...labels, ...List.filled((states.length ?? 0) - labels.length, "")];

                states.forEachIndexed((i, e) {
                  item.inputs?.add(Input(
                      type:  ((e!=null && e.isNotEmpty)?(e?[0]):"0"),
                      state: ((e!=null && e.isNotEmpty)?(e?[1]):"1") != (e?[0]??"0"),

                      label: labels[i] ?? "" ));
                });
              }

              /// scenarios
              item.scenario = [];

              if (e['programs'] != null && (e['programs'] as String).isNotEmpty) {
                List prgs = e['programs'].split(',');
                prgs.forEachIndexed((i, e) {
                  if (e != "-") item.scenario?.add(Scenario(value: e.replaceAll('-', '')));
                });
              }

              /// analog
              if (e['a_labels'] != null) {
                List labels = (e['a_labels'] as String).split(',');
                labels = [...labels, ...List.filled((item.analog?.length ?? 0) - labels.length, "")];

                labels.forEachIndexed((i, e) {
                  item.analog?[i].label = e;
                });
              }

              list.add(item);
            }
          }

          if (list.length == 1) {
            Get.offAll(() => Home(
                  device: list.first,
                  profiles: list,
                ));
          } else {
            Get.offAll(() => DeviceSelect(profiles: list));
          }
        case ApiStatus.failure:
          CustomDialog(
              title: 'اینترنت',
              subTitle: 'ارتباط با سرور برقرار نشد',
              pText: 'خروج',
              isDismissible: false,
              cText: 'تلاش مجدد',
              cancelCallBack: () {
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

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gsm_relay/data/models/relay/model.dart';
import 'package:gsm_relay/screens/register_device/wifi_setup.dart';
import 'package:gsm_relay/utils/widgets/api_result.dart';
import 'package:dio/dio.dart' as dio;
import 'package:gsm_relay/utils/widgets/dialog.dart';
import 'package:wifi_iot/wifi_iot.dart';

import '../../data/repo/remote/remote_repository_impl.dart';
import '../register_device/sim_register.dart';

class AddDeviceViewmodel extends GetxController {
  RemoteRepositoryImpl remoteRepository = Get.find(tag: "remote");

  RxList<Model> deviceModels = <Model>[].obs;

  @override
  onReady()async {
    super.onReady();
    getDevicesModels();
    await WiFiForIoTPlugin.forceWifiUsage(true);
  }

  getDevicesModels() async {
    ApiResult<dio.Response> result = await remoteRepository.getDeviceConfigs();
    switch (result.status) {
      case null:
        // TODO: Handle this case.
        throw UnimplementedError();
      case ApiStatus.success:
        if (result.data != null) {
          print(result.data!.data['models']);
          (result.data!.data['models'] as List).forEach((e) {
            deviceModels.add(Model.fromJson(e));
          });
          print(deviceModels.first.name);
        }
      case ApiStatus.failure:
        // TODO: Handle this case.
        throw UnimplementedError();
    }
  }

  setupDevice(int index) {
    Model selectedDevice =  deviceModels[index];
    CustomDialog(title: 'روش تنظیم دستگاه',
        height: 240,
        subTitle: Column(
      children: [
        if(selectedDevice.wifi??false) TextButton(onPressed: (){
          Get.back();
          Get.to(WifiRegister(deviceModel: selectedDevice,));
        }, child: Text("WIFI اینترنت")) ,
        if(selectedDevice.gsm??false) TextButton(onPressed: (){
          Get.back();

          Get.to(SimRegister());
        }, child: Text("GSM پیامک",style: TextStyle(color: Colors.black),)) ,

      ],
    ),
        pText: "انصراف"

        , proceedCallBack: () {Get.back();  }).onWillPop();
    // if (selectedDevice.wifi??false) {
    //   Get.to(WifiSetup());
    // } else {
    //   Get.to(SimRegister());
    // }
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gsm_relay/data/models/relay/model.dart';
import 'package:gsm_relay/screens/register_device/wifi_setup.dart';
import 'package:gsm_relay/utils/widgets/api_result.dart';
import 'package:dio/dio.dart' as dio;
import 'package:gsm_relay/utils/widgets/dialog.dart';
import 'package:wifi_iot/wifi_iot.dart';

import '../../data/constants/constants.dart';
import '../../data/repo/remote/remote_repository_impl.dart';
import '../register_device/register_help.dart';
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
          // print(result.data!.data['models']);
          (result.data!.data['models'] as List).forEach((e) {
            deviceModels.add(Model.fromJson(e));
          });
          // print(deviceModels.first.name);
        }
      case ApiStatus.failure:
        // TODO: Handle this case.
        throw UnimplementedError();
    }
  }

  setupDevice(int index) {
    Model selectedDevice =  deviceModels[index];
    CustomDialog(title: 'روش تنظیم دستگاه',
        height: 280,
        subTitle: Column(
      children: [
        if(selectedDevice.wifi??false) SizedBox(
          width: 300,

          child: TextButton(
              
              onPressed: (){
            Get.back();

            Get.to(()=>RegisterHelp(),arguments: selectedDevice);
            // Get.to(WifiRegister(deviceModel: selectedDevice,));
          }, child: Column(
            children: [
              const Text("WIFI اینترنت"),
              const Text("راه اندازی دستگاه از طریق وایفای",style: TextStyle(fontSize: 12,color: grey),),

            ],
          )),
        ) ,
        SizedBox(height: 16,),
        if(selectedDevice.gsm??false) SizedBox(
          width: 300,
          child: TextButton(

              onPressed: (){
            Get.back();

            Get.to(SimRegister());
          }, child: Column(
            children: [
              Text("GSM پیامک"),
              const Text("راه اندازی دستگاه از طریق پیامک",style: TextStyle(fontSize: 12,color: grey),),

            ],
          )),
        ) ,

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

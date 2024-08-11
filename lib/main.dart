import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:get_storage/get_storage.dart';
import 'package:gsm_relay/data/repo/sms/income_sms_helper_impl.dart';
import 'package:gsm_relay/screens/login/login.dart';
import 'package:gsm_relay/screens/splash/splash.dart';
import 'package:telephony/telephony.dart';

import 'data/constants/constants.dart';
import 'di/local_application_di.dart';

backgroundMessageHandler(SmsMessage message) async {
  //Handle background message
  print(message);
}
  Rx<SmsState> smsState = SmsState.sent.obs;

Future<void> main() async {

  await GetStorage.init();

  final box = GetStorage();
  Get.put(box, tag: "application");

  LocalApplicationDI().initDI();

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'GSM Relay',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(fontFamily: "Shabnam",primaryColor: white),
      home: Splash(),
    );
  }
}

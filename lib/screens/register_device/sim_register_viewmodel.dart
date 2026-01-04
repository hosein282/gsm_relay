import 'package:another_telephony/telephony.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dio/dio.dart' as dio;

import 'package:get_storage/get_storage.dart';
import 'package:gsm_relay/data/models/relay/input.dart';
import 'package:gsm_relay/data/repo/sms/sms_helper_impl.dart';
import 'package:gsm_relay/screens/splash/splash.dart';
import 'package:gsm_relay/utils/widgets/api_result.dart';
import 'package:gsm_relay/utils/widgets/snackbar.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../data/constants/constants.dart';
import '../../data/models/relay/convertSmsToJson.dart';
import '../../data/models/relay/profile.dart';
import '../../data/models/relay/relay.dart';
import '../../data/models/user/user.dart';
import '../../data/repo/local/local_source_application_impl.dart';
import '../../data/repo/remote/remote_repository_impl.dart';
import '../../main.dart';
import '../../utils/widgets/snack_bar.dart';
import '../../utils/widgets/splash_route.dart';
import '../home/home.dart';
import '../signin/singin_page.dart';

class SimRegisterViewModel extends GetxController with GetSingleTickerProviderStateMixin {
  TextEditingController phoneController = TextEditingController();
  TextEditingController deviceNameController = TextEditingController();
  // final Telephony telephony = Telephony.instance;
  LocalRepositoryApplicationImpl localRepository = Get.find(tag: "application");
  RemoteRepositoryImpl remoteRepository = Get.find(tag: "remote");

  SmsHelperImpl smsHelper = Get.find(tag: "smsHelper");
  TabController? tabController ;
  Profile device = Profile();
  Relay? stats;
  bool formIsCompleted = false;
  RxBool isLoading = false.obs;
  String phone = "";
  User? user;

  wipe() {
    localRepository.wipe();
  }


  @override
  void onInit() {

    tabController = TabController(length: 2, vsync: this,initialIndex: 1);
    super.onInit();
  }
  @override
  void onReady() {
    // TODO: implement onReady
    super.onReady();
    user = localRepository.getUser();
    update();
  }



  sendSms() async {
    isLoading.value = true;
    phone = validatePhone() ?? "";
    // Get.to(()=>Home( stats: list));

    // Get.to(() => SignUp());
    // isLoading.value = false;

    if (phone == "+989127995883") {
      String body = "Lights-h36-i-0=Cooler-***3456/04/01:30-s3-0=Relay 3-0123456/19:0021:30-p2-1=Yard-0123**6/01/00:45-i-0=29.0/irancell/20/0/0/0/25";
      device = convertToJson(body ?? "");

      saveDataAndGo(DateTime.now().millisecondsSinceEpoch);
      return;
    }
    if (!kIsWeb) {
      isLoading.value = await smsHelper.sendSms(phone, "P") ?? false;

      smsHelper.listenIncomingSms((SmsMessage message) {
        smsState.value = SmsState.complete;

        // Handle message
        // print(message.body);
        if (message.address != phone || message.body == null) {
          return;
        }
        if (message.address == phone && message.body!.contains("ثبت شد")) {
          // telephony.sendSms(
          //     to: phone,
          //     message: "r"
          // );
        } else {
          String body = "Lights-t-0=Cooler-***3456/04/01:30-0=Relay 3-0123456/19:0021:30-1=Yard-0123**6/01/00:45-0";
          device = convertToJson(message.body ?? "");

          if (formIsCompleted) {
            saveDataAndGo(message.date ?? 0);
          }
        }
      });
    }
  }

  saveDataAndGo(int date) {
    var d = Profile(
        label: deviceNameController.text ?? "",
        phone: phone,
        relays: device.relays,
        inputs: device.inputs,
        setting: device.setting,
        lastUpdate: date,
        signal: device.signal,
        operator: device.operator,
        temps: device.temps,

    );

    localRepository.saveDeviceData(d,user!.id!);
    Get.to(() => Home(
          device: d,
          profiles: [],
        ));
  }

  completeRegister() {
    isLoading.value = true;
    // String body = "Lights-t-0=Cooler-***3456/04/01:30-0=Relay 3-0123456/19:0021:30-1=Yard-0123**6/01/00:45-0";
    //
    // list = convertToJson(body);

    if (device.relays != null && device.relays!.isNotEmpty) {
      saveDataAndGo(0);
    } else {
      formIsCompleted = true;
    }
  }

  String? validatePhone() {
    if (phoneController.text.isEmpty) {
      return null;
    }
    if (phoneController.text.length != 11) {
      return null;
    }
    if (phoneController.text.length == 11) {
      return "+98${phoneController.text.substring(1)}";
    }
    return null;
  }

  setupPermissions() {}

  Future<bool?> checkPermissions() async {
    if (!(await Permission.sms.isGranted)) {
      await Permission.sms.request().then((v) {
        if (v == PermissionStatus.granted) {
          return true;
        } else if (v == PermissionStatus.denied) {
          return false;
        }
      });
    } else {
      return true;
    }
    return null;
  }

  removeDeviceData(String mac) async {
    ApiResult<dio.Response> result = await remoteRepository.deleteDevice(mac);
    switch (result.status) {
      case ApiStatus.success:
        if (result.data!.data != null && result.data!.data['success']) {
          localRepository.removeDeviceData(mac);
          CustomSnackBar(status: SnackStatus.success, text: result.data!.data['message']);
          Get.offAll(Splash());
          MyRouter().routeIntro();
        }
        break;
      case ApiStatus.failure:
        // TODO: Handle this case.
        break;
      case null:
        // TODO: Handle this case.
        break;
    }
  }

  signOut() {
    localRepository.wipe();
    Get.offAll(SignInPage());
  }
}

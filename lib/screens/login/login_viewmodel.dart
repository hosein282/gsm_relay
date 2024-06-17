import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gsm_relay/screens/login/sign_up.dart';
import 'package:gsm_relay/utils/widgets/snackbar.dart';
import 'package:permission_handler/permission_handler.dart';

import 'package:telephony/telephony.dart';

import '../../data/models/relay/convertSmsToJson.dart';
import '../../data/models/relay/relay.dart';
import '../../data/repo/local/local_source_application_impl.dart';
import '../../main.dart';
import '../../utils/widgets/snack_bar.dart';
import '../home/home.dart';

class LoginViewModel extends GetxController {
  TextEditingController phoneController = TextEditingController();
  TextEditingController deviceNameController = TextEditingController();
  final Telephony telephony = Telephony.instance;
  LocalRepositoryApplicationImpl localRepository = Get.find(tag: "application");
  List<Relay> list = [];
  Relay? stats;
  bool formIsCompleted = false;
  RxBool isLoading = false.obs;
  String phone = "";
  wipe() {
    localRepository.wipe();
  }

  sendSms() async {
    isLoading.value = true;
     phone = validatePhone() ?? "";
    // Get.to(()=>Home( stats: list));

    Get.to(() => SignUp());
    isLoading.value = false;
   if(!kIsWeb){
     bool? permissionsGranted = await telephony.requestSmsPermissions;
     if (permissionsGranted ?? false) {
       telephony.sendSms(to: phone, message: "R");
       CustomSnackBar(status: SnackStatus.success, text: "پیام ارسال شد");

       final SmsSendStatusListener listener = (SendStatus status) {
         // Handle the status
         print(status);
       };

       telephony.listenIncomingSms(
           onNewMessage: (SmsMessage message) {
             // Handle message
             print(message.body);
             if (message.address != phone) {
               return;
             }
             if (message.address == phone && message.body == "Number is Registered") {
               // telephony.sendSms(
               //     to: phone,
               //     message: "r"
               // );
             } else {
               String body = "Lights-t-0=Cooler-***3456/04/01:30-0=Relay 3-0123456/19:0021:30-1=Yard-0123**6/01/00:45-0";
               list = convertToJson(body);
               if (formIsCompleted) {
                 var device= {
                   "name": deviceNameController.text ?? "",
                   "phone" : phone,
                   "relays" : list
                 };
                 Get.to(() => Home(device: device));
               }
             }
           },
           onBackgroundMessage: backgrounMessageHandler);

     }
   }
  }

  completeRegister() {
    isLoading.value = true;
    String body = "Lights-t-0=Cooler-***3456/04/01:30-0=Relay 3-0123456/19:0021:30-1=Yard-0123**6/01/00:45-0";

    list = convertToJson(body);

    if (list.isNotEmpty) {
      var device= {
        "name": deviceNameController.text ?? "",
        "phone" : phone,
        "relays" : list
      };
      localRepository.saveDeviceData(phone, deviceNameController.text ?? "" , list);
      Get.to(() => Home(device: device));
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

  @override
  void onReady() {
    // TODO: implement onReady
    super.onReady();
  }
}

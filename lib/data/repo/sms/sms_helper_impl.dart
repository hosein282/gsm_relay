import 'dart:convert';

import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:gsm_relay/data/models/relay/relay.dart';
import 'package:gsm_relay/data/repo/local/storage_constants.dart';
import 'package:gsm_relay/data/repo/sms/sms_helper.dart';
import 'package:gsm_relay/utils/widgets/dialog.dart';
import 'package:telephony/telephony.dart';

import '../../../main.dart';
import '../../../utils/widgets/snack_bar.dart';
import '../../../utils/widgets/snack_bar.dart';
import '../../constants/constants.dart';
import '../../models/relay/profile.dart';

typedef MessageHandler(SmsMessage message);

class SmsHelperImpl implements SmsHelper {
  Telephony telephony = Telephony.instance;

  @override
  Future<bool?> sendSms(String phone, String body) async {
    // RxBool messageReceived = false.obs;

    bool? permissionsGranted = await telephony.requestSmsPermissions;
    smsState.value = SmsState.sent;

    // Future.delayed(Duration(seconds: 10), () {
    //
    //   messageReceived.value = true;
    // });
    if (await CustomDialog(
        title: 'ارسال پیامک',
        subTitle: 'یک پیامک به شماره دستگاه ارسال خواهد شد',
        cText: 'انصراف',
        pText: 'ارسال',
        isDismissible: false,
        proceedCallBack: () {
          Get.back();
          return true;
        },
        cancelCallBack: () {
          Get.back();
          return false;
        }).onWillPop()) {

    }
    if (permissionsGranted ?? false) {
      Future.delayed(const Duration(seconds: 82), () {
        if (smsState.value == SmsState.sent) {
          CustomSnackBar(status: SnackStatus.error, text: "پیام توسط دستگاه دریافت نشد، لطفا از روشن بودن و آنتن دهی دستگاه مطمبن شوید");
          return false;
        }
      });

      telephony.sendSms(
          to: phone,
          message: body,
          statusListener: (SendStatus status) {
            // print(" status : $status");

            if (status == SendStatus.DELIVERED) {
              smsState.value = SmsState.delivered;
              // print("send state : ${smsState.hashCode}");
              // print("send state : ${smsState.value}");
            }
            if (status == SendStatus.SENT) {
              CustomSnackBar(status: SnackStatus.message, text: "پیام ارسال شد", durationtime: 80);
            }
          });
    } else {
      //TODO handle permissions
    }
  }

  @override
  listenIncomingSms(MessageHandler onMessage) {
    telephony.listenIncomingSms(onNewMessage: onMessage, onBackgroundMessage: backgroundMessageHandler);
  }
}

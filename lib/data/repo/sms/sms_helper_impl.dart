import 'dart:convert';

import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:gsm_relay/data/models/relay/relay.dart';
import 'package:gsm_relay/data/repo/local/storage_constants.dart';
import 'package:gsm_relay/data/repo/sms/sms_helper.dart';
import 'package:telephony/telephony.dart';

import '../../../main.dart';
import '../../../utils/widgets/snack_bar.dart';
import '../../../utils/widgets/snack_bar.dart';
import '../../models/relay/profile.dart';

typedef MessageHandler(SmsMessage message);

class SmsHelperImpl implements SmsHelper {
  Telephony telephony = Telephony.instance;

  @override
  Future<bool?> sendSms(String phone, String body) async {
    bool messageReceived = false;
    bool? permissionsGranted = await telephony.requestSmsPermissions;
    if (permissionsGranted ?? false) {
      Future.delayed(Duration(seconds: 100), () {
        if (!messageReceived) {
          CustomSnackBar(status: SnackStatus.error, text: "پیام توسط دستگاه دریافت نشد، لطفا از روشن بودن و آنتن دهی دستگاه مطمبن شوید");
          return false;
        }
      });
      telephony.sendSms(
          to: phone,
          message: body,
          statusListener: (SendStatus status) {
            print(" status : $status");

            if (status == SendStatus.DELIVERED) {
            messageReceived = true;
            CustomSnackBar(status: SnackStatus.success, text: "پیام توسط دستگاه دریافت شد");
            }
            if (status == SendStatus.SENT){
              CustomSnackBar(status: SnackStatus.success, text: "پیام ارسال شد");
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

import 'package:another_telephony/telephony.dart';
import 'package:get/get.dart';
import 'package:gsm_relay/data/repo/sms/income_sms_helper.dart';

class IncomeSmsHelperImpl implements IncomeSmsHelper{

  Telephony telephony = Get.find();
  backgrounMessageHandler(SmsMessage message) async {

    //Handle background message
    // print(message);


  }
  @override
  handleIncomeSms() {
    telephony.listenIncomingSms(
        onNewMessage: (v){

    },
        onBackgroundMessage: backgrounMessageHandler);
  }

}
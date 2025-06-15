import 'package:get/get.dart';
import 'package:gsm_relay/data/repo/sms/income_sms_helper.dart';
import 'package:telephony/telephony.dart';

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
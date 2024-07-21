import 'package:get/get.dart';
import 'package:gsm_relay/data/repo/sms/sms_helper_impl.dart';
import 'package:telephony/telephony.dart';
import '../data/repo/local/local_source_application_impl.dart';
import '../data/repo/sms/income_sms_helper_impl.dart';

class LocalApplicationDI {

  void initDI() {
    Get.put(
      LocalRepositoryApplicationImpl(),
      tag: "application",
    );
     Get.put(SmsHelperImpl(),tag: "smsHelper");

  }
}

import 'package:get/get.dart';
import 'package:gsm_relay/data/repo/remote/remote_repository_impl.dart';
import 'package:gsm_relay/data/repo/sms/sms_helper_impl.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:telephony/telephony.dart';
import '../data/constants/constants.dart';
import '../data/models/token/token.dart';
import '../data/repo/api/network_modules.dart';
import '../data/repo/local/local_source_application_impl.dart';
import '../data/repo/remote/api_constants.dart';
import '../data/repo/sms/income_sms_helper_impl.dart';

class LocalApplicationDI {

  Future<void> initDI() async {
    // Rx<SmsState> smsState = SmsState.sent.obs;


    Get.put(
      LocalRepositoryApplicationImpl(),
      tag: "application",
    );
    // LocalRepositoryApplicationImpl localRepository = Get.find(tag: 'application');
    //
    // String? accessToken =localRepository.getToken();
    // if(accessToken!=null){
    //   Get.put(accessToken,tag: 'token');
    // }

    NetworkModule().provideDio();

    Get.put(RemoteRepositoryImpl(),tag: 'remote');

     Get.put(SmsHelperImpl(),tag: "smsHelper");


     // Get.put(smsState,tag: "smsState");

  }
}

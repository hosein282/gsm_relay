import 'package:get/get.dart';

import 'package:supabase_flutter/supabase_flutter.dart';
import '../data/constants/constants.dart';
import '../data/models/token/token.dart';
import '../data/repo/api/api_service.dart';
import '../data/repo/api/network_modules.dart';
import '../data/repo/local/local_source_application_impl.dart';
import '../data/repo/remote/api_constants.dart';
import '../data/repo/remote/remote_repository_impl.dart';
import '../data/repo/source/remote/remote_source_impl.dart';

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
    Get.put( ApiService(),permanent: true,);
    Get.put( RemoteSourceImpl(),permanent: true);
    Get.put(RemoteRepositoryImpl(),tag: 'remote',permanent: true);


     // Get.put(smsState,tag: "smsState");

  }
}

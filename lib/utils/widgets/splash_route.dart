


 import 'package:get/get.dart';

import '../../data/repo/local/local_source_application_impl.dart';
import '../../screens/login/login.dart';
import '../../screens/login/profile_select.dart';

class MyRouter{
   static routeIntro() async {
     LocalRepositoryApplicationImpl localRepository = Get.find(tag: "application");

     var data = localRepository.getDeviceData();
     await Future.delayed(const Duration(seconds: 2));
     if (data != null && data.length == 1) {
       Get.to(() => ProfileSelect(profiles: data));

       // Get.to(()=>Home(device: data.first,));
     } else if (data != null && data.length > 1) {
       Get.to(() => ProfileSelect(profiles: data));
     } else {
       Get.to(() => Login());
     }
   }
}
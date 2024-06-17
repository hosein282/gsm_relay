import 'dart:convert';

import 'package:get/get.dart';

import '../../data/models/relay/relay.dart';
import '../../data/repo/local/local_source_application_impl.dart';
import '../home/home.dart';
import '../login/login.dart';

class SplashViewModel extends GetxController{

  LocalRepositoryApplicationImpl localRepository = Get.find(tag: "application");

  @override
  void onReady() async{
    // TODO: implement onReady
    super.onReady();
    var data =  localRepository.getDeviceData();
   await  Future.delayed(Duration(seconds: 2));
    if(data!= null && data.length == 1 ){

      List l = data.first["relays"];
      List c  =[];
      for(var e in l ){
        print(e);
        print(jsonDecode(e));
        c.add(Relay.fromJson(jsonDecode(e)));
      }
      data.first["relays"]  = c;

      Get.to(()=>Home(device: data.first,));
    }else{
      Get.to(()=>Login());

    }

  }
}
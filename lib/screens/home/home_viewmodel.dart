import 'package:get/get.dart';
import 'package:gsm_relay/data/repo/local/local_source_application_impl.dart';

import '../../data/models/relay/relay.dart';

class HomeViewModel extends GetxController{


  LocalRepositoryApplicationImpl localRepository = Get.find(tag: "application");
  Map<String, dynamic> device={};


  getLocalData(){
  }



  toggleRelay(int index){
   Relay relay =  device["relays"][index];
   print(relay);
  }
}
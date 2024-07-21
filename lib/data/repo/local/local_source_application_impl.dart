import 'dart:convert';

import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:gsm_relay/data/models/relay/relay.dart';
import 'package:gsm_relay/data/repo/local/storage_constants.dart';

import '../../models/relay/profile.dart';
import 'local_source_application.dart';

class LocalRepositoryApplicationImpl implements LocalRepositoryApplication {
  GetStorage getStorage = Get.find(tag: 'application');

  @override
  saveDeviceData(Profile profile) {
    // var i = {};
    // List relays = [];
    // i["name"] = name;
    // i["relays"] = relays;
    // i["phone"] = phone;
    // data.forEach((e) {
    //   relays.add(jsonEncode(e.toJson()));
    // });


    getStorage.write(profile.phone!, jsonEncode(profile.toJson()));
  }

  @override
  List<Profile>? getDeviceData() {
    var keys = getStorage.getKeys();
    print(keys);
    List<Profile> data = [];
    if(keys.isNotEmpty){
      for (var k in keys) {
        var json =  jsonDecode(getStorage.read(k));
        data.add(Profile.fromJson(json));
      }
    }
    return data ?? [];
  }

  @override
  wipe() async {
    await getStorage.erase();
  }

  @override
  removeDeviceData(String phone) {
     getStorage.remove(phone);
  }
}

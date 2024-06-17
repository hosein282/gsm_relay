import 'dart:convert';

import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:gsm_relay/data/models/relay/relay.dart';
import 'package:gsm_relay/data/repo/local/storage_constants.dart';

import 'local_source_application.dart';

class LocalRepositoryApplicationImpl implements LocalRepositoryApplication {
  GetStorage getStorage = Get.find(tag: 'application');

  @override
  saveDeviceData(String phone, String name, List<Relay> data) {
    var i = {};
    List relays = [];
    i["name"] = name;
    i["relays"] = relays;
    i["phone"] = phone;
    data.forEach((e) {
      relays.add(jsonEncode(e.toJson()));
    });

    getStorage.write(phone, i);
  }

  @override
  List<Map<String, dynamic>>? getDeviceData() {
    var keys = getStorage.getKeys();
    print(keys);
    List<Map<String, dynamic>> data = [];
    for (var k in keys) {
      data.add(getStorage.read(k));
    }

    return data ?? [];
  }

  @override
  wipe() async {
    await getStorage.erase();
  }
}

import 'dart:convert';
import 'package:collection/collection.dart';
import 'package:flutter/foundation.dart';

import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:gsm_relay/data/models/relay/log_model.dart';
import 'package:gsm_relay/data/models/token/token.dart';
import 'package:gsm_relay/data/repo/local/storage_constants.dart';
import '../../../main.dart';
import '../../models/relay/profile.dart';
import '../../models/user/user.dart';
import 'local_source_application.dart';

class LocalRepositoryApplicationImpl implements LocalRepositoryApplication {
  GetStorage getStorage = Get.find(tag: 'application');

  @override
  saveDeviceData(Profile profile, String userId) {
    // getStorage.remove(userId);

    String key = profile.phone ?? profile.mac ?? "";
    var d = jsonEncode(profile);
    List<Profile>? list = getDeviceData(userId);
    List<String> l = [];
    list?.forEach((e) {
      if (e.mac == key || e.phone == key) {
        l.add(d);
      }
    });
    if (list?.isEmpty ?? false) {
      l.add(d);
    }
    getStorage.write(userId, l);
  }

  @override
  List<Profile>? getDeviceData(String userId) {
    // var keys = getStorage.getKeys();
    // print(keys);
    List<Profile> data = [];
    var json = getStorage.read(userId) ?? []; //
    (json as List).forEach((e) {
      data.add(Profile.fromJson(jsonDecode(e)));
    });
    // if (keys.isNotEmpty) {
    //   for (var k in keys) {
    //
    //   }
    // }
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

  @override
  saveUser(User user) {
    // print(user.toJson());
    getStorage.write("user", jsonEncode(user));
  }

  @override
  User? getUser() {
    String data = getStorage.read("user") ?? "";
    var json;
    if (data.isNotEmpty) {
      json = jsonDecode(data);
      return User.fromJson(json);
    }
    return null;
  }

  @override
  saveToken(String token) {
    getStorage.write(token_key, token);
  }

  @override
  String? getToken() {
    return getStorage.read(token_key);
  }

  @override
  String? getRefreshToken() {
    return getStorage.read(refresh_key);
  }

  @override
  saveRefreshToken(String token) {
    getStorage.write(refresh_key, token);
  }

  @override
  Future<List<LogModel>> loadLogs() async {
    var result = await getStorage.read(history_key) ?? [];
    List<LogModel> list = [];
    for (var e in (result as List)) {
      var item = LogModel.fromJson(e);
      list.add(item);
    }
    return list;
  }

  @override
  saveLogs(List<LogModel> list) async {
    List<LogModel> old = await loadLogs();
    List<LogModel> newList = [];
    if(old.isNotEmpty){
    if(kDebugMode)if(kDebugMode)  print("list.first.created_at! ${list.first.timestamp??""}");
    if(kDebugMode)  print("list.first.created_at! ${list.last.timestamp!??""}");
    if(kDebugMode)  print("old.first.created_at! ${old.first.timestamp!??""}");
    if(kDebugMode)  print("old.first.created_at! ${old.last.timestamp!??""}");

      // if (list.first.created_at!.isAfter(old.last.created_at!.subtract(Duration(minutes: 5)))) {
      if (list.first.timestamp!>(old.last.timestamp!)) {

      if(kDebugMode)  print("list.first.created_at!.isAfter(old.last.created_at!)");
        newList = [...old, ...list];
      } else {
        newList.addAll(list);
        // newList.addAll(old);
        // newList.insertAll(0, old);
        list.forEach((e){
          if (e.timestamp!>(old.last.timestamp!)) {
            newList.add(e);
          }
        });
      if(kDebugMode)  print("list.first.created_at!.isBefore(old.last.created_at!)");

        // newList = [...list, ...old];
      }
    }else{
      newList = list;
    }

    // print("list.first.created_at! ${list.first.created_at!}");
    // print("list.last.created_at! ${list.last.created_at!}");
    // print("newList.first.created_at! ${newList.first.created_at!}");
    // print("newList.last.created_at! ${newList.last.created_at!}");
    var newListString =  newList.map((t)=>t.toJson()).toList();

    getStorage.write(history_key, newListString as List<dynamic>);
  }

  @override
  clearLogs() {
    getStorage.remove(history_key);
  }


}

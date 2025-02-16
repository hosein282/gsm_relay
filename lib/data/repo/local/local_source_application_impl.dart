import 'dart:convert';

import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:gsm_relay/data/models/token/token.dart';
import 'package:gsm_relay/data/repo/local/storage_constants.dart';
import '../../../main.dart';
import '../../models/relay/profile.dart';
import '../../models/user/user.dart';
import 'local_source_application.dart';

class LocalRepositoryApplicationImpl implements LocalRepositoryApplication {
  GetStorage getStorage = Get.find(tag: 'application');

  @override
  saveDeviceData(Profile profile) {
    getStorage.write(profile.phone ?? profile.email ?? "", jsonEncode(profile.toJson()));
  }

  @override
  List<Profile>? getDeviceData() {
    var keys = getStorage.getKeys();
    print(keys);
    List<Profile> data = [];
    if (keys.isNotEmpty) {
      for (var k in keys) {
        var json = jsonDecode(getStorage.read(k));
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

  @override
  saveUser(User user) {
    print(user.toJson());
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
}

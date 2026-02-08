import 'dart:convert';
import 'package:collection/collection.dart';
import 'package:eghame/data/repo/local/storage_constants.dart';

import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../../../main.dart';
import '../../models/user/user.dart';
import 'local_source_application.dart';

class LocalRepositoryApplicationImpl implements LocalRepositoryApplication {
  GetStorage getStorage = Get.find(tag: 'application');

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
  int isFirstEnter() {
    return getStorage.read(firstEnter)??0;
  }

  @override
  Future<void> saveFirstEnterStatus() async{
    await  getStorage.write(firstEnter, DateTime.now().millisecondsSinceEpoch);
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
  clearLogs() {
    getStorage.remove(history_key);
  }


}

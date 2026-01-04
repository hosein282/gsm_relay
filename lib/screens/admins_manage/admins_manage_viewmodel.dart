import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gsm_relay/data/repo/local/local_source_application_impl.dart';
import 'package:gsm_relay/data/repo/remote/remote_repository_impl.dart';
import 'package:gsm_relay/utils/widgets/api_result.dart';
import 'package:dio/dio.dart' as dio;

import '../../data/models/relay/share.dart';
import '../../data/models/user/user.dart';

class AdminsManageViewModel extends GetxController with GetSingleTickerProviderStateMixin {
  RemoteRepositoryImpl remoteRepository = Get.find(tag: "remote");
  User? user;
  late TabController tabController;
  RxList<Share> netAdmins = <Share>[].obs;
  RxBool isLoading = false.obs;

  TextEditingController phoneController = TextEditingController();

  @override
  void onInit() async {
    // TODO: implement onInit
    super.onInit();
    try {
      user = Get.find(tag: "user");
    } catch (e) {
      LocalRepositoryApplicationImpl localRepository = Get.find(tag: 'application');
      user = localRepository.getUser();
    }
    tabController = TabController(length: 2, vsync: this, initialIndex: 1);

    await getMyDeviceShares();
  }

  deleteDeviceShare(String phone) async {
    isLoading.value = true;
    ApiResult<dio.Response> result = await remoteRepository.deleteDeviceShare(phone);
    switch (result.status) {
      case null:
        isLoading.value = false;

        break;
      case ApiStatus.success:
        netAdmins.removeWhere((e) => e.shared_with_user_phone == phone);
        netAdmins.refresh();
        isLoading.value = false;

      case ApiStatus.failure:
        isLoading.value = false;

        break;
    }
  }

  getMyDeviceShares() async {
    isLoading.value = true;

    ApiResult<dio.Response> result = await remoteRepository.getDeviceShares(user?.phone ?? "");
    switch (result.status) {
      case null:
        isLoading.value = false;

        break;
      case ApiStatus.success:
        if (result.data!.data != null) {
        if(kDebugMode)  print(result.data!.data!);
          netAdmins.clear();
          for (var e in result.data!.data!['shares']) {
            Share item = Share.fromJson(e);
            netAdmins.add(item);
          }
          isLoading.value = false;
        }
      case ApiStatus.failure:
        isLoading.value = false;

        break;
    }
  }

  addMyDeviceShare(String phone, int deviceId) async {
    isLoading.value = true;

    ApiResult<dio.Response> result = await remoteRepository.addDeviceShare(phone, deviceId, user?.phone ?? "");
    switch (result.status) {
      case null:
        isLoading.value = false;

        break;
      case ApiStatus.success:
        if (result.data?.data != null && result.data!.data!['share'] != null) {
          Share? share = Share.fromJson(result.data!.data!['share']);
          netAdmins.add(share);
          netAdmins.refresh();
        }
        isLoading.value = false;

      case ApiStatus.failure:
        isLoading.value = false;

        break;
    }
  }
}

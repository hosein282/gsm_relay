import 'package:eghame/data/models/campaign/campaign.dart';
import 'package:eghame/data/models/campaign/campaigns.dart';
import 'package:eghame/utils/routing/navigation.dart';
import 'package:eghame/utils/widgets/api_result.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pwa_install/pwa_install.dart';

import '../../data/models/user/user.dart';
import '../../data/repo/local/local_source_application_impl.dart';
import '../../data/repo/remote/remote_repository_impl.dart';

class HomeViewModel extends GetxController with GetSingleTickerProviderStateMixin {
  LocalRepositoryApplicationImpl localRepository = Get.find(tag: "application");
  RemoteRepositoryImpl remoteRepository = Get.find(tag: "remote");
  Rx<User> user = User().obs;

  RxInt ioPage = 0.obs;
  RxBool isLoading = false.obs;
  RxInt selectedPage = 1.obs;
  RxBool firstEnter = false.obs;

  RxList<Campaign> campaigns = <Campaign>[].obs;
  RxList<Campaign> leaderBoards = <Campaign>[].obs;

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    try {
      user.value = Get.find(tag: "user");
    } catch (e) {
      user.value = localRepository.getUser() ?? User();
      print(e);
    }
  }

  @override
  onReady() {
    super.onReady();
    checkFirstEnterStatus();
    getActiveCampaignsTask();
  }

  @override
  onClose() {
    super.onClose();
  }

  Future<bool> checkFirstEnterStatus() async {
    debugPrint('Run Mode');
    debugPrint(PWAInstall().launchMode.toString());
    if (PWAInstall().launchMode != LaunchMode.browser) return Future.value(false);

    int firstEnterDate = localRepository.isFirstEnter();
    debugPrint("FIRST ENTER ${firstEnterDate}");

    if (is30DaysDifference(firstEnterDate, DateTime.now().millisecondsSinceEpoch)) {
      firstEnter.value = true;
      return true;
    } else {
      return false;
    }
  }

  bool is30DaysDifference(int timestamp1, int timestamp2) {
    // 30 روز به میلی‌ثانیه
    const thirtyDaysInMs = 10 * 24 * 60 * 60 * 1000;
    return (timestamp2 - timestamp1).abs() >= thirtyDaysInMs;
  }

  getActiveCampaignsTask() async {
    isLoading.value = true;
    ApiResult<Campaigns> result = await remoteRepository.getActiveCampaigns();
    switch (result.status) {
      case null:
        isLoading.value = false;

        break;
      case ApiStatus.success:
        if (result.data != null && result.data!.pagination!.total != null && result.data!.pagination!.total! > 0) {
          if (result.data!.result != null) {
            campaigns.addAll(result.data!.result!);
            leaderBoards.addAll(result.data!.result!);
            leaderBoards.sort((a, b) => (b.currentAmount ?? 0).compareTo(a.currentAmount ?? 0));
          }
        }
        isLoading.value = false;
        break;
      case ApiStatus.failure:
        isLoading.value = false;

        break;
    }
  }



  logout() {
    Get.delete(tag: 'user', force: true);
    localRepository.wipe();
    AppNavigation().goToSplash();
  }
}

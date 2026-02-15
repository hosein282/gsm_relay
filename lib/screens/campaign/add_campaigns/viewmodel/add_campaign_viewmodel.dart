import 'dart:convert';

import 'package:eghame/data/models/campaign/campaigns.dart';
import 'package:eghame/utils/routing/navigation.dart';
import 'package:eghame/utils/widgets/api_result.dart';
import 'package:eghame/utils/widgets/snack_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../../data/constants/constants.dart';
import '../../../../data/models/campaign/campaign.dart';
import '../../../../data/models/user/user.dart';
import '../../../../data/repo/local/local_source_application_impl.dart';
import '../../../../data/repo/remote/remote_repository_impl.dart';

class AddCampaignViewModel extends GetxController {
  LocalRepositoryApplicationImpl localRepository = Get.find(tag: "application");
  RemoteRepositoryImpl remoteRepository = Get.find(tag: "remote");

  TextEditingController titleCtl = TextEditingController();
  TextEditingController descCtl = TextEditingController();
  TextEditingController shortDescCtl = TextEditingController();
  TextEditingController targetAmountCtl = TextEditingController();

  CampaignCategory category = CampaignCategory.GHADIR;

  RxInt selectedState = (0).obs;
  RxString selectedProvince = "".obs;

  Rx<String> startDate = "".obs;
  Rx<String> endDate = "".obs;
  RxBool isLoading = false.obs;

  FocusNode titleFNode = FocusNode();
  FocusNode descFNode = FocusNode();
  FocusNode shortDescFNode = FocusNode();
  FocusNode targetAmountFNode = FocusNode();
  RxList province = [].obs;
  List provincesFull = [];

  @override
  void onReady() async {
    // TODO: implement onReady
    super.onReady();
    provincesFull = await _loadJson();
  }

  @override
  void onClose() {
    titleCtl.dispose();
    descCtl.dispose();
    shortDescCtl.dispose();
    targetAmountCtl.dispose();
    titleFNode.dispose();
    descFNode.dispose();
    shortDescFNode.dispose();
    targetAmountFNode.dispose();
    super.onClose();
  }

  Future<List> _loadJson() async {
    // بارگذاری JSON با استفاده از DefaultAssetBundle
    String jsonString = await rootBundle.loadString('asset/city/tableState.json');
    List<dynamic> jsonData = json.decode(jsonString); // ✅ آرایه

    return jsonData;
  }

  filterProvince(String name) {
    province.clear();

    for (var e in provincesFull) {
      if (e["state"] == name) {
        province.add(e);
      }
    }
  }

  requestAddCampaign() {
    if (titleCtl.text.isEmpty) {
      CustomSnackBar(status: SnackStatus.error, text: "عنوان پویش را وارد نمایید");
      return;
    }
    if (targetAmountCtl.text.isEmpty) {
      CustomSnackBar(status: SnackStatus.error, text: "مبلغ هدف پویش را وارد نمایید");
      return;
    }
    if (descCtl.text.isEmpty) {
      CustomSnackBar(status: SnackStatus.error, text: "توضیحات پویش را وارد نمایید");
      return;
    }
    if (titleCtl.text.isEmpty) {
      CustomSnackBar(status: SnackStatus.error, text: "عنوان پویش را وارد نمایید");
      return;
    }

    if (startDate.isEmpty) {
      CustomSnackBar(status: SnackStatus.error, text: "تاریخ شروع پویش را وارد نمایید");
      return;
    }
    if (endDate.isEmpty) {
      CustomSnackBar(status: SnackStatus.error, text: "تاریخ پایان پویش را وارد نمایید");
      return;
    }
    if (endDate.isEmpty) {
      CustomSnackBar(status: SnackStatus.error, text: "تاریخ پایان پویش را وارد نمایید");
      return;
    }
    if (selectedState.value == 0) {
      CustomSnackBar(status: SnackStatus.error, text: "استان پویش را وارد نمایید");
      return;
    }
    if (selectedProvince.value == "") {
      CustomSnackBar(status: SnackStatus.error, text: "شهر پویش را وارد نمایید");
      return;
    }

    Campaign campaign = Campaign(
        title: titleCtl.text,
        description: descCtl.text,
        shortDescription: shortDescCtl.text,
        category: category,
        startDate: DateTime.tryParse(startDate.value),
        endDate: DateTime.tryParse(endDate.value),
        targetAmount: double.tryParse(targetAmountCtl.text.replaceAll(',', "")) ?? 0,
        coverImage: campaignCategoryCovers[category],
        state: selectedState.value,
        province: selectedProvince.value,
      tags: createTagForCampaign(titleCtl.text)

    );

    createCampaignTask(campaign);
  }

 String createTagForCampaign(String title){
      String tags = title.split(" ").join(",");

    return tags;
 }

  createCampaignTask(Campaign campaign) async {
    User me = localRepository.getUser() ?? User();

    ApiResult<Campaign> result = await remoteRepository.createCampaign(id: me.id ?? "", campaign: campaign);
    switch (result.status) {
      case null:
        CustomSnackBar(status: SnackStatus.error, text: "خطایی رخ داد");

        break;
      case ApiStatus.success:
        if (result.data != null) {
          AppNavigation().goToHome();
          CustomSnackBar(status: SnackStatus.success, text: "پویش با موفقیت ایجاد شد و پس از تایید آغاز خواهد شد");
        }
        break;
      case ApiStatus.failure:
        CustomSnackBar(status: SnackStatus.error, text: "خطایی رخ داد");

        break;
    }
  }
}

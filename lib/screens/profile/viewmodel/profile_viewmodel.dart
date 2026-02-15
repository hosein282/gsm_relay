import 'dart:convert';

import 'package:eghame/screens/home/home_viewmodel.dart';
import 'package:eghame/utils/widgets/api_result.dart';
import 'package:eghame/utils/widgets/snack_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../data/constants/constants.dart';
import '../../../data/models/user/user.dart';
import '../../../data/repo/local/local_source_application_impl.dart';
import '../../../data/repo/remote/remote_repository_impl.dart';

class ProfileViewModel extends GetxController{
  LocalRepositoryApplicationImpl localRepository = Get.find(tag: "application");
  RemoteRepositoryImpl remoteRepository = Get.find(tag: "remote");
  Rx<User> user =User().obs;
  RxList province = [].obs;
  List provincesFull = [];
  RxInt selectedState = 6.obs;
  RxString selectedProvince = "".obs;
  Map<String, dynamic> _jsonData = {};
  User newUser = User();
  TextEditingController fullNameCtl = TextEditingController();
  TextEditingController groupNameCtl = TextEditingController();
  TextEditingController nationalCodeCtl = TextEditingController();

  RxBool isLoading = false.obs;
  @override
  void onReady() async{
    // TODO: implement onReady
    super.onReady();
    provincesFull =await  _loadJson();
    try{
      user.value = Get.find(tag: "user");
    }catch(e){
      user.value =  localRepository.getUser()??User();
      debugPrint(e.toString());
    }
    fullNameCtl.value = TextEditingValue(text: user.value.fullName??"");
    groupNameCtl.value =  TextEditingValue(text: user.value.groupName??"");
    nationalCodeCtl.value =  TextEditingValue(text: user.value.nationalCode??"");
    selectedState.value = user.value.state??6;
    await filterProvince((state.firstWhere((e )=> (e)["id"] == (selectedState.value))["name"].toString() ));
    province.refresh();
    selectedProvince.value = user.value.province??"";

  }

  @override
  onClose(){
    super.onClose();
    fullNameCtl.dispose();
    groupNameCtl.dispose();
    nationalCodeCtl.dispose();
  }


  Future<List> _loadJson() async {
      // بارگذاری JSON با استفاده از DefaultAssetBundle
      String jsonString = await rootBundle.loadString('asset/city/tableState.json');
      List<dynamic> jsonData = json.decode(jsonString); // ✅ آرایه
      
      return jsonData;


  }

  updateUser(){
    bool flag = false;
    newUser = User();

    if(user.value.fullName != fullNameCtl.text){
      newUser.fullName = fullNameCtl.text;
      flag = true;
    }
    if(user.value.groupName != groupNameCtl.text){
      newUser.groupName = groupNameCtl.text;

      flag = true;
    }
    if(user.value.nationalCode != nationalCodeCtl.text){
      newUser.nationalCode = nationalCodeCtl.text;

      flag = true;
    }
    if(user.value.state != selectedState.value){
      newUser.state = selectedState.value;

      flag = true;
    }
    if(user.value.province != selectedProvince.value){
      newUser.province =  selectedProvince.value;
      flag = true;
    }
    if(!flag){
      return;
    }
    updateProfileTask();
  }
  updateProfileTask()async{
    isLoading.value  = true;

    ApiResult<User> result = await remoteRepository.updateProfile(id: user.value.id??"", user: newUser);
    switch(result.status){
      case null:

        break;
      case ApiStatus.success:
        if(result.data!=null ){
          User tempUser = User(
            id: result.data!.id!=null ? result.data!.id! : user.value.id,
            phone: result.data!.phone !=null ? result.data!.phone! : user.value.phone,
            email: result.data!.email !=null ? result.data!.email! : user.value.email,
            fullName: result.data!.fullName!=null ? result.data!.fullName! : user.value.fullName,
            nationalCode: result.data!.nationalCode!=null ? result.data!.nationalCode! : user.value.nationalCode,
            groupName: result.data!.groupName!=null ? result.data!.groupName! : user.value.groupName,
            token: result.data!.token!=null ? result.data!.token! : user.value.token,
            role: result.data!.role!=null ? result.data!.role! : user.value.role,
            createdAt: result.data!.createdAt!=null ? result.data!.createdAt! : user.value.createdAt,
            avatar: result.data!.avatar!=null ? result.data!.avatar! : user.value.avatar,
            donationCount: result.data!.donationCount!=null ? result.data!.donationCount! : user.value.donationCount,
            totalDonated: result.data!.totalDonated!=null ? result.data!.totalDonated! : user.value.totalDonated,
            isActive: result.data!.isActive!=null ? result.data!.isActive! : user.value.isActive,
            state: result.data!.state!=null ? result.data!.state! : user.value.state,
            province: result.data!.province!=null ? result.data!.province! : user.value.province,
            status: result.data!.status!=null ? result.data!.status! : user.value.status,
            updatedAt: result.data!.updatedAt!=null ? result.data!.updatedAt! : user.value.updatedAt,


          );

          localRepository.saveUser(tempUser);
          Get.put(tempUser,permanent: true,tag: "user");
           HomeViewModel homeVm = Get.find();
           homeVm.user.value = tempUser;
          CustomSnackBar(status: SnackStatus.success,text: "حساب کاربری بروزرسانی شد");
        }
        isLoading.value  = false;
        break;

      case ApiStatus.failure:
        isLoading.value  = false;

        break;
    }
  }
  
  filterProvince(String name){
    province.clear();

    for (var e in provincesFull) {
      if(e["state"] == name){
        province.add(e);
      }
    }
  }


}
import 'dart:typed_data';

import 'package:eghame/screens/profile/viewmodel/profile_viewmodel.dart';
import 'package:eghame/utils/widgets/appbar.dart';
import 'package:eghame/utils/widgets/row_detail.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../data/constants/constants.dart';
import '../../../utils/widgets/font_family.dart';
import '../../../utils/widgets/text_styles.dart';

class Profile extends StatelessWidget {
  Profile({super.key});
  ProfileViewModel viewModel = Get.put(ProfileViewModel());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyAppBar(title: "مشخصات حساب کاربری",),

      body: ListView(
        shrinkWrap: true,
        padding: EdgeInsets.symmetric(horizontal: 16),
        children: [
          const SizedBox(height: 16,),

          Directionality(
            textDirection: TextDirection.rtl,
            child: TextFormField(
              controller: viewModel.fullNameCtl,
              // focusNode: viewModel.registrationUnitNode,
              textAlign: TextAlign.right,
              validator: (v) {
                // print("save1 ->${field.controller.text}");
                return null;
              },
              keyboardType: TextInputType.text,
              style: TextStyle(color: grey, fontFamily: MyFont.regular, fontSize: 14),
              decoration: inputDecoration(title: "نام و نام خانوادگی"),
              onTap: () {},
            ),
          ),
          const SizedBox(height: 16,),
          Directionality(
            textDirection: TextDirection.rtl,
            child: TextFormField(
              controller: viewModel.nationalCodeCtl,
              // focusNode: viewModel.registrationUnitNode,
              textAlign: TextAlign.right,
              validator: (v) {
                // print("save1 ->${field.controller.text}");
                return null;
              },
              keyboardType: TextInputType.text,
              style: TextStyle(color: grey, fontFamily: MyFont.regular, fontSize: 14),
              decoration: inputDecoration(title: "کد ملی"),
              onTap: () {},
            ),
          ),
          const SizedBox(height: 16,),

          Directionality(
            textDirection: TextDirection.rtl,
            child: TextFormField(
              controller: viewModel.groupNameCtl,
              // focusNode: viewModel.registrationUnitNode,
              textAlign: TextAlign.right,
              validator: (v) {
                // print("save1 ->${field.controller.text}");
                return null;
              },
              keyboardType: TextInputType.text,
              style: TextStyle(color: grey, fontFamily: MyFont.regular, fontSize: 14),
              decoration: inputDecoration(title: "نام گروه"),
              onTap: () {},
            ),
          ),
          const SizedBox(height: 16,),

          /// Address
          Directionality(
            textDirection: TextDirection.rtl,
            child: Obx(
                  () => DropdownMenu<Map<String,dynamic>>(
                  width: MediaQuery.of(context).size.width,
                  enableSearch: false,
                  requestFocusOnTap: false,
                  label: Text(
                    "استان *",
                    style: descStyle,
                  ),
                  textStyle: TextStyle(color: Colors.black),
                  initialSelection: state.firstWhere((e)=>e["id"] == viewModel.selectedState.value),
                  onSelected: (state) {
                    viewModel.selectedProvince.value = "";
                    viewModel.selectedState.value = state!["id"]??6;
                    viewModel.selectedState.refresh();
                    viewModel.selectedProvince.refresh();
                    viewModel.filterProvince(state["name"]);
                  },
                  menuStyle: menuStyle,
                  inputDecorationTheme: dropDownDecoration,
                  dropdownMenuEntries: state.map((e) {
                    return DropdownMenuEntry<Map<String,dynamic>>(
                        labelWidget: Text(
                          e["name"].toString() ?? "",
                          style: TextStyle(color: Colors.black),
                        ),
                        label: e["name"].toString() ?? "", value: e);
                  }).toList()),
            ),
          ),
          const SizedBox(height: 16,),

          Directionality(
            textDirection: TextDirection.rtl,
            child: Obx(
                  () =>
                  viewModel.province.isNotEmpty?
                      DropdownMenu<Map<String,dynamic>>(
                  width: MediaQuery.of(context).size.width,
                  enableSearch: false,
                  requestFocusOnTap: false,
                  label: Text(
                    "شهر *",
                    style: descStyle,
                  ),
                  textStyle: TextStyle(color: Colors.black),
                  initialSelection: viewModel.province.firstWhere((e)=>e["city"] == viewModel.selectedProvince.value),
                  onSelected: (state) {
                    viewModel.selectedProvince.value = state!["city"]??"";
                    viewModel.selectedProvince.refresh();
                  },
                  menuStyle: menuStyle,
                  inputDecorationTheme: dropDownDecoration,
                  dropdownMenuEntries: viewModel.province.map((e) {
                    return DropdownMenuEntry<Map<String,dynamic>>(
                        labelWidget: Text(
                          e["city"].toString() ?? "",
                          style: TextStyle(color: Colors.black),
                        ),
                        // value: e["name"].toString(),
                        label: e["city"].toString() ?? "", value: e);
                  }).toList()) : SizedBox(height: 32,),
            ),
          ),
          const SizedBox(height: 16,),

          ElevatedButton(
              style: ButtonStyle(backgroundColor: WidgetStatePropertyAll<Color>(white_blue2)),
              onPressed: () {
                viewModel.updateUser();
              },
              child: Text(
                "بروزرسانی حساب کاربری",
                style: titleStyle.copyWith(color: button_5),
              )),

          // buildRowDetail(title: "شهر", desc: viewModel.user.value.province ??""),
        ],
      ),
    );
  }


  myTextField(String title,) {
    return  SizedBox();
  }
}

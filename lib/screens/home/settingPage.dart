import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gsm_relay/screens/remoteManage/remote_manage.dart';

import '../../data/constants/constants.dart';
import '../../data/models/relay/profile.dart';
import '../../utils/widgets/dialog.dart';
import '../../utils/widgets/font_family.dart';
import '../../utils/widgets/modal.dart';
import '../../utils/widgets/settingRow.dart';
import '../register_device/profile_select.dart';
import 'home_viewmodel.dart';

class Settingpage extends StatelessWidget {
  Settingpage({required this.viewModel, required this.profiles, super.key});
  List<Profile> profiles;

  HomeViewModel viewModel;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Align(
            alignment: Alignment.centerRight,
            child: Padding(
              padding: EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Icon(
                    Icons.settings_outlined,
                    size: 24,
                    color: black,
                  ),
                  Text(
                    "تنظیمات",
                    style: TextStyle(fontSize: 16, color: black, fontFamily: MyFont.bold),
                    textDirection: TextDirection.rtl,
                  ),
                ],
              ),
            )),
        GetBuilder<HomeViewModel>(
            init: HomeViewModel(),
            builder: (context) {
              return ListView(
                shrinkWrap: true,
                padding: EdgeInsets.symmetric(horizontal: 16),
                children: [
                  buildSettingRow("برقرار تماس برای هشدار", (v) => viewModel.toggleCall(), viewModel.device.value.setting?.callOnAlert ?? false),
                  buildSettingRow(
                      "ارسال پیامک بعد از روشن شدن دستگاه", (v) => viewModel.toggleNotifyDeviceOn(), viewModel.device.value.setting?.notifySwitchOn ?? false),
                  buildSettingRow("سیستم دزدگیر", (v) => viewModel.toggleSecurity(), viewModel.device.value.setting?.securityMode ?? false),
                  buildSettingRow("تعداد ریموت های ثبت شده", (v) {}, viewModel.device.value.setting?.remoteCount ?? 0),
                  Column(
                    children: [
                      InkWell(
                        onTap: () {
                          viewModel.getAdminsPhones();
                        },
                        child: Align(
                            alignment: Alignment.centerRight,
                            child: Padding(
                              padding: const EdgeInsets.only(top: 16.0),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(left: 16.0),
                                    child: Icon(viewModel.showPhones ? Icons.keyboard_arrow_down : Icons.keyboard_arrow_left, size: 28),
                                  ),
                                  const Text(
                                    "شماره های مدیران",
                                    style: TextStyle(fontSize: 14, color: dark_black),
                                    textDirection: TextDirection.rtl,
                                  ),
                                ],
                              ),
                            )),
                      ),
                      Visibility(
                        visible: viewModel.showPhones,
                        child: ListView.builder(
                          padding: EdgeInsets.symmetric(horizontal: 8),
                          shrinkWrap: true,
                          itemCount: viewModel.device.value.setting?.admins?.length ?? 0,
                          itemBuilder: (BuildContext context, int index) {
                            var item = viewModel.device.value.setting?.admins?[index];
                            return Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Text(
                                      "${index + 1}",
                                      style: TextStyle(fontSize: 14),
                                      textDirection: TextDirection.ltr,
                                    ),
                                    Text(
                                      ": ${item != null && item.isNotEmpty ? item : "----------"}",
                                      style: TextStyle(fontSize: 14),
                                      textDirection: TextDirection.ltr,
                                    ),
                                  ],
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    IconButton(
                                        onPressed: () {
                                          showModalBottomSheet(
                                              context: context,
                                              elevation: 20,
                                              isScrollControlled: true,
                                              backgroundColor: white,
                                              builder: (context) {
                                                return buildAdminPhoneModal(context, index);
                                              });
                                        },
                                        icon: Icon(
                                          Icons.add,
                                          color: Colors.green,
                                        )),
                                    IconButton(
                                        onPressed: () {
                                          viewModel.getAdminsPhones(index: index);
                                        },
                                        icon: Icon(
                                          Icons.delete,
                                          color: Colors.red,
                                        )),
                                  ],
                                ),
                              ],
                            );
                          },
                        ),
                      )
                    ],
                  ),
                  const SizedBox(
                    height: 24,
                  ),
                  InkWell(
                      onTap: () => viewModel.requestDeviceOTA(),
                      child: const Padding(
                        padding: EdgeInsets.symmetric(vertical: 16.0),
                        child: Text(
                          "بروزرسانی دستگاه",
                          style: TextStyle(color: dark_black, fontSize: 14),
                          textDirection: TextDirection.rtl,
                        ),
                      )),
                  InkWell(
                      onTap: () => Get.off(DeviceSelect(profiles: profiles)),
                      child: const Padding(
                        padding: EdgeInsets.symmetric(vertical: 16.0),
                        child: Text(
                          "مدیریت دستگاهها",
                          style: TextStyle(color: dark_black, fontSize: 14),
                          textDirection: TextDirection.rtl,
                        ),
                      )),
                  InkWell(
                      onTap: () {
                        CustomDialog(
                                title: 'ثبت ریموت جدید',
                                subTitle: 'بعد تایید در کنار دستگاه ریموت را ثبت کنید',
                                proceedCallBack: () {
                                  viewModel.addRemote();
                                },
                                pText: "تایید",
                                pColor: Colors.green,
                                cancelCallBack: () => Get.back(),
                                cText: 'انصراف')
                            .onWillPop();
                        // Get.to(RemoteManage(viewModel: viewModel,))
                      },
                      child: const Padding(
                        padding: EdgeInsets.symmetric(vertical: 16.0),
                        child: Text(
                          "ثبت ریموت",
                          style: TextStyle(color: dark_black, fontSize: 14),
                          textDirection: TextDirection.rtl,
                        ),
                      )),
                ],
              );
            }),
      ],
    );
  }

  Widget buildAdminPhoneModal(BuildContext context, int index) {
    return MyBottomSheet(
      title: "ثبت شماره مدیر ",
      body: Column(
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 4.0),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Container(
                      width: 300,
                      height: 68,
                      child: Directionality(
                        textDirection: TextDirection.rtl,
                        child: TextFormField(
                          controller: viewModel.phoneController,
                          keyboardType: TextInputType.phone,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 16,
                            color: grey,
                          ),
                          onChanged: (value) {},
                          maxLength: 11,
                          decoration: InputDecoration(
                            focusColor: grey,
                            //add prefix icon
                            // prefixIcon: const Icon(Icons.phone_android, color: blue),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10.0),
                              borderSide: BorderSide(color: blue),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: const BorderSide(color: blue, width: 1.0),
                              borderRadius: BorderRadius.circular(10.0),
                            ),
                            fillColor: blue,
                            hintText: "09123456789",
                            //make hint text
                            hintStyle: TextStyle(
                              color: Colors.black26,
                              fontSize: 16,
                              fontFamily: MyFont.regular,
                              fontWeight: FontWeight.w400,
                            ),
                            //create lable
                            labelText: "شماره سیمکارت",

                            //lable style
                            labelStyle: TextStyle(
                              color: grey,
                              fontSize: 16,
                              fontFamily: MyFont.regular,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                // Text(
                //   viewModel.device.relays![selectedRelay].label ?? "",
                //   style: const TextStyle(fontSize: 32, color: primary),
              ),
            ],
          ),
          SizedBox(
            height: 24,
          ),
        ],
      ),
      onCloseTap: () {
        viewModel.phoneController.clear();
        Navigator.pop(context);
      },
      onSubmit: () {
        print(viewModel.phoneController.text);
        if (viewModel.isLoading.value) {
          return;
        }
        if (viewModel.phoneController.text.length == 11 ) {
          String phone = "+98${viewModel.phoneController.text.substring(1)}";
          viewModel.getAdminsPhones(index: index, phone: phone);
          viewModel.phoneController.clear();

        }

        Navigator.pop(context);

        // viewModel.editLabel(selectedRelay);
      },
    );
  }
}

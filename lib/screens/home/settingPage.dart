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
    return ListView(
      shrinkWrap: true,
      children: [
        Align(
            alignment: Alignment.centerRight,
            child: Container(
              decoration: BoxDecoration(color: b3),

              child: Padding(
                padding: const EdgeInsets.only(right: 16.0, top: 8, bottom: 8, left: 24),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Icon(
                      Icons.settings_outlined,
                      size: 20,
                      color: black,
                    ),
                    Text(
                      "تنظیمات",
                      style: TextStyle( color: button_1, fontFamily: MyFont.bold),
                      textDirection: TextDirection.rtl,
                    ),
                  ],
                ),
              ),
            )),
        GetBuilder<HomeViewModel>(
            init: HomeViewModel(),
            builder: (context) {
              return ListView(
                shrinkWrap: true,

                padding: EdgeInsets.symmetric(horizontal: 16),
                children: [
                  // Divider(color: gradienr_2,height: 2,),
                  buildSettingRow(title: "سیستم تماس دستگاه با مدیر",onChange:  (v) => viewModel.toggleSetting(v,1),value:  viewModel.device.value.setting?.callOnAlert ?? false,icon:  Icons.call,

                  ),
                  Divider(color: gradienr_2,height: 2,),

                  buildSettingRow(
                  title:     "هشدارهای های سناریوها(تماس و پیامک)",onChange: (v) => viewModel.toggleSetting(v,2),value: viewModel.device.value.setting?.notifyScenarios ?? false,icon:Icons.notifications_active,
                  hint: "تماس و پبامک هایی که برای سناریوها تنظیم شده\u200cاند "
                  ),
                  Divider(color: gradienr_2,height: 2,),

                  buildSettingRow(
                      title:
                      "وایفای دستگاه",onChange: (v) => viewModel.toggleSetting(v,3),value:  viewModel.device.value.setting?.hasWifi ?? false,icon:Icons.wifi_outlined),
                  Divider(color: gradienr_2,height: 2,),

                  buildSettingRow(
                      title:
                      "شبکه سیم کارت دستگاه",onChange: (v) => viewModel.toggleSetting(v,4),value:  viewModel.device.value.setting?.hasGSM ?? false,icon:Icons.signal_cellular_alt,
                  ),
                  Divider(color: gradienr_2,height: 2,),

                  buildSettingRow(title:"اینترنت سیم کارت",onChange: (v) => viewModel.toggleSetting(v,5),value: viewModel.device.value.setting?.forceGPRS ?? false,icon:Icons.g_mobiledata_rounded,
                      hint: "در صورتیکه سیم کارت در دستگاه قرار داده اید و تمایل دارید از اینترنت شیکه سیم کارت استفاده شود  "

                  ),
                  Divider(color: gradienr_2,height: 2,),

                  buildSettingRow(title:"راه اندازی با وضعیت فعلی خروجی ها", onChange:(v) => viewModel.toggleSetting(v,6),value: viewModel.device.value.setting?.saveLastState ?? false,icon:Icons.refresh,
                      hint: "وضعیت فعلی خروجی ها ذخیره شده و در صورتیکه دستگاه به هر دلیلی خاموش شود در راه اندازی مجدد ، خروجی ها با شرایط ذخیره شده خواهند بود"

                  ),
                  Divider(color: gradienr_2,height: 2,),

                  Column(
                    children: [
                      InkWell(
                        onTap: () {
                          viewModel.getAdminsPhones();
                        },
                        child: Align(
                            alignment: Alignment.centerRight,
                            child: Padding(
                              padding: const EdgeInsets.only(top: 12.0),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(left: 16.0),
                                    child: Icon(viewModel.showPhones ? Icons.keyboard_arrow_down : Icons.keyboard_arrow_left, size: 28),
                                  ),
                                  const Row(
                                    children: [
                                      Text(
                                        "لیست مدیران این دستگاه",
                                        style: TextStyle(fontSize: 14, color: dark_black),
                                        textDirection: TextDirection.rtl,
                                      ),
                                      Padding(
                                        padding: EdgeInsets.only(left: 8.0),
                                        child: Icon(Icons.manage_accounts_rounded,color: dark_black,size: 20,),
                                      )
                                    ],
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
                          itemCount: viewModel.device.value.admins?.length ?? 0,
                          itemBuilder: (BuildContext context, int index) {
                            var item = viewModel.device.value.admins?[index];
                            return Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Text(
                                      "${index + 1}",
                                      style: const TextStyle(fontSize: 14),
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
                                        icon: const Icon(
                                          Icons.add,
                                          color: Colors.green,
                                        )),
                                    IconButton(
                                        onPressed: () {
                                          viewModel.getAdminsPhones(index: index);
                                        },
                                        icon: const Icon(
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
                  Divider(color: gradienr_2,height: 2,),



                  InkWell(
                      onTap: () {
                           viewModel.getRemotes();
                        Get.to(RemoteManage(viewModel: viewModel,));
                      },
                      child: const Padding(
                        padding: EdgeInsets.symmetric(vertical: 12.0),
                        child: Row(
                          mainAxisAlignment : MainAxisAlignment.end,
                          children: [
                            Text(
                              "مدیریت ریموت ها",
                              style: TextStyle(color: dark_black, fontSize: 14),
                              textDirection: TextDirection.rtl,
                            ),
                            Padding(
                              padding: EdgeInsets.only(left: 8.0),
                              child: Icon(Icons.settings_remote_rounded,color: dark_black,size: 20,),
                            )
                          ],
                        ),
                      )),
                  Divider(color: gradienr_2,height: 2,),


                  InkWell(
                      onTap: () => viewModel.requestDeviceOTA(),
                      child:Row(
                        mainAxisAlignment : MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              
                               Padding(
                                padding: EdgeInsets.only(right:8.0),
                                child: Icon(
                                    (viewModel.device.value.version??0) < (viewModel.model?.lastVersion??0)?
                                    Icons.download_for_offline_rounded :
                                    Icons.verified
                                    ,color: Colors.green,size: 20,),
                              )

                              ,
                              Text("${viewModel.device.value.version??0} نسخه",style: TextStyle(color:
                              (viewModel.device.value.version??0) == viewModel.model?.lastVersion?
                                  gr1 : sharp
                              ),),

                            ],
                          ),
                          const Row(
                            mainAxisAlignment : MainAxisAlignment.end,
                            children: [
                              const Padding(
                                padding: EdgeInsets.symmetric(vertical: 12.0),
                                child: Text(
                                  "بروزرسانی دستگاه",
                                  style: TextStyle(color: dark_black, fontSize: 14),
                                  textDirection: TextDirection.rtl,
                                ),
                              ),
                              Padding(
                                padding: EdgeInsets.only(left: 8.0),
                                child: Icon(Icons.security_update,color: dark_black,size: 20,),
                              )
                            ],
                          ),
                        ],
                      )),
                  Divider(color: gradienr_2,height: 2,),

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

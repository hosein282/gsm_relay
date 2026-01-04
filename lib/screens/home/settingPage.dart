import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gsm_relay/screens/remoteManage/remote_manage.dart';
import 'package:gsm_relay/utils/widgets/hint.dart';

import '../../data/constants/constants.dart';
import '../../data/models/relay/profile.dart';
import '../../utils/widgets/dialog.dart';
import '../../utils/widgets/font_family.dart';
import '../../utils/widgets/modal.dart';
import '../../utils/widgets/settingRow.dart';
import '../admins_manage/admins_manage.dart';
import '../register_device/profile_select.dart';
import 'home_viewmodel.dart';

class Settingpage extends StatelessWidget {
  Settingpage({required this.viewModel, required this.profiles, super.key});
  List<Profile> profiles;

  HomeViewModel viewModel;
  @override
  Widget build(BuildContext context) {
    GlobalKey adminsKey = GlobalKey();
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
                  const Divider(color: gradienr_2,height: 2,),

                  InkWell(
                      onTap: () async{
                        viewModel.getAdminsPhones();

                        Get.to(AdminsManage(viewModel: viewModel,));
                      },
                      child: Padding(
                        key: adminsKey,

                        padding: const EdgeInsets.symmetric(vertical: 12.0),
                        child: Row(
                          mainAxisAlignment : MainAxisAlignment.end,
                          children: [
                            Hint(
                              hint: "مدیریت شمارهای مجاز برای کنترل این دستگاه",
                              parentKey: adminsKey,
                            ),
                             Text(
                              "دسترسی مدیران دستگاه",
                              style: TextStyle(color: dark_black, fontSize: 14),
                              textDirection: TextDirection.rtl,
                            ),
                            const Padding(
                              padding: EdgeInsets.only(left: 8.0),
                              child: Icon(Icons.mobile_screen_share_rounded,color: dark_black,size: 20,),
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

}

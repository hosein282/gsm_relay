import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gsm_relay/screens/home/home_viewmodel.dart';
import 'package:gsm_relay/screens/register_device/sim_register_viewmodel.dart';
import 'package:gsm_relay/screens/register_device/wifi_setup.dart';
import 'package:gsm_relay/utils/widgets/dialog.dart';
import 'package:gsm_relay/utils/widgets/extensions.dart';
import 'package:gsm_relay/utils/widgets/hint.dart';
import '../../data/constants/constants.dart';
import '../../data/models/relay/model.dart';
import '../../data/models/relay/profile.dart';
import '../../utils/widgets/custom_painer.dart';
import '../../utils/widgets/font_family.dart';
import '../../utils/widgets/logo.dart';
import '../../utils/widgets/text_styles.dart';
import '../add_device/add_device.dart';
import '../home/home.dart';

class DeviceSelect extends StatelessWidget {
  DeviceSelect({required this.profiles,required this.sharedProfiles, super.key});
  List<Profile> profiles;
  List<Profile> sharedProfiles;
  SimRegisterViewModel viewModel = Get.put(SimRegisterViewModel());

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (c, v) {
        CustomDialog(
                title: 'خروج',
                subTitle: 'آیا قصد خروج از برنامه دارید؟',
                proceedCallBack: () {
                  exit(0);
                },
                cancelCallBack: () => Get.back(),
                cText: 'انصراف')
            .onWillPop();
      },
      child: Scaffold(
          backgroundColor: white_blue,
          // floatingActionButton: InkWell(
          //   onTap: ()=>                    Get.to(() => AddDevice())
          //   ,
          //   child: Container(
          //     padding: const EdgeInsets.symmetric(horizontal: 12),
          //     width: 140,
          //     height: 60,
          //     decoration: BoxDecoration(borderRadius: BorderRadius.circular(24),
          //     boxShadow: const [BoxShadow(color: gradienr_1,spreadRadius: 1,blurRadius: 10)],
          //     color: white,
          //     ),
          //     child: const Row(
          //       children: [
          //         Text("دستگاه جدید"),
          //         Icon(Icons.add)
          //       ],
          //     ),
          //   ),
          // ),
          body: Center(
              child: Container(
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height * .98,
                padding: const EdgeInsets.only(bottom: 4,top: 24),
                clipBehavior: Clip.antiAlias,
                decoration: const BoxDecoration(),
                child: Column(mainAxisAlignment: MainAxisAlignment.start, crossAxisAlignment: CrossAxisAlignment.center, children: [
                  const SizedBox(
                    height: 12,
                  ),

                  /// LOGO
                  Align(
                    alignment: Alignment.topCenter,
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 0.0, right: 32, left: 32),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                         Image.asset('asset/img/logo.png',height: 70,),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              // const Row(
                              //   mainAxisAlignment: MainAxisAlignment.end,
                              //   children: [
                              //     Text(
                              //       "خوش آمدید",
                              //       style: TextStyle(fontSize: 16, color: grey),
                              //     ),
                              //
                              //     // Text(" : شماره کاربر ",style: TextStyle(fontSize: 15,color: base),),
                              //   ],
                              // ),
                              // const SizedBox(
                              //   height: 24,
                              // ),
                              Row(

                                children: [
                                  IconButton(
                                    onPressed: () {
                                      CustomDialog(
                                          title: 'خروج',
                                          subTitle: 'آیا از حساب کاربری خارج می شوید؟',
                                          proceedCallBack: () {
                                            viewModel.signOut();
                                          },
                                          cancelCallBack: () => Get.back(),
                                          cText: 'انصراف')
                                          .onWillPop();
                                    },
                                    icon: const Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        // Text('خروج از حساب کاربری',style: TextStyle(fontSize: 15,color: base),),
                                        // SizedBox(width: 8,),
                                        Icon(
                                          Icons.logout,
                                          color: primary,
                                        ),
                                      ],
                                    ),
                                  ),
                                  GetBuilder<SimRegisterViewModel>(
                                    init: SimRegisterViewModel(),
                                    builder: (v) {
                                      return Column(
                                        crossAxisAlignment: CrossAxisAlignment.end,
                                        children: [
                                          Text("نام کاربری"),
                                          Text("${v.user?.phone??" "}"),
                                        ],
                                      );
                                    }
                                  ),
                                ],
                              ),
                              Row(
                                children: [

                                  Text(
                                    (DateTime.now().millisecondsSinceEpoch ~/ 1000).localDateTime(),
                                    style: TextStyle(fontSize: 10, color: grey),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  // const Divider(
                  //   color: base,
                  //   height: 4,
                  //   indent: 26,
                  //   endIndent: 26,
                  // ),
                  const SizedBox(
                    height: 12,
                  ),
                  // if (profiles.isNotEmpty)
                  Container(
                    width: MediaQuery.of(context).size.width*.97,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(color: white,
                        border: Border.all(color: gradienr_5),
                        borderRadius: BorderRadius.circular(35)
                    ),
                    child: TabBar(
                        enableFeedback: true,
                        automaticIndicatorColorAdjustment: false,
                        indicatorWeight: 1,
                        indicator: BoxDecoration(
                          color: button_1,
                          borderRadius:  BorderRadius.circular(24),
                          boxShadow: [BoxShadow(color: gradienr_1,blurRadius: 4,spreadRadius: 0.5)]
                          ,
                          // border: Border.all(color: black)
                        ),
                        onTap: (p) {
                          // viewModel.tabIndex.value = p;
                        },
                        // labelColor: black,
                        unselectedLabelColor: grey,
                        labelColor: base,
                        labelStyle: TextStyle(fontFamily: MyFont.bold),
                        overlayColor: const WidgetStatePropertyAll(base),
                        indicatorPadding: const EdgeInsets.symmetric(horizontal: 4,vertical: 4),
                        padding: const EdgeInsets.symmetric(horizontal: 0,vertical: 0),
                        dividerColor: Colors.transparent,
                        indicatorColor:black,
                        dividerHeight: 0,
                        // labelStyle: TextStyle(color: button_1, fontFamily: MyFont.bold),
                        // dividerColor: white,
                        indicatorSize: TabBarIndicatorSize.tab,
                        tabAlignment: TabAlignment.fill,
                        controller: viewModel.tabController,
                        tabs: [
                      Tab(child:  Row(
                        mainAxisAlignment: MainAxisAlignment.center,

                        children: [
                          Hint(hint:  "دستگاههایی که با شما به اشتراک گذاشته شده اینجا نمایش داده می شود",iconColor: base2,),
                          Text("دستگاه های دیگران")
                        ],
                      )),
                          Tab(child:  Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Hint(hint:  "دستگاههایی که شما ثبت کرده اید اینجا نمایش داده می شود",iconColor: base2,),
                              Text("دستگاه های من")
                            ],
                          )),


                    ]),
                  ),
                  Expanded(
                    child: TabBarView(

                        controller: viewModel.tabController,
                        children: [

                          /// shared Devices
                          ListView.builder(
                              padding: const EdgeInsets.symmetric(horizontal: 24,vertical: 8),
                              shrinkWrap: true,
                              itemCount: sharedProfiles.length,
                              itemBuilder: (c,index){

                                final e = sharedProfiles[index];
                                return InkWell(
                                  onTap: () {
                                    Get.to(() => Home(device: e, profiles:sharedProfiles));
                                  },
                                  child: Container(
                                    margin: const EdgeInsets.symmetric(vertical: 4),
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                          colors: [button_2.withValues(alpha: 0.8), button_2.withValues(alpha: 0.52), button_2.withValues(alpha: 0.7)],
                                          begin: const Alignment(-1, -1),
                                          end: const Alignment(1, 1)),
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    height: 220,
                                    width: 340,
                                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                                    alignment: Alignment.center,
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                      crossAxisAlignment: CrossAxisAlignment.end,
                                      children: [
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            PopupMenuButton(
                                              itemBuilder: (BuildContext context) {
                                                return [
                                                  PopupMenuItem(
                                                      onTap: () {
                                                        Get.to(WifiRegister(isUpdate: true,deviceModel: Model(name: e.model ?? "G84-TR")));
                                                      },
                                                      child: Row(
                                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                        children: [
                                                          const Icon(
                                                            Icons.settings,
                                                            color: button_4,
                                                            size: 18,
                                                          ),
                                                          Text(
                                                            "تنظیمات",
                                                            style: descStyle.copyWith(color: button_4, fontSize: 14),
                                                          ),
                                                        ],
                                                      )),
                                                  PopupMenuItem(
                                                      onTap: () {
                                                        viewModel.removeDeviceData(e.mac ?? "");
                                                        profiles.removeWhere((l) => e.mac == l.mac);
                                                        viewModel.update();
                                                      },
                                                      child: Row(
                                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                        children: [
                                                          const Icon(
                                                            Icons.delete_forever,
                                                            color: primary,
                                                            size: 18,
                                                          ),
                                                          Text(
                                                            "حذف",
                                                            style: descStyle.copyWith(color: primary, fontSize: 14),
                                                          ),
                                                        ],
                                                      ))
                                                ];
                                              },
                                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                              child: const Icon(
                                                Icons.more_vert,
                                                color: base,
                                                size: 24,
                                              ),
                                            ),
                                            Row(
                                              children: [
                                                Column(
                                                  mainAxisAlignment: MainAxisAlignment.start,
                                                  crossAxisAlignment: CrossAxisAlignment.end,
                                                  children: [
                                                    Text("نام دستگاه", style: titleStyle),
                                                    Text(e.label ?? "", style: descStyle.copyWith(fontSize: 24, fontWeight: FontWeight.w500)),
                                                  ],
                                                ),
                                                SizedBox(width: 12,),
                                                Column(
                                                  mainAxisAlignment: MainAxisAlignment.start,
                                                  crossAxisAlignment: CrossAxisAlignment.end,
                                                  children: [
                                                    Text("مالک دستگاه", style: titleStyle),
                                                    Text(e.owner ?? "", style: descStyle.copyWith(fontSize: 24, fontWeight: FontWeight.w500)),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                        Row(
                                          children: [
                                            Expanded(
                                              flex: 1,
                                              child: Column(
                                                mainAxisAlignment: MainAxisAlignment.start,
                                                crossAxisAlignment: CrossAxisAlignment.end,
                                                children: [
                                                  Text(
                                                    "آخرین بروزرسانی",
                                                    style: titleStyle.copyWith(fontSize: 10, fontWeight: FontWeight.w600),
                                                    textAlign: TextAlign.right,
                                                  ),
                                                  Text(e.connected?.localDateTime() ?? "-", style: titleStyle.copyWith(fontSize: 10), textAlign: TextAlign.right),
                                                ],
                                              ),
                                            ),
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.end,
                                                children: [
                                                  Text("مدل", style: titleStyle),
                                                  Text(e.model ?? "", style: descStyle),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            // const SizedBox(),
                                            Expanded(
                                              flex: 2,
                                              child: Column(
                                                mainAxisAlignment: MainAxisAlignment.start,
                                                crossAxisAlignment: CrossAxisAlignment.center,
                                                children: [
                                                  Text("وضعیت اتصال", style: titleStyle),
                                                  Text("${e.net == 1? "WIFI" : e.net == 2 ? "GSM" :"-"}", style: descStyle.copyWith(fontSize: 20)),
                                                ],
                                              ),
                                            ),
                                            Expanded(
                                              flex: 2,
                                              child: Column(
                                                mainAxisAlignment: MainAxisAlignment.start,
                                                crossAxisAlignment: CrossAxisAlignment.center,
                                                children: [
                                                  Text("تعداد ورودی", style: titleStyle),
                                                  Text(((e.inStates?.length??1)/2).toInt().toString() ?? "0", style: descStyle),
                                                ],
                                              ),
                                            ),
                                            Expanded(
                                              flex: 2,
                                              child: Column(
                                                mainAxisAlignment: MainAxisAlignment.start,
                                                crossAxisAlignment: CrossAxisAlignment.center,
                                                children: [
                                                  Text("تعداد کلید", style: titleStyle),
                                                  Text(((e.outStates?.length??1)/2).toInt().toString() ?? "0", style: descStyle),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              }),
                          /// My Devices

                      ListView.builder(
                          padding: const EdgeInsets.symmetric(horizontal: 24,vertical: 12),
                          shrinkWrap: true,
                          itemCount: profiles.length+1,
                          itemBuilder: (c,index){
                            if(index == profiles.length) {
                              return InkWell(
                                onTap: ()=> Get.to(() => AddDevice()),
                                child: Container(
                                  margin: const EdgeInsets.symmetric(vertical: 8),
                                  decoration: BoxDecoration(
                                    color: black.withAlpha(40),
                                    // border: Border.all(color: grey,
                                    // ),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  height: 220,
                                  width: 340,
                                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                                  alignment: Alignment.center,
                                  child: const Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(Icons.add,size: 40,color: grey,),
                                      Text("دستگاه جدید",style: TextStyle(color: grey,),),
                                    ],
                                  ),
                                ),
                              );
                            }
                            final e = profiles[index];
                            return InkWell(
                              onTap: () {
                                Get.to(() => Home(device: e, profiles: profiles));
                              },
                              child: Container(
                                margin: const EdgeInsets.symmetric(vertical: 4),
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                      colors: [black.withValues(alpha: 0.8), black.withValues(alpha: 0.52), black.withValues(alpha: 0.7)],
                                      begin: const Alignment(-1, -1),
                                      end: const Alignment(1, 1)),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                height: 220,
                                width: 340,
                                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                                alignment: Alignment.center,
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        PopupMenuButton(
                                          itemBuilder: (BuildContext context) {
                                            return [
                                              PopupMenuItem(
                                                padding: EdgeInsets.only(right: 16,left: 16),

                                                  onTap: () {
                                                    Get.to(WifiRegister(isUpdate: true,deviceModel: Model(name: e.model ?? "G84-TR")));
                                                  },
                                                  child: Row(
                                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                    children: [
                                                      const Icon(
                                                        Icons.settings,
                                                        color: button_4,
                                                        size: 18,
                                                      ),
                                                      Text(
                                                        "تنظیمات",
                                                        style: descStyle.copyWith(color: button_4, fontSize: 14),
                                                      ),
                                                    ],
                                                  )),
                                              PopupMenuItem(
                                                  onTap: () {
                                                    viewModel.removeDeviceData(e.mac ?? "");
                                                    profiles.removeWhere((l) => e.mac == l.mac);

                                                    viewModel.update();
                                                  },
                                                  child: Row(
                                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                    children: [
                                                      const Icon(
                                                        Icons.delete_forever,
                                                        color: primary,
                                                        size: 18,
                                                      ),
                                                      Text(
                                                        "حذف",
                                                        style: descStyle.copyWith(color: primary, fontSize: 14),
                                                      ),
                                                    ],
                                                  ))
                                            ];
                                          },
                                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                          child: const Padding(
                                            padding: EdgeInsets.only(right:32.0,left: 0,bottom: 16),
                                            child: Icon(
                                              Icons.more_vert,
                                              color: base,
                                              size: 24,
                                            ),
                                          ),
                                        ),
                                        Column(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          crossAxisAlignment: CrossAxisAlignment.end,
                                          children: [
                                            Text("نام دستگاه", style: titleStyle),
                                            Text(e.label ?? "", style: descStyle.copyWith(fontSize: 24, fontWeight: FontWeight.w500)),
                                          ],
                                        ),
                                      ],
                                    ),
                                    Row(
                                      children: [
                                        Expanded(
                                          flex: 1,
                                          child: Column(
                                            mainAxisAlignment: MainAxisAlignment.start,
                                            crossAxisAlignment: CrossAxisAlignment.end,
                                            children: [
                                              Text(
                                                "آخرین بروزرسانی",
                                                style: titleStyle.copyWith(fontSize: 10, fontWeight: FontWeight.w600),
                                                textAlign: TextAlign.right,
                                              ),
                                              Text(e.connected?.localDateTime() ?? "-", style: titleStyle.copyWith(fontSize: 10), textAlign: TextAlign.right),
                                            ],
                                          ),
                                        ),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.end,
                                            children: [
                                              Text("مدل", style: titleStyle),
                                              Text(e.model ?? "", style: descStyle),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        // const SizedBox(),
                                        Expanded(
                                          flex: 2,
                                          child: Column(
                                            mainAxisAlignment: MainAxisAlignment.start,
                                            crossAxisAlignment: CrossAxisAlignment.center,
                                            children: [
                                              Text("وضعیت اتصال", style: titleStyle),
                                              Text("${e.net == 1? "WIFI" : e.net == 2 ? "GSM" :"-"}", style: descStyle.copyWith(fontSize: 20)),
                                            ],
                                          ),
                                        ),
                                        Expanded(
                                          flex: 2,
                                          child: Column(
                                            mainAxisAlignment: MainAxisAlignment.start,
                                            crossAxisAlignment: CrossAxisAlignment.center,
                                            children: [
                                              Text("تعداد ورودی", style: titleStyle),
                                              Text(((e.inStates?.length??1)/2).toInt().toString() ?? "0", style: descStyle),
                                            ],
                                          ),
                                        ),
                                        Expanded(
                                          flex: 2,
                                          child: Column(
                                            mainAxisAlignment: MainAxisAlignment.start,
                                            crossAxisAlignment: CrossAxisAlignment.center,
                                            children: [
                                              Text("تعداد کلید", style: titleStyle),
                                              Text(((e.outStates?.length??1)/2).toInt().toString() ?? "0", style: descStyle),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                    Align(
                                        alignment: Alignment.centerLeft,
                                        child: SizedBox(
                                      height: 8,
                                      child: Text("S/N : ${(e.mac??" ").replaceAll(":", "")}",style: TextStyle(fontFamily: MyFont.roboto,color: grey,fontSize: 8),),
                                    ))
                                  ],
                                ),
                              ),
                            );
                          }),


                    ]),
                  ),
                  // else
                  //   Center(
                  //     child: Column(
                  //       mainAxisAlignment: MainAxisAlignment.center,
                  //       children: [
                  //   // Icon (Icons.router_rounded,size: 90,color: grey,),
                  //         Text(
                  //           'دستگاهی ثبت نشده',
                  //           style: TextStyle(color: grey),
                  //         ),

                        // ],
                      // ),
                    // ),
                ]),
              ))),
    );
  }
}

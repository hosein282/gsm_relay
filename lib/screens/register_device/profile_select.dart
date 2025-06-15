import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gsm_relay/screens/home/home_viewmodel.dart';
import 'package:gsm_relay/screens/register_device/sim_register_viewmodel.dart';
import 'package:gsm_relay/screens/register_device/wifi_setup.dart';
import 'package:gsm_relay/utils/widgets/dialog.dart';
import 'package:gsm_relay/utils/widgets/extensions.dart';
import '../../data/constants/constants.dart';
import '../../data/models/relay/model.dart';
import '../../data/models/relay/profile.dart';
import '../../utils/widgets/custom_painer.dart';
import '../../utils/widgets/logo.dart';
import '../../utils/widgets/text_styles.dart';
import '../add_device/add_device.dart';
import '../home/home.dart';

class DeviceSelect extends StatelessWidget {
  DeviceSelect({required this.profiles, super.key});
  List<Profile> profiles;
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
          floatingActionButton: InkWell(
            onTap: ()=>                    Get.to(() => AddDevice())
            ,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              width: 140,
              height: 60,
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(24),
              boxShadow: const [BoxShadow(color: gradienr_1,spreadRadius: 1,blurRadius: 10)],
              color: white,
              ),
              child: const Row(
                children: [
                  Text("دستگاه جدید"),
                  Icon(Icons.add)
                ],
              ),
            ),
          ),
          body: Center(
              child: Container(
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height * .9,
                padding: const EdgeInsets.only(bottom: 76),
                clipBehavior: Clip.antiAlias,
                decoration: const BoxDecoration(),
                child: Column(mainAxisAlignment: MainAxisAlignment.start, crossAxisAlignment: CrossAxisAlignment.center, children: [
                  const SizedBox(
                    height: 20,
                  ),

                  /// LOGO
                  Align(
                    alignment: Alignment.topCenter,
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 0.0, right: 32, left: 32),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                         Image.asset('asset/img/logo.png',height: 70,),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Text(
                                    "خوش آمدید",
                                    style: TextStyle(fontSize: 16, color: grey),
                                  ),

                                  // Text(" : شماره کاربر ",style: TextStyle(fontSize: 15,color: base),),
                                ],
                              ),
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
                                      return Text("کاربر ${v.user?.phone??" "}");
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
                    height: 8,
                  ),
                  // if (profiles.isNotEmpty)
                   ListView.builder(
                     padding: EdgeInsets.symmetric(horizontal: 24),
                     shrinkWrap: true,
                       itemCount: profiles.length,
                       itemBuilder: (c,index){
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
                           ],
                         ),
                       ),
                     );
                   })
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

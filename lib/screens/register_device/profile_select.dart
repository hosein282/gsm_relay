import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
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
                subTitle: 'آیا از برنامه خارج می شوید',
                proceedCallBack: () {
                  exit(0);
                },
                cancelCallBack: () => Get.back(),
                cText: 'انصراف')
            .onWillPop();
      },
      child: Scaffold(
          backgroundColor: gradienr_2,
          body: Center(
              child: Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.topCenter,
            children: [
              Positioned(
                top: 0,
                child: CustomPaint(
                  painter: RCustomPainter(color: bg2),
                  child: Container(
                    width: MediaQuery.of(context).size.width,
                    height: MediaQuery.of(context).size.height * .9,
                    padding: const EdgeInsets.only(bottom: 76),
                    clipBehavior: Clip.antiAlias,
                    decoration: const BoxDecoration(),
                    child: Column(mainAxisAlignment: MainAxisAlignment.end, crossAxisAlignment: CrossAxisAlignment.center, children: [
                      const SizedBox(
                        height: 60,
                      ),

                      /// LOGO
                      Align(
                        alignment: Alignment.topCenter,
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 0.0, right: 32, left: 32),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              buidLogoWidget(
                                height: 90,
                                color: base,
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      Text(
                                        "خوش آمدید",
                                        style: TextStyle(fontSize: 16, color: base),
                                      ),

                                      // Text(" : شماره کاربر ",style: TextStyle(fontSize: 15,color: base),),
                                    ],
                                  ),
                                  SizedBox(
                                    height: 24,
                                  ),
                                  Row(
                                    children: [
                                      IconButton(
                                        onPressed: () {
                                          CustomDialog(
                                                  title: 'خروج',
                                                  subTitle: 'آیا از حساب کاربری خارج می شوید',
                                                  proceedCallBack: () {
                                                    viewModel.signOut();
                                                  },
                                                  cancelCallBack: () => Get.back(),
                                                  cText: 'انصراف')
                                              .onWillPop();
                                        },
                                        icon: Row(
                                          mainAxisAlignment: MainAxisAlignment.end,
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
                                      Text(
                                        (DateTime.now().millisecondsSinceEpoch ~/ 1000).localDateTime(),
                                        style: TextStyle(fontSize: 10, color: base),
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
                      Spacer(),
                      const SizedBox(
                        height: 8,
                      ),
                      if (profiles.isNotEmpty)
                        ...profiles.map((e) {
                          return InkWell(
                            onTap: () {
                              Get.to(() => Home(device: e, profiles: profiles));
                            },
                            child: Container(
                              margin: const EdgeInsets.symmetric(vertical: 4),
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                    colors: [white.withValues(alpha: 0.15), white.withValues(alpha: 0.05), white.withValues(alpha: 0.15)],
                                    begin: Alignment(-1, -1),
                                    end: Alignment(1, 1)),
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
                                                  Get.to(WifiRegister(deviceModel: Model(name: e.model)));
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
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Text("مدل", style: titleStyle),
                                      Text(e.model ?? "", style: descStyle),
                                    ],
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      // const SizedBox(),
                                      Expanded(
                                        flex: 1,
                                        child: Column(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          crossAxisAlignment: CrossAxisAlignment.center,
                                          children: [
                                            Text(
                                              "آخرین بروزرسانی",
                                              style: titleStyle.copyWith(fontSize: 10, fontWeight: FontWeight.w600),
                                              textAlign: TextAlign.center,
                                            ),
                                            Text(e.lastUpdate?.localDateTime() ?? "-", style: titleStyle.copyWith(fontSize: 12), textAlign: TextAlign.center),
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
                                            Text(e.inStates?.length.toString() ?? "0", style: descStyle),
                                          ],
                                        ),
                                      ),
                                      Expanded(
                                        flex: 1,
                                        child: Column(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          crossAxisAlignment: CrossAxisAlignment.center,
                                          children: [
                                            Text("تعداد کلید", style: titleStyle),
                                            Text(e.outStates?.length.toString() ?? "0", style: descStyle),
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
                      else
                        Text(
                          'یک دستگاه جدید اضافه کنید',
                          style: TextStyle(color: base),
                        ),
                    ]),
                  ),
                ),
              ),
              Positioned(
                top: MediaQuery.of(context).size.height * .9 - 54,
                child: InkWell(
                  onTap: () {
                    Get.to(() => AddDevice());
                  },
                  child: Container(
                    alignment: Alignment.center,
                    width: 108,
                    height: 108,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: button_1, width: 4),
                      color: gradienr_2,
                      // boxShadow: [
                      //   BoxShadow(
                      //     color: Colors.black26,
                      //     blurRadius: 10,
                      //   ),
                      // ],
                    ),
                    child: Text(
                      "+",
                      style: TextStyle(color: button_1, fontSize: 80),
                    ),
                  ),
                ),
              ),
            ],
          ))),
    );
  }
}

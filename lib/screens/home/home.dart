import 'dart:io';
import 'package:eghame/screens/home/chart.dart';
import 'package:eghame/screens/home/profilePage.dart';
import 'package:eghame/screens/home/scenarioPage.dart';
import 'package:eghame/screens/home/settingPage.dart';
import 'package:eghame/utils/routing/navigation.dart';
import 'package:eghame/utils/widgets/extensions.dart';
import 'package:eghame/utils/widgets/text_styles.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import '../../data/constants/constants.dart';
import '../../utils/widgets/dialog.dart';

import '../../utils/widgets/font_family.dart';
import '../../utils/widgets/hint.dart';
import '../../utils/widgets/pwa_install_dialog.dart';
import '../../utils/widgets/snack_bar.dart';
import 'base.dart';
import 'campaign_manager.dart';
import 'history.dart';
import 'home_viewmodel.dart';
import 'package:web/web.dart' as web;

class Home extends StatelessWidget {
  Home({super.key});

  // List<Relay> stats = [];
  HomeViewModel viewModel = Get.put(HomeViewModel());
  bool quit = false;

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (r, c) {
        // if(!quit){
        //   quit = true;
        //   showDialog(context: context, builder: (context){
        //     return Container(
        //       alignment: Alignment(0.0,0.1),
        //       color: Colors.black38,
        //       child: Text("برای خروج دکمه بازگشت را بزنید",style: descStyle,),
        //     );
        //   });
        // }else{
        //   exit(0);
        // }
        //
        // Future.delayed(const Duration(seconds: 2),(){
        //   quit = false;
        //   Navigator.pop(context);
        // });
      },
      child: GestureDetector(
        onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
        child: Scaffold(
          bottomNavigationBar: navBar(viewModel: viewModel),
          extendBodyBehindAppBar: false,
          resizeToAvoidBottomInset: false,
          bottomSheet: showInstallBottomSheet(),
          drawer: drawer(),
          body:

              /// Home
              Container(
            color: white,
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,
            child: Obx(
              () => IndexedStack(
                index: viewModel.selectedPage.value,
                // shrinkWrap: true,
                // physics: const NeverScrollableScrollPhysics(),
                children: [

                  ProfilePage(viewModel: viewModel),

                  /// setting

                  BasePage(
                    viewModel: viewModel,
                  ),


                  /// home

                  Chart(
                    viewModel: viewModel,
                  ),

                  if(viewModel.user.value.role == "CAMPAIGN_MANAGER")
                  CampaignManager(),

                ],
              ),
            ),
          ),
        ),
      ),
    );
  }



  Container drawer() {
    return Container(
      color: base,
      width: 310,
      height: 800,
      child: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 24, right: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                /// name and refresh
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Row(
                      children: [
                        Obx(
                          () => Text(
                            "دستگاه هوشمند",
                            style: TextStyle(color: button_1, fontSize: 18, fontFamily: MyFont.bold),
                            textAlign: TextAlign.right,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      width: 240,
                      height: 16,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          GetBuilder<HomeViewModel>(
                              init: HomeViewModel(),
                              builder: (v) {
                                return Text("-", style: TextStyle(color: text, fontSize: 10), textDirection: TextDirection.rtl);
                              }),
                          InkWell(
                            onTap: () async {},
                            child: Row(
                              children: [
                                Text("بروزرسانی", style: TextStyle(color: text, fontSize: 10), textDirection: TextDirection.rtl),
                                Icon(
                                  Icons.refresh,
                                  color: text,
                                  size: 20,
                                )
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  ],
                ),

                /// profile
                InkWell(
                  onTap: () {},
                  child: Container(
                      margin: EdgeInsets.only(left: 8),
                      decoration: BoxDecoration(shape: BoxShape.circle, color: black),
                      width: 52,
                      padding: EdgeInsets.all(8),
                      child: SvgPicture.asset(
                        'asset/img/person.svg',
                        width: 30,
                        height: 30,
                        color: white,
                      )),
                ),
              ],
            ),
          ),
          menu_item("تنظیمات"),
          menu_item(" + ثبت دستگاه جدید"),
        ],
      ),
    );
  }

  Widget menu_item(String title) => InkWell(
        onTap: () {},
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Text(
            title,
            style: TextStyle(fontSize: 20, color: dark_black),
            textDirection: TextDirection.rtl,
          ),
        ),
      );

  Padding buildRowDetail({required String title, required String desc}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(desc, style: TextStyle(color: grey, fontFamily: MyFont.bold), textDirection: TextDirection.rtl),
          Text(title, style: TextStyle(color: dark_black, fontFamily: MyFont.bold), textDirection: TextDirection.rtl),
        ],
      ),
    );
  }

  Widget showInstallBottomSheet() {
    final ua = web.window.navigator.userAgent.toLowerCase();
    final bool isiOS = ua.contains("iphone") || ua.contains("ipad");

    return Obx(
      () => viewModel.firstEnter.value
          ? BottomSheet(
              elevation: 8,
              showDragHandle: false,
              enableDrag: false,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(6.0)),
              ),
              onClosing: () {},
              builder: (BuildContext context) {
                return Container(
                    decoration: BoxDecoration(borderRadius: BorderRadius.circular(8)),
                    height: 54,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 6.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          IconButton(
                              color: Colors.black,
                              style: ButtonStyle(
                                backgroundColor: WidgetStatePropertyAll(Colors.black),
                                shape: WidgetStatePropertyAll<OutlinedBorder>(RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(8))),
                              ),
                              onPressed: () async {
                                viewModel.firstEnter.value = false;
                                PwaInstallSheet.show(context);
                              },
                              icon: Row(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(right: 6.0),
                                    child: Text(
                                      "نصب کنید",
                                      style: TextStyle(color: Colors.white),
                                    ),
                                  ),
                                  Icon(
                                    isiOS ? Icons.apple : Icons.android,
                                    color: Colors.white,
                                    size: 16,
                                  ),
                                ],
                              )),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    "وب اپلیکیشن",
                                    style: TextStyle(color: Colors.black, fontSize: 14, fontFamily: MyFont.bold),
                                  ),
                                  Text(
                                    "گروه مردمی اقامه غدیر",
                                    style: TextStyle(color: Colors.black87, fontSize: 13),
                                  ),
                                ],
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 4),
                                child: Container(
                                  clipBehavior: Clip.antiAlias,
                                  decoration: BoxDecoration(
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.white12,
                                        spreadRadius: 2,
                                        blurRadius: 5,
                                      )
                                    ],
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Image.asset(
                                    "asset/img/logo.png",
                                    height: 42,
                                    width: 42,
                                  ),
                                ),
                              ),
                              IconButton(
                                  onPressed: () async {
                                    viewModel.firstEnter.value = false;
                                  },
                                  icon: Icon(
                                    Icons.cancel,
                                    color: Colors.black38,
                                  ))
                            ],
                          )
                        ],
                      ),
                    ));
              },
            )
          : SizedBox(),
    );
  }
}

class buildInfo extends StatelessWidget {
  buildInfo({
    required this.text,
    this.icon,
    this.color,
    this.hPadding,
    this.align,
    super.key,
  });

  String text;
  IconData? icon;
  MainAxisAlignment? align;
  Color? color;
  double? hPadding;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.0, horizontal: hPadding ?? 0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: align ?? MainAxisAlignment.end,
        children: [
          Padding(
            padding: EdgeInsets.only(right: 8.0),
            child: Container(
              child: Text(
                text,
                maxLines: 4,
                style: TextStyle(color: color ?? grey, fontSize: 12),
                textAlign: TextAlign.right,
                textDirection: TextDirection.rtl,
              ),
            ),
          ),
          Icon(
            icon ?? Icons.info_outline,
            color: dark_blue,
            size: 20,
          ),
        ],
      ),
    );
  }
}

class navBar extends StatelessWidget {
  navBar({
    super.key,
    required this.viewModel,
  });

  final HomeViewModel viewModel;

  TextStyle selected = const TextStyle(color: white, fontSize: 16);
  TextStyle unSelected = const TextStyle(color: base, fontSize: 16);
  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Container(
        height: kBottomNavigationBarHeight + 18,
        alignment: Alignment.center,
        decoration: const BoxDecoration(
            color: navbar,
            borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
            boxShadow: [BoxShadow(color: gradienr_1, blurRadius: 10, spreadRadius: 3)]),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            /// Manager

            if(viewModel.user.value.role == "CAMPAIGN_MANAGER")
              InkWell(
                onTap: () {
                  viewModel.selectedPage.value =3;
                },
                child: SizedBox(
                  width: 60,
                  height: 40,
                  child: AnimatedScale(
                    scale: viewModel.selectedPage.value == 3 ? 1.1 : 1.0,
                    duration: Duration(milliseconds: 300),
                    curve: Curves.easeOut,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Icon(
                          Icons.manage_accounts,
                          color: viewModel.selectedPage.value == 3 ? button_1 : grey,
                          size: 26,
                        ),
                        const Text(
                          "مدیریت",
                          style: TextStyle(color: grey, fontSize: 10),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                )),

            /// History
            InkWell(
                onTap: () {
                  viewModel.selectedPage.value = 2;
                },
                child: SizedBox(
                  width: 60,
                  height: 40,
                  child: AnimatedScale(
                    scale: viewModel.selectedPage.value == 2 ? 1.1 : 1.0,
                    duration: Duration(milliseconds: 300),
                    curve: Curves.easeOut,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Icon(
                          Icons.bar_chart,
                          color: viewModel.selectedPage.value == 2 ? button_1 : grey,
                          size: 26,
                        ),
                        const Text(
                          "آمار",
                          style: TextStyle(color: grey, fontSize: 10),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                )),

            /// Home

            InkWell(
                onTap: () {
                  // viewModel.widgetStatesController.update(WidgetState.pressed, true);
                  // Future.delayed(Duration(milliseconds: 900),(){
                  //   viewModel.widgetStatesController.value.clear();
                  //
                  //   viewModel.widgetStatesController.update(WidgetState.disabled, true);
                  // });

                  viewModel.selectedPage.value = 1;
                },
                child: SizedBox(
                    width: 60,
                    child: AnimatedScale(
                      scale: viewModel.selectedPage.value == 1 ? 1.1 : 1.0,
                      duration: Duration(milliseconds: 300),
                      curve: Curves.easeOut,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.campaign,
                            color: viewModel.selectedPage.value == 1 ? button_1 : grey,
                            size: 26,
                          ),
                          const Text(
                            "پویش ها",
                            style: TextStyle(color: grey, fontSize: 10),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ))),

            /// Profile

            InkWell(
              onTap: () {
                viewModel.selectedPage.value = 0;
              },
              child: SizedBox(
                width: 60,
                child: AnimatedScale(
                  scale: viewModel.selectedPage.value == 0 ? 1.1 : 1.0,
                  duration: Duration(milliseconds: 300),
                  curve: Curves.easeOut,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SvgPicture.asset(
                        "asset/img/person.svg",
                        height: viewModel.selectedPage.value == 0 ? 28 : 24,
                        width: 20,
                      ),
                      const Text(
                        "حساب کاربری",
                        style: TextStyle(color: grey, fontSize: 10),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:gsm_relay/data/constants/constants.dart';
import 'package:gsm_relay/screens/home/home_viewmodel.dart';
import 'package:gsm_relay/screens/home/profilePage.dart';
import 'package:gsm_relay/screens/home/scenarioPage.dart';
import 'package:gsm_relay/screens/home/settingPage.dart';
import 'package:gsm_relay/utils/widgets/extensions.dart';
import 'package:gsm_relay/utils/widgets/font_family.dart';
import 'package:gsm_relay/utils/widgets/snack_bar.dart';
import '../../data/models/relay/profile.dart';
import '../../utils/widgets/dialog.dart';

import 'controlPanel.dart';

class Home extends StatelessWidget {
  Home({required this.device, required this.profiles, super.key}) {
    // stats = device.relays!;
    viewModel.device.value = device;
    viewModel.profiles = profiles;
  }
  Profile device;
  List<Profile> profiles;
  // List<Relay> stats = [];

  HomeViewModel viewModel = Get.put(HomeViewModel());

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (r, c) {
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
      child: GestureDetector(
        onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
        child: Scaffold(
          appBar: myAppBar(
            viewModel: viewModel,
          ),
          bottomNavigationBar: navBar(viewModel: viewModel),
          resizeToAvoidBottomInset: false,
          body:

              /// Home
              Container(
            color: myWhite,
            child: Center(
                child: ListView(
              // physics: const NeverScrollableScrollPhysics(),
              children: [
                SizedBox(
                  height: MediaQuery.of(context).size.height - 110 ,
                  child: Obx(
                    () => Column(
                      children: viewModel.selectedPage.value == 0
                          ? [
                              /// setting
                              Settingpage(
                                viewModel: viewModel,
                                profiles: profiles,
                              )
                            ]
                          :
                      viewModel.selectedPage.value == 1
                          ?
                      [ScenarioPage(viewModel: viewModel)] :
                          /// home

                          viewModel.selectedPage.value == 2
                              ? [ControlPanel(viewModel: viewModel)]
                              :

                              /// profiles 0
                              [
                                  ProfilePage(
                                    viewModel: viewModel,
                                    device: device,
                                  )
                                ],
                    ),
                  ),
                )
              ],
            )),
          ),
        ),
      ),
    );
  }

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
              width: MediaQuery.of(context).size.width * .8,
              child: Text(
                text,
                maxLines: 4,
                style: TextStyle(color: color ?? dark_black, fontSize: 12),
                textAlign: TextAlign.right,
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
  TextStyle unSelected = const TextStyle(color: base, fontSize: 14);
  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Container(
        height: 70,
        alignment: Alignment.center,
        decoration: BoxDecoration(
            color: navbar,
            borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
            boxShadow: [BoxShadow(color: black.withAlpha(50), blurRadius: 12, spreadRadius: 4)]),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            /// Setting
            InkWell(
                onTap: () {
                  viewModel.selectedPage.value = 0;
                },
                child: SizedBox(
                  width: 60,
                  height: 40,
                  child: AnimatedScale(
                    scale: viewModel.selectedPage.value == 0 ? 1.4 : 1.0,
                    duration: Duration(milliseconds: 300),
                    curve: Curves.easeOut,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Icon(
                          Icons.settings_rounded,
                          color: viewModel.selectedPage.value == 0 ? button_1 : grey,
                          size: 26,
                        ),
                       const Text(
                          "تنظیمات",
                          style: TextStyle(color: grey, fontSize: 10),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                )),

            /// Scenarios
            InkWell(
                onTap: () {
                  viewModel.selectedPage.value = 1;
                },
                child: SizedBox(
                  width: 60,
                  height: 40,
                  child: AnimatedScale(
                    scale: viewModel.selectedPage.value == 1 ? 1.4 : 1.0,
                    duration: Duration(milliseconds: 300),
                    curve: Curves.easeOut,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,

                      children: [
                        Icon(
                          Icons.auto_awesome_mosaic_rounded,
                          color: viewModel.selectedPage.value == 1 ? button_1 : grey,
                          size: 26,
                        ),
                        const Text(
                          "سناریو",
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

                  viewModel.selectedPage.value = 2;

                  viewModel.tabBarController?.animateTo(0, duration: Duration(milliseconds: 200), curve: Curves.easeIn);
                },
                child: SizedBox(
                    width: 60,
                    child: AnimatedScale(
                      scale: viewModel.selectedPage.value == 2 ? 1.4 : 1.0,
                      duration: Duration(milliseconds: 300),
                      curve: Curves.easeOut,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,

                        children: [
                          Icon(
                            Icons.home_filled,
                            color: viewModel.selectedPage.value == 2 ? button_1 : grey,
                            size: 26,
                          ),
                          const Text(
                            "داشبورد",
                            style: TextStyle(color: grey, fontSize: 10),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ))),

            /// Profile

            InkWell(
              onTap: () {
                viewModel.selectedPage.value = 3;
              },
              child: SizedBox(
                width: 60,
                child: AnimatedScale(
                  scale: viewModel.selectedPage.value == 3 ? 1.4 : 1.0,
                  duration: Duration(milliseconds: 300),
                  curve: Curves.easeOut,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,

                    children: [
                      SvgPicture.asset(
                        "asset/img/person.svg",
                        height: viewModel.selectedPage.value == 3 ? 28 : 24,
                        width: 20,
                      ),
                      const Text(
                        "پروفایل",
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

class myAppBar extends StatelessWidget implements PreferredSizeWidget {
  myAppBar({required this.viewModel, super.key});

  HomeViewModel viewModel;

  @override
  // TODO: implement preferredSize
  Size get preferredSize => const Size.fromHeight(148);

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Padding(
      padding: const EdgeInsets.only(left: 16, right: 16,top: 42),
      child: Column(
        children: [
          ElevatedButton(
            style: ButtonStyle(
                backgroundColor: WidgetStateProperty.resolveWith<Color>(
                      (Set<WidgetState> states) {
                    if (states.contains(WidgetState.hovered)) return button_1;
                    return white; // Use the component's default.
                  },
                ),
                elevation: WidgetStatePropertyAll(3),
                alignment: Alignment.center,
                side: WidgetStatePropertyAll(BorderSide(color: base,width: 0.5)),
                shadowColor: WidgetStatePropertyAll(black)
            ),
            onPressed: () {
              viewModel.turnsLoading.value += 3;
              viewModel.updateDevice();
            },
            child: Padding(
              padding: const EdgeInsets.all(4.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                
                children: [
                  Expanded(
                    flex: 2,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Obx(
                              () => Text(
                            (viewModel.device.value.connected ?? 0).passedTime(),
                            style: const TextStyle(fontSize: 12, color: black),
                            textAlign: TextAlign.center,
                            textDirection: TextDirection.rtl,
                          ),
                        ),
                        SizedBox(width: 16,),
                        Row(
                          children: [
                            Padding(
                              padding: EdgeInsets.only(right: 4.0),
                              child: Obx(
                                    () => AnimatedRotation(
                                  onEnd: () {
                                    // viewModel.turnsLoading.value = 0;
                                  },
                                  turns: viewModel.turnsLoading.value.toDouble(),
                                  duration: const Duration(seconds: 2),
                                  child: const Icon(
                                    Icons.refresh_rounded,
                                    size: 16,
                                    color: grey,
                                  ),
                                ),
                              ),
                            ),
                            const Text(
                              "بروزرسانی",
                              style: TextStyle(fontSize: 12, color: grey, fontWeight: FontWeight.w600),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Flexible(
                    flex: 1,
                    child: Padding(
                      padding: EdgeInsets.only( right: 0, ),
                      child: Obx(
                            () => Text(
                          viewModel.device.value.label == null
                              ? "دستگاه هوشمند"
                              : viewModel.device.value.label!.isEmpty
                              ? "دستگاه هوشمند"
                              : viewModel.device.value.label!,
                          style: TextStyle(color: button_1, fontSize: 18, fontFamily: MyFont.bold),
                          textAlign: TextAlign.right,
                        ),
                      ),
                    ),
                  ),

                ],
              ),
            ),
          ),

          /// status
          Container(
            height: 16,
            margin: const EdgeInsets.only( top: 16),
            child: GetBuilder(
                init: HomeViewModel(),
                builder: (v) {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // temp
                      Flexible(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            const Icon(
                              Icons.thermostat,
                              size: 16,
                            ),
                            Text(
                              "${viewModel.device.value.temps?.first ?? "0"}°",
                              textDirection: TextDirection.ltr,
                              style: const TextStyle(color: text, fontSize: 14),
                            ),
                          ],
                        ),
                      ),
                      // operator
                      Flexible(
                          child: Text(
                        viewModel.getOperatorName(),
                        textDirection: TextDirection.ltr,
                        textAlign: TextAlign.center,
                        style: TextStyle(fontFamily: MyFont.regular, fontSize: 14),
                      )),
                      // antenna
                      Flexible(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            ...List.generate(6, (i) {
                              bool f = (viewModel.device.value.signal ?? 1) > (i * 5);
                              return Container(
                                alignment: Alignment.topCenter,
                                margin: const EdgeInsets.only(right: 2),
                                width: 2,
                                height: (i + 1.5) * 2,
                                decoration: BoxDecoration(
                                    color: f ? Colors.black : Colors.transparent, border: Border.all(color: f ? Colors.transparent : Colors.black, width: 0.1)),
                              );
                            }),
                          ],
                        ),
                      ),
                    ],
                  );
                }),
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              DropdownMenu(
                  inputDecorationTheme: const InputDecorationTheme(border: InputBorder.none),
                  enableSearch: false,
                  width: 152,
                  trailingIcon: const Text('< روش ارتباط'),
                  selectedTrailingIcon: const Text('< روش ارتباط'),
                  textStyle: const TextStyle(color: button_1),
                  textAlign: TextAlign.right,
                  initialSelection: viewModel.connectionType[0]['key'],
                  onSelected: (v) {
                    if (v == 'sms') {
                      if (viewModel.device.value.phone == null) {
                        CustomSnackBar(status: SnackStatus.error, text: "شماره سیم کارت دستگاه ثبت نشده است");
                        return;
                      }
                      viewModel.useInternet.value = false;
                    } else {
                      viewModel.useInternet.value = true;
                    }
                  },
                  dropdownMenuEntries: viewModel.connectionType
                      .map((e) => DropdownMenuEntry(
                          value: e['key'],
                          label: e['label'],
                          trailingIcon: Icon(
                            e['icon'],
                            color: button_1,
                            size: 20,
                          )))
                      .toList()),
              GetBuilder<HomeViewModel>(
                  init: HomeViewModel(),
                  builder: (v) {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(right: 4.0),
                          child: Text(v.device.value.status == "ONLINE" ? "آنلاین" : "آفلاین",
                              style: TextStyle(color: text, fontSize: 14), textDirection: TextDirection.rtl),
                        ),

                        Icon(
                          // (DateTime.now().millisecondsSinceEpoch ~/ Duration.millisecondsPerSecond - (v.device.value.connected ?? 0)) < 17000
                          v.device.value.status == "ONLINE" ? Icons.wifi : Icons.wifi_off,
                          size: 16,
                          color:
                              // (DateTime.now().millisecondsSinceEpoch ~/ Duration.millisecondsPerSecond - (v.device.value.connected ?? 0)) < 17000
                              v.device.value.status == "ONLINE" ? Colors.cyan : Colors.grey,
                        ),
                        // const SizedBox(width: 16),
                        // const Text("دستگاه", style: TextStyle(color: text, fontSize: 14), textDirection: TextDirection.rtl),
                      ],
                    );
                  }),
            ],
          ),
        ],
      ),
    );
  }
}

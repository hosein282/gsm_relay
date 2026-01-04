import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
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
import 'package:mqtt_client/mqtt_client.dart';
import '../../data/models/relay/profile.dart';
import '../../utils/widgets/dialog.dart';

import '../../utils/widgets/hint.dart';
import 'controlPanel.dart';
import 'history.dart';

class Home extends StatelessWidget {
  Home({required this.device, required this.profiles, super.key}) {
    // stats = device.relays!;
    viewModel.device.value = device;
    viewModel.profiles = profiles;
  }
  Profile device;
  List<Profile> profiles;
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
          appBar: MyAppBar(
            viewModel: viewModel,
          ),
          bottomNavigationBar: navBar(viewModel: viewModel),
          extendBody: true,
          resizeToAvoidBottomInset: false,
          body:

              /// Home
              Container(
            color: white_blue,
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,
            child: Column(
              // shrinkWrap: true,
              // physics: const NeverScrollableScrollPhysics(),
              children: [
                Obx(
                  () => viewModel.selectedPage.value == 0
                      ?

                      /// setting
                      Settingpage(
                          viewModel: viewModel,
                          profiles: profiles,
                        )
                      : viewModel.selectedPage.value == 1
                          ? ScenarioPage(viewModel: viewModel)
                          :

                          /// home
                          viewModel.selectedPage.value == 2
                              ? History(
                                  viewModel: viewModel,
                                )
                              : viewModel.selectedPage.value == 3
                                  ? ControlPanel(viewModel: viewModel)
                                  :

                                  /// profiles 0

                                  ProfilePage(
                                      viewModel: viewModel,
                                    ),
                )
              ],
            ),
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
  TextStyle unSelected = const TextStyle(color: base, fontSize: 14);
  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Container(
        height: kBottomNavigationBarHeight + 8,
        alignment: Alignment.center,
        decoration: const BoxDecoration(
            color: navbar,
            // borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
            boxShadow: [BoxShadow(color: gradienr_1, blurRadius: 10, spreadRadius: 1)]),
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
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.settings_rounded,
                          color: viewModel.selectedPage.value == 0 ? button_1 : grey,
                          size: 26,
                        ),
                        //  Text(
                        //   "تنظیمات",
                        //   style: TextStyle(color: viewModel.selectedPage.value == 0 ? button_1 :grey, fontSize: 10),
                        //   textAlign: TextAlign.center,
                        // ),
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
                    scale: viewModel.selectedPage.value == 1 ? 1.3 : 1.0,
                    duration: Duration(milliseconds: 300),
                    curve: Curves.easeOut,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.auto_awesome_mosaic_rounded,
                          color: viewModel.selectedPage.value == 1 ? button_1 : grey,
                          size: 26,
                        ),
                        //  Text(
                        //   "سناریو",
                        //   style: TextStyle(color:viewModel.selectedPage.value == 1 ? button_1 : grey, fontSize: 10),
                        //   textAlign: TextAlign.center,
                        // ),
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

                  viewModel.selectedPage.value = 3;
                  viewModel.tabBarController?.animateTo(0, duration: Duration(milliseconds: 200), curve: Curves.easeIn);
                },
                child: SizedBox(
                    width: 60,
                    height: 40,

                    child: AnimatedScale(
                      scale: viewModel.selectedPage.value == 3 ? 1.3 : 1.0,
                      duration: Duration(milliseconds: 300),
                      curve: Curves.easeOut,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.home_filled,
                            color: viewModel.selectedPage.value == 3 ? button_1 : grey,
                            size: 26,
                          ),
                          //  Text(
                          //   "داشبورد",
                          //   style: TextStyle(color: viewModel.selectedPage.value == 3 ? button_1 :grey, fontSize: 10),
                          //   textAlign: TextAlign.center,
                          // ),
                        ],
                      ),
                    ))),
            /// History
            InkWell(
                onTap: () {
                  if (viewModel.useInternet.value) {
                    viewModel.selectedPage.value = 2;
                    if(viewModel.selectedHistoryType.value.isEmpty) {
                      viewModel.setHistoryType(viewModel.historyTypes.first.keys.first);
                    }

                  } else {
                    CustomSnackBar(status: SnackStatus.warning, text: "نمایش آمار فقط در حالت استفاده از اینترنت امکان پذیر است");
                  }
                },
                child: SizedBox(
                  width: 60,
                  height: 40,
                  child: AnimatedScale(
                    scale: viewModel.selectedPage.value == 2 ? 1.3 : 1.0,
                    duration: Duration(milliseconds: 300),
                    curve: Curves.easeOut,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.bar_chart,
                          color: viewModel.selectedPage.value == 2
                              ? button_1
                              : !viewModel.useInternet.value
                              ? gradienr_1
                              : grey,
                          size: 26,
                        ),
                        //  Text(
                        //   "آمار",
                        //   style: TextStyle(color:viewModel.selectedPage.value == 2 ? button_1 : grey, fontSize: 10),
                        //   textAlign: TextAlign.center,
                        // ),
                      ],
                    ),
                  ),
                )),
            /// Profile

            InkWell(
              onTap: () {
                viewModel.selectedPage.value = 4;
              },
              child: SizedBox(
                width: 60,
                height: 40,

                child: AnimatedScale(
                  scale: viewModel.selectedPage.value == 4 ? 1.3 : 1.0,
                  duration: Duration(milliseconds: 300),
                  curve: Curves.easeOut,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      SvgPicture.asset(
                        "asset/img/person.svg",
                        height: viewModel.selectedPage.value == 4 ? 24 : 24,
                        width: 20,
                        color: viewModel.selectedPage.value == 4
                            ? button_1
                            : !viewModel.useInternet.value
                            ? gradienr_1
                            : grey,
                      ),
                      //  Text(
                      //   "حساب کاربری",
                      //   style: TextStyle(color:viewModel.selectedPage.value == 4 ? button_1 : grey, fontSize: 10),
                      //   textAlign: TextAlign.center,
                      // ),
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

class MyAppBar extends StatelessWidget implements PreferredSizeWidget {
  MyAppBar({required this.viewModel, super.key});

  HomeViewModel viewModel;
  GlobalKey statusKey = GlobalKey();

  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size.fromHeight(132 - (MediaQuery.of(Get.context!).viewPadding.top - (kIsWeb ? 16 :36)));

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 16, right: 16, top:kIsWeb?8: 36),
      child: Column(
        children: [
          Obx(() => Padding(
                padding: const EdgeInsets.symmetric(vertical: 4.0),
                child: Image.asset('asset/img/logo_type.png',
                    height: 15, color: viewModel.mqttState.value == MqttConnectionState.connected ? null : Colors.black26),
              )),
          if(kIsWeb )const SizedBox(height: 16,),

          ElevatedButton(
            style: ButtonStyle(
                backgroundColor: WidgetStateProperty.resolveWith<Color>(
                  (Set<WidgetState> states) {
                    if (states.contains(WidgetState.hovered)) return white_blue;
                    return white; // Use the component's default.
                  },
                ),
                elevation: const WidgetStatePropertyAll(2),
                alignment: Alignment.center,
                side: const WidgetStatePropertyAll(BorderSide(color: base, width: 0.5)),
                shadowColor: const WidgetStatePropertyAll(black),
            ),
            onPressed: () {
              viewModel.turnsLoading.value += 3;
              viewModel.updateDevice();
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    flex: 3,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Obx(
                              () => Text(
                                (viewModel.device.value.connected ?? 0).passedTime(),
                                style: const TextStyle(fontSize: 12, color: black),
                                textAlign: TextAlign.center,
                                textDirection: TextDirection.rtl,
                              ),
                            ),
                            const SizedBox(
                              width: 16,
                            ),
                            Row(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(right: 4.0),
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
                        Obx(() => Text(
                              (viewModel.device.value.connected ?? 0).localDateTime(),
                              style: TextStyle(fontSize: 9.5, color: gradienr_1),
                            )),
                      ],
                    ),
                  ),
                  Flexible(
                    flex: 2,
                    child: Padding(
                      padding: EdgeInsets.only(
                        right: 0,
                      ),
                      child: Obx(
                        () => Text(
                          style: TextStyle(color: button_1, fontSize: 16, fontFamily: MyFont.bold),
                          viewModel.device.value.label == null
                              ? "دستگاه هوشمند"
                              : viewModel.device.value.label!.isEmpty
                                  ? "دستگاه هوشمند"
                                  : viewModel.device.value.label!,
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
            height: 14,
            margin: const EdgeInsets.only(top: 4),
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
                            viewModel.device.value.temps?.first == null || viewModel.device.value.temps!.first == -127
                                ? Text("-")
                                : Text(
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
                              bool f = (viewModel.device.value.signal ?? 1) > (i * 5) && viewModel.device.value.signal != 99;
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
                  inputDecorationTheme: const InputDecorationTheme(border: InputBorder.none, isDense: true, constraints: BoxConstraints(maxHeight: 42)),
                  enableSearch: false,
                  width: 110,
                  controller: viewModel.connectionTypeController,
                  trailingIcon: const Text(
                    ': ارتباط',
                    style: TextStyle(fontSize: 12),
                  ),
                  selectedTrailingIcon: const Text(': ارتباط', style: TextStyle(fontSize: 12)),
                  textStyle: const TextStyle(color: button_1, fontSize: 12),
                  textAlign: TextAlign.left,
                  initialSelection: viewModel.connectionType[0]['key'],
                  onSelected: (v) {
                    if (v == 'sms') {
                      if (viewModel.device.value.phone == null) {
                        viewModel.connectionTypeController.text = viewModel.connectionType[0]['label'];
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
                      key: statusKey,
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Row(
                          children: [
                            Hint(
                              hint: "وضعیت اتصال دستگاه به اینترنت را نمایش میدهد",
                              parentKey: statusKey,
                            ),
                            Padding(
                              padding: const EdgeInsets.only(right: 4.0, top: 4),
                              child: Text(
                                  v.device.value.net == 0
                                      ? "بدون نت"
                                      : v.device.value.net == 1
                                          ? "WIFI"
                                          : "GSM",
                                  style: const TextStyle(color: text, fontSize: 12),
                                  textDirection: TextDirection.rtl),
                            ),
                            // Padding(
                            //   padding: const EdgeInsets.only(right: 4.0),
                            //   child: Text(v.device.value.status == "ONLINE" ? "آنلاین" : "آفلاین",
                            //       style: const TextStyle(color: text, fontSize: 14), textDirection: TextDirection.rtl),
                            // ),
                          ],
                        ),

                        Icon(
                          // (DateTime.now().millisecondsSinceEpoch ~/ Duration.millisecondsPerSecond - (v.device.value.connected ?? 0)) < 17000
                          v.device.value.status == "ONLINE"
                              ? Icons.wifi
                              // Icons.router_outlined
                              : Icons.cloud_off_rounded,
                          size: 18,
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

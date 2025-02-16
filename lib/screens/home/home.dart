import 'dart:async';
import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_utils/get_utils.dart';
import 'package:gsm_relay/data/constants/constants.dart';
import 'package:gsm_relay/screens/home/home_viewmodel.dart';
import 'package:gsm_relay/utils/widgets/extensions.dart';
import 'package:gsm_relay/utils/widgets/font_family.dart';
import 'package:gsm_relay/utils/widgets/modal.dart';
import 'package:gsm_relay/utils/widgets/snack_bar.dart';
import '../../data/models/relay/profile.dart';
import '../../utils/widgets/bottom_button.dart';
import '../../utils/widgets/dialog.dart';
import '../../utils/widgets/title_text.dart';
import '../register_device/profile_select.dart';
import '../register_device/sim_register.dart';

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
          // AppBar(
          //   toolbarHeight: 0,
          //   systemOverlayStyle: SystemUiOverlayStyle(statusBarColor: white),
          //   backgroundColor: white,
          //   automaticallyImplyLeading: false,
          //
          // ),
          // endDrawer: drawer(Size(300,1000)),
          bottomNavigationBar: navBar(viewModel: viewModel),
          resizeToAvoidBottomInset: false,
          body:

              /// Home
              Container(
            color: myWhite,
            // decoration: const BoxDecoration(
            // gradient: LinearGradient(colors: [
            //   white,
            //   gradienr_3,
            //   gradienr_3,
            //   gradienr_2,
            //   gradienr_1,
            //   gradienr_1,
            // ], stops: [
            //   0.0,
            //   .10,
            //   0.28,
            //   0.49,
            //   0.72,
            //   1.0
            // ],
            //     begin: Alignment.topCenter, end: Alignment.bottomCenter
            // ),
            // ),
            child: Center(
                child: ListView(
              physics: const NeverScrollableScrollPhysics(),
              children: [
                SizedBox(
                  height: MediaQuery.of(context).size.height - 110 - MediaQuery.of(context).viewInsets.bottom,
                  child: Obx(
                    () => Column(
                      children: viewModel.selectedPage.value == 0
                          ? [
                              /// setting
                              Column(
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
                                              style: TextStyle(fontSize: 20, color: black, fontFamily: MyFont.bold),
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
                                            buildSettingRow(
                                                "برقرار تماس برای هشدار", (v) => viewModel.toggleCall(), viewModel.device.value.setting?.callOnAlert ?? false),
                                            buildSettingRow("ارسال پیامک بعد از روشن شدن دستگاه", (v) => viewModel.toggleNotifyDeviceOn(),
                                                viewModel.device.value.setting?.notifySwitchOn ?? false),
                                            buildSettingRow(
                                                "سیستم دزدگیر", (v) => viewModel.toggleSecurity(), viewModel.device.value.setting?.securityMode ?? false),
                                            buildSettingRow("تعداد ریموت های ثبت شده", (v) {}, viewModel.device.value.setting?.remoteCount ?? 0),
                                            Column(
                                              children: [
                                                InkWell(
                                                  onTap: () {
                                                    viewModel.showPhones = !viewModel.showPhones;
                                                    viewModel.update();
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
                                                              child: Icon(
                                                                viewModel.showPhones ? Icons.arrow_drop_down : Icons.arrow_left,
                                                                size: 28,
                                                              ),
                                                            ),
                                                            const Text(
                                                              "شماره های مدیران",
                                                              style: TextStyle(fontSize: 16, color: dark_black),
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
                                                    itemCount: 5,
                                                    itemBuilder: (BuildContext context, int index) {
                                                      return Row(
                                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                        children: [
                                                          Row(
                                                            children: [
                                                              Text(
                                                                "${index + 1}",
                                                                style: TextStyle(fontSize: 18),
                                                                textDirection: TextDirection.ltr,
                                                              ),
                                                              Text(
                                                                ": ----------",
                                                                style: TextStyle(fontSize: 18),
                                                                textDirection: TextDirection.ltr,
                                                              ),
                                                            ],
                                                          ),
                                                          Row(
                                                            mainAxisAlignment: MainAxisAlignment.end,
                                                            children: [
                                                              IconButton(
                                                                  onPressed: () {},
                                                                  icon: Icon(
                                                                    Icons.add,
                                                                    color: Colors.green,
                                                                  )),
                                                              IconButton(
                                                                  onPressed: () {},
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
                                                    style: TextStyle(color: dark_black, fontSize: 16),
                                                    textDirection: TextDirection.rtl,
                                                  ),
                                                )),
                                            InkWell(
                                                onTap: () => Get.off(DeviceSelect(profiles: profiles)),
                                                child: const Padding(
                                                  padding: EdgeInsets.symmetric(vertical: 16.0),
                                                  child: Text(
                                                    "مدیریت دستگاهها",
                                                    style: TextStyle(color: dark_black, fontSize: 16),
                                                    textDirection: TextDirection.rtl,
                                                  ),
                                                )),
                                            InkWell(
                                                onTap: () => viewModel.logOut(),
                                                child: Padding(
                                                  padding: const EdgeInsets.symmetric(vertical: 16.0),
                                                  child: Text(
                                                    "خروج از حساب کاربری",
                                                    style: TextStyle(color: Colors.red, fontSize: 16),
                                                    textDirection: TextDirection.rtl,
                                                  ),
                                                )),
                                          ],
                                        );
                                      }),
                                ],
                              ),
                            ]
                          :

                          /// home

                          viewModel.selectedPage.value == 1
                              ? [
                                  Directionality(
                                    textDirection: TextDirection.rtl,
                                    child: TabBar(
                                      enableFeedback: true,
                                      labelColor: black,
                                      unselectedLabelColor: gradienr_1,
                                      indicatorPadding: EdgeInsets.zero,
                                      labelStyle: TextStyle(color: button_1, fontFamily: MyFont.bold),
                                      overlayColor: WidgetStateProperty.all<Color>(black),

                                      indicatorColor: black,
                                      controller: viewModel.tabBarController,
                                      tabs: [
                                        Tab(
                                          // text: "خروجی ها",
                                          icon: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                                            Padding(
                                              padding: const EdgeInsets.only(left: 8.0),
                                              child: SvgPicture.asset(
                                                "asset/img/out.svg",
                                                height: 24,
                                              ),
                                            ),
                                            Text(
                                              'خروجی ها',
                                            ),
                                          ]),
                                        ),
                                        Tab(
                                          icon: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                                            Padding(
                                              padding: const EdgeInsets.only(left: 8.0),
                                              child: SvgPicture.asset(
                                                "asset/img/input.svg",
                                                height: 24,
                                              ),
                                            ),
                                            Text(
                                              'ورودی ها',
                                            ),
                                          ]),
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(
                                    width: MediaQuery.of(context).size.width,
                                    height: MediaQuery.of(context).size.height * .75,
                                    child: Directionality(
                                      textDirection: TextDirection.rtl,
                                      child: TabBarView(
                                        controller: viewModel.tabBarController,
                                        // reverse: true,
                                        // controller: viewModel.ioPageController,
                                        // onPageChanged: (p) {
                                        //   viewModel.ioPage.value = p;
                                        // },
                                        children: [
                                          GetBuilder<HomeViewModel>(
                                            init: HomeViewModel(),
                                            builder: (v) {
                                              return Directionality(
                                                textDirection: TextDirection.rtl,
                                                child: GridView.builder(
                                                  padding: const EdgeInsets.only(right: 8,left: 8,top: 8),
                                                  shrinkWrap: true,
                                                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                                                    crossAxisCount: 2,
                                                    childAspectRatio: 1.3,
                                                    crossAxisSpacing: 8,
                                                    mainAxisSpacing: 8.0,
                                                  ),
                                                  itemCount: viewModel.device.value.relays?.length,
                                                  physics: const NeverScrollableScrollPhysics(),
                                                  itemBuilder: (c, index) {
                                                    // double width = 0.0;
                                                    // double startPosition = 0.0;
                                                    // double endPosition = 0.0;
                                                    // startPosition =
                                                    //     (((viewModel.device.value.relays![index].timer!.startH ?? 0) * 10) + ((viewModel.device.value.relays![index].timer!.startM ?? 1) / 6));
                                                    // endPosition = (((viewModel.device.value.relays![index].timer!.endH ?? 0) * 10) + ((viewModel.device.value.relays![index].timer!.endM ?? 1) / 6));
                                                    //
                                                    // width = (endPosition - startPosition).abs();
                                                    int count = 0;

                                                    List<int> pers = [];

                                                    // pers.add(count);
                                                    // while ((count + (viewModel.device.value.relays![index].timer!.perH ?? 1)) < 24) {
                                                    //   count += viewModel.device.value.relays![index].timer!.perH ?? 1;
                                                    //   pers.add(count);
                                                    // }
                                                    IconData icon = type.firstWhereOrNull(
                                                            (a) => (viewModel.device.value.relays?[index].type ?? "switch") == a["name"])?["icon"] ??
                                                        Icons.power_settings_new_rounded;

                                                    // String col = "0xff${colorBox[index]}";

                                                    // Color color = Color(int.tryParse(col) ?? 0xffffff);
                                                    Color color = Color(
                                                        int.tryParse((viewModel.device.value.relays?[index].state ?? false) ? "0xff4cc9f0" : "0xff8d99ae")!);

                                                    return Container(
                                                      clipBehavior: Clip.antiAlias,
                                                      margin: const EdgeInsets.only(
                                                        top: 0,
                                                      ),
                                                      decoration: BoxDecoration(
                                                          borderRadius: BorderRadius.circular(24),
                                                          color: color,
                                                          gradient: LinearGradient(
                                                            colors: [
                                                              (viewModel.device.value.relays?[index].state ?? false) ? button_1 : button_3,
                                                              (viewModel.device.value.relays?[index].state ?? false) ? button_2 : button_4.withAlpha(205)
                                                            ],
                                                            stops: [0, 0.9],
                                                            begin: Alignment(-.9, 0.0),
                                                            end: Alignment(1.0, 1.1),
                                                          )),
                                                      padding: const EdgeInsets.only(right: 10, left: 10, bottom: 8, top: 8),
                                                      child: Column(
                                                        textDirection: TextDirection.rtl,
                                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                        crossAxisAlignment: CrossAxisAlignment.center,
                                                        children: [
                                                          /// Switch
                                                          GestureDetector(
                                                              onTap: () {
                                                                if (viewModel.device.value.relays?[index].isLoading ?? false) {
                                                                  return;
                                                                }

                                                                if (viewModel.device.value.relays?[index].timer != null &&
                                                                    viewModel.device.value.relays?[index].timer?.type != TimerType.disable) {
                                                                  CustomDialog(
                                                                      title: 'هشدار',
                                                                      subTitle: "این خروجی در حالت تایمر است، آیا تایمر را غیر فعال می کنید؟",
                                                                      cText: "انصراف",
                                                                      proceedCallBack: () {
                                                                        Get.back();

                                                                        viewModel.toggleRelay(index);
                                                                      },
                                                                      cancelCallBack: () {
                                                                        Get.back();
                                                                        return;
                                                                      }).onWillPop();
                                                                  return;
                                                                }

                                                                viewModel.toggleRelay(index);
                                                              },
                                                              child: Row(
                                                                textDirection: TextDirection.ltr,
                                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                                children: [
                                                                  Icon(
                                                                    icon,
                                                                    color: white,
                                                                    size: 24,
                                                                  ),
                                                                  Row(
                                                                    textDirection: TextDirection.ltr,
                                                                    mainAxisAlignment: MainAxisAlignment.end,
                                                                    children: [
                                                                      /// Label
                                                                      Padding(
                                                                        padding: const EdgeInsets.only(right: 8.0),
                                                                        child: Column(
                                                                          crossAxisAlignment: CrossAxisAlignment.start,
                                                                          children: [
                                                                            InkWell(
                                                                              onTap: () {
                                                                                viewModel.setTimer(index);
                                                                              },
                                                                              child: Row(
                                                                                textDirection: TextDirection.ltr,
                                                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                                                children: [
                                                                                  Align(
                                                                                      alignment: Alignment.center,
                                                                                      child: Text(
                                                                                        viewModel.device.value.relays?[index].label == null ||
                                                                                                (viewModel.device.value.relays?[index].label ?? "").isEmpty
                                                                                            ? "رله ${index + 1}"
                                                                                            : viewModel.device.value.relays?[index].label ?? "",
                                                                                        style: TextStyle(fontSize: 14, color: white, fontFamily: MyFont.bold),
                                                                                      )),
                                                                                ],
                                                                              ),
                                                                            ),
                                                                            SizedBox(
                                                                              height: 8,
                                                                            ),
                                                                            Text(
                                                                              (viewModel.device.value.relays?[index].state ?? false) ? " روشن" : "خاموش",
                                                                              style: TextStyle(color: white, fontSize: 10),
                                                                            ),
                                                                          ],
                                                                        ),
                                                                      ),

                                                                      /// Buttons
                                                                      Stack(
                                                                        children: [
                                                                          Container(
                                                                            decoration: BoxDecoration(
                                                                                borderRadius: BorderRadius.circular(50),
                                                                                color:
                                                                                    (viewModel.device.value.relays?[index].state ?? false) ? navbar : button_4),
                                                                            height: 64,
                                                                            width: 38,
                                                                          ),
                                                                          AnimatedPositioned(
                                                                            top: (viewModel.device.value.relays?[index].state ?? false) ? 1 : 27,
                                                                            right: 0,
                                                                            left: 0,
                                                                            curve: Curves.easeOut,
                                                                            duration: const Duration(milliseconds: 500),
                                                                            child: Container(
                                                                              height: 34,
                                                                              width: 34,
                                                                              decoration: BoxDecoration(
                                                                                shape: BoxShape.circle,
                                                                                color: (viewModel.device.value.relays?[index].state ?? false)
                                                                                    ? Colors.black
                                                                                    : button_3.withOpacity(0.8),
                                                                              ),
                                                                              margin: const EdgeInsets.symmetric(vertical: 1),
                                                                              child: Obx(
                                                                                () => (viewModel.device.value.relays?[index].isLoading ?? false)
                                                                                    ? const CupertinoActivityIndicator(
                                                                                        color: dark_blue,
                                                                                      )
                                                                                    : Icon(
                                                                                        Icons.power_settings_new_rounded,
                                                                                        size: 22,
                                                                                        weight: 1,
                                                                                        color: (viewModel.device.value.relays?[index].state ?? false)
                                                                                            ? gradienr_3
                                                                                            : button_4,
                                                                                      ),
                                                                              ),
                                                                            ),
                                                                          ),
                                                                        ],
                                                                      )
                                                                    ],
                                                                  ),
                                                                ],
                                                              )),
                                                          SizedBox(
                                                            height: 16,
                                                          ),

                                                          /// Timer Details
                                                          viewModel.device.value.relays?[index].timer?.type == TimerType.disable
                                                              ? InkWell(
                                                                  onTap: () {
                                                                    viewModel.setTimer(index);
                                                                  },
                                                                  child: const Padding(
                                                                    padding: EdgeInsets.only(right: 8.0),
                                                                    child: Column(
                                                                      children: [
                                                                        Align(
                                                                            alignment: Alignment.centerRight,
                                                                            child: Text(
                                                                              "بدون تایمر",
                                                                              style: TextStyle(color: white, fontSize: 10),
                                                                            )),
                                                                      ],
                                                                    ),
                                                                  ),
                                                                )
                                                              : Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                                                                  //timer text
                                                                  if (viewModel.device.value.relays?[index].timer?.type == TimerType.startStop)
                                                                    Row(
                                                                      textDirection: TextDirection.ltr,
                                                                      mainAxisAlignment: MainAxisAlignment.end,
                                                                      children: [
                                                                        Text(
                                                                          "از ساعت : ${viewModel.device.value.relays?[index].timer?.timer?.substring(11, 13)} : ${viewModel.device.value.relays?[index].timer?.timer?.substring(8, 10)}  الی  ${viewModel.device.value.relays![index].timer?.timer?.substring(16, 18)} : ${viewModel.device.value.relays![index].timer?.timer?.substring(13, 15)} ",
                                                                          textDirection: TextDirection.rtl,
                                                                          style: TextStyle(color: white, fontSize: 10),
                                                                        ),
                                                                        const Padding(
                                                                          padding: EdgeInsets.only(
                                                                            left: 2.0,
                                                                          ),
                                                                          child: Icon(
                                                                            Icons.timelapse_sharp,
                                                                            size: 16,
                                                                            color: white,
                                                                          ),
                                                                        )
                                                                      ],
                                                                    )
                                                                  else if (viewModel.device.value.relays?[index].timer?.type == TimerType.interval)
                                                                    Center(
                                                                      child: Row(
                                                                        textDirection: TextDirection.ltr,
                                                                        mainAxisAlignment: MainAxisAlignment.end,
                                                                        children: [
                                                                          Text(
                                                                            "هر ${viewModel.device.value.relays?[index].timer?.perH} ساعت  ${viewModel.device.value.relays?[index].timer?.timer?.substring(14, 16)} :${viewModel.device.value.relays?[index].timer?.timer?.substring(11, 13)}  روشن",
                                                                            style: TextStyle(color: white, fontSize: 10),
                                                                          ),
                                                                          const Padding(
                                                                            padding: EdgeInsets.only(left: 2.0),
                                                                            child: Icon(
                                                                              Icons.history_toggle_off,
                                                                              size: 16,
                                                                              color: white,
                                                                            ),
                                                                          )
                                                                        ],
                                                                      ),
                                                                    )
                                                                  else if (viewModel.device.value.relays?[index].timer?.type == TimerType.temp)
                                                                    Center(
                                                                      child: Row(
                                                                        textDirection: TextDirection.ltr,
                                                                        mainAxisAlignment: MainAxisAlignment.end,
                                                                        children: [
                                                                          Text(
                                                                            "${viewModel.device.value.relays?[index].timer?.temperature}° ${viewModel.device.value.relays?[index].timer!.timer?[0] == "h" ? "بالاتر از " : "پایینتر از "}",
                                                                            style: const TextStyle(color: white, fontSize: 10),
                                                                          ),
                                                                          Padding(
                                                                            padding: const EdgeInsets.only(left: 2.0),
                                                                            child: Icon(
                                                                              (viewModel.device.value.relays?[index].timer!.timer?[0] == "h")
                                                                                  ? Icons.local_fire_department_rounded
                                                                                  : Icons.ac_unit,
                                                                              size: 16,
                                                                              color: white,
                                                                            ),
                                                                          )
                                                                        ],
                                                                      ),
                                                                    ),
                                                                ]),

                                                          /// Setting Icon
                                                          InkWell(
                                                            onTap: () {
                                                              viewModel.setTimer(index);
                                                            },
                                                            child: Align(
                                                              alignment: Alignment.centerRight,
                                                              child: Padding(
                                                                padding: const EdgeInsets.symmetric(horizontal: 6.0),
                                                                child: Row(
                                                                  textDirection: TextDirection.ltr,
                                                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                                  children: [
                                                                    SvgPicture.asset(
                                                                      "asset/img/setting.svg",
                                                                      color: white,
                                                                      height: 18,
                                                                    ),
                                                                    Text(
                                                                      "خروجی ${index + 1}",
                                                                      style: TextStyle(color: base, fontSize: 10),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    );
                                                  },
                                                ),
                                              );
                                            },
                                          ),

                                          /// Inputs
                                          GetBuilder(
                                              init: HomeViewModel(),
                                              builder: (v) {
                                                return Padding(
                                                  padding: const EdgeInsets.symmetric(horizontal: 8),
                                                  child: Directionality(
                                                    textDirection: TextDirection.rtl,
                                                    child: GridView.builder(
                                                        shrinkWrap: true,
                                                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                                                          crossAxisCount: 1,
                                                          childAspectRatio: 5.0,
                                                          crossAxisSpacing: 8,
                                                          mainAxisSpacing: 0.0,
                                                        ),
                                                        itemCount: viewModel.device.value.inputs?.length ?? 0,
                                                        itemBuilder: (context, i) {
                                                          String label ;
                                                          if( (viewModel.device.value.relays?[viewModel.device.value.inputs?[i].out??0].label ==null) ||  (viewModel.device.value.relays![viewModel.device.value.inputs![i].out??0].label!.isEmpty)){
                                                            label = "رله ${(viewModel.device.value.inputs?[i].out??0) +1}";
                                                          }else{
                                                           label =viewModel.device.value.relays![viewModel.device.value.inputs?[i].out??0].label!;
                                                          }
                                                          return GestureDetector(
                                                            onTap: () {
                                                              showModalBottomSheet(
                                                                  context: context,
                                                                  elevation: 20,
                                                                  constraints: BoxConstraints(maxHeight: 380),
                                                                  backgroundColor: white,
                                                                  builder: (context) {
                                                                    return buildInputModal(context, i);
                                                                  });
                                                            },
                                                            child: Stack(
                                                              alignment:Alignment.center,

                                                              children: [

                                                                Container(
                                                                  decoration: BoxDecoration(
                                                                      color: white,
                                                                      // Color(int.tryParse("0xff${colorBox[0]}") ?? 0),
                                                                      border: Border.all(color: sharp),
                                                                      boxShadow: [
                                                                        // BoxShadow(color: Colors.white54, blurRadius: 5, spreadRadius: -3),
                                                                      ],
                                                                      borderRadius: BorderRadius.circular(16)),
                                                                  margin: const EdgeInsets.symmetric(vertical: 4),
                                                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                                  height: 60,
                                                                  child: Row(
                                                                    textDirection: TextDirection.ltr,
                                                                    mainAxisAlignment: MainAxisAlignment.end,
                                                                    children: [
                                                                      ((viewModel.device.value.inputs?[i].value != null) &&
                                                                              (viewModel.device.value.inputs![i].value![0] == "s"))
                                                                          ? const Icon(
                                                                              Icons.security,
                                                                              color: sharp,
                                                                            )
                                                                          : ((viewModel.device.value.inputs?[i].value != null) &&
                                                                                  (viewModel.device.value.inputs![i].value![0] == "p"))
                                                                              ? const Icon(
                                                                                  Icons.water_drop_outlined,
                                                                                  color: sharp,
                                                                                )
                                                                              : const SizedBox(),
                                                                      Column(
                                                                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                                        children: [
                                                                          // Text("${i + 1}",style: TextStyle(color: base),),

                                                                          Text(
                                                                            " ورودی ${i + 1}",
                                                                            style: TextStyle(color: Colors.black, fontSize: 12),
                                                                          ),
                                                                          (viewModel.device.value.inputs?[i].out != null)
                                                                              ? SizedBox(
                                                                            width : 240,
                                                                                child: Text(
                                                                                    " متصل به  $label در حالت ${viewModel.device.value.inputs?[i].type== "s" ? "دزدگیر":"پمپ"}",
                                                                                    style: TextStyle(color: Colors.black, fontSize: 12),
                                                                                  ),
                                                                              )
                                                                              : const SizedBox(),
                                                                        ],
                                                                      ),
                                                                    ],
                                                                  ),
                                                                ),
                                                                if((viewModel.device.value.inputs?[i].state ?? false))
                                                                Align(
                                                                  alignment:Alignment.centerLeft,
                                                                  child: Container(
                                                                    alignment:Alignment.center,

                                                                    decoration: const BoxDecoration(
                                                                        color: black,
                                                                        // Color(int.tryParse("0xff${colorBox[0]}") ?? 0),

                                                                        borderRadius:BorderRadius.only(topLeft: Radius.circular(12),bottomLeft: Radius.circular(12))),
                                                                    margin: const EdgeInsets.symmetric(vertical: 4,horizontal: 1),

                                                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                                    height: 58,
                                                                    width : 90,
                                                                    child:  Text((viewModel.device.value.inputs?[i].state ?? false) ?"فعال" : "خاموش",style: TextStyle(color: base),)
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          );
                                                        }),
                                                  ),
                                                );
                                              }),
                                        ],
                                      ),
                                    ),
                                  ),
                                ]
                              :

                              /// profiles 0
                              [
                                  Padding(
                                    padding: EdgeInsets.only(top: 24, right: 10, bottom: 24),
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
                                                    viewModel.device.value.label == null
                                                        ? "دستگاه هوشمند"
                                                        : viewModel.device.value.label!.isEmpty
                                                            ? "دستگاه هوشمند"
                                                            : viewModel.device.value.label!,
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
                                                        return Text(viewModel.device.value.connected?.localDateTime() ?? "-",
                                                            style: TextStyle(color: text, fontSize: 10), textDirection: TextDirection.rtl);
                                                      }),
                                                  InkWell(
                                                    onTap: () async {
                                                      // if (viewModel.device.value.setting != null && viewModel.device.value.setting!.callOnAlert != null) {
                                                      //   viewModel.selectedPage.value = 0;
                                                      // } else {
                                                      viewModel.updateDevice();
                                                      // await viewModel.syncDevice();

                                                      // viewModel.selectedPage.value = 0;
                                                      // }
                                                    },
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
                                          onTap: () {
                                            showModalBottomSheet(
                                                context: Get.context!,
                                                elevation: 20,
                                                backgroundColor: white,
                                                useSafeArea: true,
                                                isScrollControlled: true,
                                                builder: (context) {
                                                  return buildDeviceNameModal(context);
                                                });
                                          },
                                          child: Container(
                                              margin: const EdgeInsets.only(left: 8),
                                              decoration: const BoxDecoration(shape: BoxShape.circle, color: black),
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
                                  Align(
                                    alignment: Alignment.centerRight,
                                    child: Padding(
                                      padding: const EdgeInsets.only(right: 16.0, top: 8, bottom: 8, left: 8),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Align(
                                            alignment: Alignment.topCenter,
                                            child: Icon(
                                              Icons.electrical_services,
                                              color: black,
                                            ),
                                          ),
                                          Text("مشخصات دستگاه", style: TextStyle(color: button_1, fontFamily: MyFont.bold), textDirection: TextDirection.rtl),
                                        ],
                                      ),
                                    ),
                                  ),
                                  ListView(
                                    padding: const EdgeInsets.symmetric(horizontal: 24),
                                    shrinkWrap: true,
                                    children: [
                                      buildRowDetail(title: "نام دستگاه", desc: device.label ?? ""),
                                      buildRowDetail(title: "مدل", desc: device.model ?? ""),
                                      buildRowDetail(title: "تعداد خروجی", desc: device.outStates?.length.toString() ?? ""),
                                      buildRowDetail(title: "تعداد ورودی", desc: device.inStates?.length.toString() ?? ""),
                                      buildRowDetail(title: "شماره سریال", desc: device.mac ?? ""),
                                      buildRowDetail(title: "اپراتور", desc: device.operator ?? "ندارد"),
                                      buildRowDetail(title: "شماره سیم دستگاه", desc: device.phone ?? "ثبت نشده"),
                                    ],
                                  ),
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

  Widget buildSettingRow(String title, Function(bool) onChange, dynamic value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        value.runtimeType == int
            ? Padding(
                padding: const EdgeInsets.only(left: 16.0, bottom: 16.0),
                child: Text(value.toString()),
              )
            : value.runtimeType == bool
                ? Switch.adaptive(value: value, onChanged: onChange)
                : SizedBox(
                    height: 44,
                  ),
        Text(
          title,
          style: TextStyle(color: dark_black, fontSize: 16),
        ),
      ],
    );
  }

  Container buildInputModal(BuildContext context, int index) {
    return Container(
      padding: const EdgeInsets.only(top: 8, right: 8, left: 8, bottom: 24),
      width: double.infinity,
      child: Column(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Expanded(child: SizedBox()),
            Expanded(
              flex: 2,
              child: TitleText(
                title: "تنظیم ورودی ${index + 1}",
                color: dark_black,
                size: 20,
                weight: FontWeight.w800,
              ),
            ),
            Expanded(
                child: Align(
                    alignment: Alignment.centerRight,
                    child: IconButton(
                        padding: EdgeInsets.only(right: 8),
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        icon: const Icon(
                          Icons.cancel,
                          color: dark_blue,
                          size: 30,
                        ))))
          ],
        ),
        buildInfo(text: "اتصال یک ورودی به خروجی مورد نظر"),

        Obx(
          () => Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              viewModel.inputType.value != InputType.disable
                  ? Expanded(
                      flex: 3,
                      child: Row(
                        children: [
                          Directionality(
                            textDirection: TextDirection.rtl,
                            child: DropdownMenu(
                              label: Text("خروجی"),
                              textStyle: TextStyle(color: dark_black),
                              trailingIcon: const Icon(
                                Icons.arrow_drop_down_sharp,
                                size: 20,
                                color: dark_black,
                              ),
                              initialSelection: 1,
                              selectedTrailingIcon: SizedBox(),
                              width: 120,
                              inputDecorationTheme: InputDecorationTheme(
                                  fillColor: base,
                                  contentPadding: const EdgeInsets.symmetric(horizontal: 8),
                                  filled: true,
                                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))),
                              onSelected: (t) {
                                print(t);

                                viewModel.selectedGate = (t as int);
                              },
                              dropdownMenuEntries: List.generate(
                                  viewModel.device.value.relays?.length ?? 0,
                                  (i) => DropdownMenuEntry(
                                        labelWidget: Text(
                                          "${i + 1}",
                                          textDirection: TextDirection.rtl,
                                          textAlign: TextAlign.right,
                                          style: const TextStyle(color: dark_black),
                                        ),
                                        value: i,
                                        label: "${i + 1}",
                                      )),
                            ),
                          ),
                          const  Padding(
                            padding: EdgeInsets.only(left: 24.0),
                            child: Text("متصل به", style: TextStyle(color: dark_black, fontSize: 14)),
                          ),
                        ],
                      ),
                    )
                  : const Expanded(flex: 3, child: SizedBox()),
              Expanded(
                flex: 2,
                child: Directionality(
                  textDirection: TextDirection.rtl,
                  child: DropdownMenu(
                    label: Text("حالت عملکرد"),
                    textStyle: TextStyle(color: dark_black),
                    trailingIcon: const Icon(
                      Icons.arrow_drop_down_sharp,
                      size: 20,
                      color: dark_black,
                    ),
                    initialSelection: viewModel.inputType.value,
                    selectedTrailingIcon: SizedBox(),
                    width: 140,
                    inputDecorationTheme: InputDecorationTheme(
                        fillColor: base,
                        contentPadding: EdgeInsets.symmetric(horizontal: 8),
                        filled: true,
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))),
                    onSelected: (t) {
                      viewModel.inputType.value = t!;
                    },
                    dropdownMenuEntries: InputType.values
                        .map((e) => DropdownMenuEntry(
                              labelWidget: Text(
                                e == InputType.disable
                                    ? "غیر فعال"
                                    : e == InputType.pump
                                        ? "پمپ"
                                        : "دزدگیر",
                                textDirection: TextDirection.rtl,
                                textAlign: TextAlign.right,
                                style: TextStyle(color: dark_black),
                              ),
                              value: e,
                              trailingIcon: Icon(e == InputType.disable
                                  ? Icons.notifications_active
                                  : e == InputType.pump
                                      ? Icons.water_drop
                                      : Icons.security),
                              label: e == InputType.disable
                                  ? "غیر فعال"
                                  : e == InputType.pump
                                      ? "پمپ"
                                      : "دزدگیر",
                            ))
                        .toList(),
                  ),
                ),
              ),
            ],
          ),
        ),
        buildInfo(
          text: "حالت دزدگیر: با تحریک ورودی، پیامک و تماس با شماره مدیر برقرار خواهد شد ",
          icon: Icons.security,
        ),
        buildInfo(
          text: "حالت پمپ: درصورت عدم تحریک ورودی، خروجی روشن خواهد شد ",
          icon: Icons.water_drop,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              BottomButton(
                padding: 0,
                minWidth: 170,
                title: "ذخیره",
                onPressed: () {
                  viewModel.setInput(index);
                },
              ),
              BottomButton(
                padding: 0,
                minWidth: 170,
                bgColor: base,
                txtColor: grey,
                title: "انصراف",
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        )
      ]),
    );
  }

  Widget buildDeviceNameModal(BuildContext context) {
    return MyBottomSheet(
      title: "نام دستگاه",
      body: Column(
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              SizedBox(
                width: 280,
                child: TextFormField(
                  textAlign: TextAlign.right,
                  textAlignVertical: TextAlignVertical.top,
                  decoration: const InputDecoration(),
                  autofocus: true,
                  style: const TextStyle(fontSize: 20, color: button_1, fontWeight: FontWeight.w900),
                  controller: viewModel.deviceNameController,
                  onChanged: (value) {
                    if (value != (device.label ?? "")) {
                      viewModel.labelIsEdited.value = true;
                    } else {
                      viewModel.labelIsEdited.value = false;
                    }
                  },
                ),
              ),
              // Positioned(
              //   left: 0,
              //   child: viewModel.labelIsEdited.value
              //       ? InkWell(
              //     onTap: () {
              //       print("tap");
              //       if (viewModel.isLoading.value) {
              //         return;
              //       }
              //       viewModel.editDeviceLabel();
              //     },
              //     child: viewModel.isLoading.value
              //         ? const CircularProgressIndicator()
              //         : const Icon(
              //       textDirection: TextDirection.ltr,
              //       Icons.send,
              //       color: Colors.greenAccent,
              //       size: 26,
              //     ),
              //   )
              //       : const Icon(
              //     Icons.edit,
              //     color: grey,
              //     size: 16,
              //   ),
              // ),
              // Positioned(
              //     right: 220,
              //     child: viewModel.labelIsEdited.value
              //         ? InkWell(
              //       onTap: () {
              //         // viewModel.labelController.text = viewModel.device.relays![selectedRelay].label ?? "";
              //         viewModel.labelIsEdited.value = false;
              //       },
              //       child: const Icon(
              //         Icons.cancel,
              //         color: Colors.red,
              //         size: 16,
              //       ),
              //     )
              //         : const SizedBox()),
            ],
          ),
          SizedBox(
            height: 24,
          ),
          buildInfo(text: "این نام فقط برای تشخیص دستگاه است و کاربرد دیگری ندارد"),
        ],
      ),
      onCloseTap: () {
        viewModel.labelIsEdited.value = false;
      },
      onSubmit: () {
        if (viewModel.isLoading.value) {
          return;
        }
        viewModel.editDeviceLabel(context);
      },
    );
  }

  Container drawer(Size size) {
    return Container(
      color: base,
      width: 310,
      height: size.height,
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
                            viewModel.device.value.label == null
                                ? "دستگاه هوشمند"
                                : viewModel.device.value.label!.isEmpty
                                    ? "دستگاه هوشمند"
                                    : viewModel.device.value.label!,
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
                                return Text(viewModel.device.value.lastUpdate?.localDateTime() ?? "-",
                                    style: TextStyle(color: text, fontSize: 10), textDirection: TextDirection.rtl);
                              }),
                          InkWell(
                            onTap: () async {
                              // if (viewModel.device.value.setting != null && viewModel.device.value.setting!.callOnAlert != null) {
                              //   viewModel.selectedPage.value = 0;
                              // } else {
                              viewModel.updateDevice();
                              // await viewModel.syncDevice();

                              // viewModel.selectedPage.value = 0;
                              // }
                            },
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
                  onTap: () {
                    showModalBottomSheet(
                        context: Get.context!,
                        elevation: 20,
                        backgroundColor: white,
                        useSafeArea: true,
                        isScrollControlled: true,
                        builder: (context) {
                          return buildDeviceNameModal(context);
                        });
                  },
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
        onTap: () {
          Get.to(() => SimRegister());
        },
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Text(
            title,
            style: TextStyle(fontSize: 20, color: dark_black),
            textDirection: TextDirection.rtl,
          ),
        ),
      );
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
        height: 64,
        decoration: BoxDecoration(
            color: navbar,
            borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
            boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 12, spreadRadius: 8)]),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Expanded(
              child: GestureDetector(
                onTap: () {
                  viewModel.selectedPage.value = 0;
                },
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Container(
                      height: 20,
                      width: 20,
                      decoration: BoxDecoration(
                          boxShadow: viewModel.selectedPage.value == 0 ? [const BoxShadow(color: Colors.black12, spreadRadius: 2, blurRadius: 20)] : []),
                    ),
                    Icon(
                      Icons.settings_rounded,
                      color: viewModel.selectedPage.value == 0 ? button_1 : grey,
                      size: viewModel.selectedPage.value == 0 ? 34 : 22,
                    )
                    // SvgPicture.asset(
                    //   "asset/img/setting.svg",
                    //
                    //   color:viewModel.selectedPage.value == 0 ? button_1: sharp,
                    //   height: viewModel.selectedPage.value == 0 ? 34 : 22,
                    // ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: GestureDetector(
                onTap: () {
                  viewModel.selectedPage.value = 1;
                },
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Container(
                      height: 20,
                      width: 20,
                      decoration: BoxDecoration(
                          boxShadow: viewModel.selectedPage.value == 1 ? [const BoxShadow(color: Colors.black12, spreadRadius: 2, blurRadius: 20)] : []),
                    ),
                    Icon(
                      Icons.home_filled,
                      color: viewModel.selectedPage.value == 1 ? button_1 : grey,
                      size: viewModel.selectedPage.value == 1 ? 34 : 22,
                    )

                    // SvgPicture.asset(
                    //   "asset/img/home.svg",
                    //   color: viewModel.selectedPage.value == 1 ? button_1:sharp,
                    //   height: viewModel.selectedPage.value == 1 ? 38 : 28,
                    // ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: GestureDetector(
                onTap: () {
                  viewModel.selectedPage.value = 2;
                },
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Container(
                      height: 20,
                      width: 20,
                      decoration:
                          BoxDecoration(boxShadow: viewModel.selectedPage.value == 2 ? [BoxShadow(color: dark_blue, spreadRadius: 0.5, blurRadius: 25)] : []),
                    ),
                    SvgPicture.asset(
                      "asset/img/person.svg",
                      color: viewModel.selectedPage.value == 2 ? button_1 : sharp,
                      height: viewModel.selectedPage.value == 2 ? 38 : 28,
                    ),
                    // Icon(Icons.person_rounded, size: viewModel.selectedPage.value == 2 ? 36 : 24, color: sharp),
                    // Text("مدیریت",style: selected,)
                  ],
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
  Size get preferredSize => const Size.fromHeight(110);

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Padding(
      padding: const EdgeInsets.only(left: 16,right: 16 ),
      child: Column(
        children: [
          /// status
          Container(
            height: 16,
            margin: const EdgeInsets.only(
              top: 42,
            ),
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
                              "${viewModel.device.value.temperature ?? "0"}°",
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
                        style: TextStyle(fontFamily: MyFont.regular, fontSize: 16),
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
                      .toList()
                  ),
                          GetBuilder<HomeViewModel>(
                  init: HomeViewModel(),
                  builder: (v) {
                    print((DateTime.now().toUtc().millisecondsSinceEpoch ~/ Duration.millisecondsPerSecond) - (v.device.value.connected ?? 0));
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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Obx(
                () => Text(((viewModel.device.value.connected ?? 0)).localDateTime() ?? "-",
                    style: const TextStyle(fontSize: 12, color: grey), textAlign: TextAlign.center),
              ),
              InkWell(
                onTap: () => viewModel.updateDevice(),
                child: const Row(
                  children: [
                    Padding(
                      padding: EdgeInsets.only(right: 4.0),
                      child: Icon(
                        Icons.update,
                        size: 14,
                        color: grey,
                      ),
                    ),
                    Text(
                      "آخرین بروزرسانی",
                      style: TextStyle(fontSize: 10, color: grey, fontWeight: FontWeight.w600),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

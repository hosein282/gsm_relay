import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:gsm_relay/screens/scenario/security_scenario.dart';
import 'package:sleek_circular_slider/sleek_circular_slider.dart';

import '../../data/constants/constants.dart';
import '../../data/models/relay/relay.dart';
import '../../data/repo/remote/api_constants.dart';
import '../../utils/widgets/bottom_button.dart';
import '../../utils/widgets/dialog.dart';
import '../../utils/widgets/font_family.dart';
import '../../utils/widgets/modal.dart';
import '../../utils/widgets/settingRow.dart';
import '../../utils/widgets/title_text.dart';
import 'home.dart';
import 'home_viewmodel.dart';

class ControlPanel extends StatelessWidget {
  ControlPanel({required this.viewModel, super.key});

  HomeViewModel viewModel;
  double borderRadius = 32;
  List<BoxShadow>? shadows = const [BoxShadow(color: gradienr_1, blurRadius: 3, spreadRadius: 0.5)];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Obx(
          () => Container(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            color: white,
            child: buildSettingRow(
                title: "حالت دزدگیر",
                onChange: (v) => viewModel.toggleSetting(v, 0),
                value: viewModel.device.value.setting?.securityMode ?? false,
                icon: Icons.security,
                hint: "با فعال کردن سیستم امنیتی، با تحریک هر یک از ورودی های دیجیتال ، خروجی های تنظیم شده روشن می شوند",
              setting: InkWell(
                  onTap: (){
                    Get.to(()=>SecurityScenario());
                  },
                  child: const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8.0),
                    child: Icon(Icons.settings,color: grey,size: 18,),
                  ))
            ),
          ),
        ),
        const SizedBox(
          height: 6,
        ),
        Directionality(
          textDirection: TextDirection.rtl,
          child: Container(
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
                  viewModel.tabIndex.value = p;
                },
                // labelColor: black,
                unselectedLabelColor: grey,
                labelColor: base,
                labelStyle: TextStyle(fontFamily: MyFont.bold),
                overlayColor: const WidgetStatePropertyAll(base),
                indicatorPadding: const EdgeInsets.symmetric(horizontal: 4,vertical: 4),
                padding: const EdgeInsets.symmetric(horizontal: 0),
                dividerColor: Colors.transparent,
                indicatorColor:black,
                dividerHeight: 0,
                // labelStyle: TextStyle(color: button_1, fontFamily: MyFont.bold),
                // dividerColor: white,
                indicatorSize: TabBarIndicatorSize.tab,
                controller: viewModel.tabBarController,
                tabAlignment: TabAlignment.fill,

                tabs: [
                  Tab(
                // text: "خروجی ها",
                icon: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  // Padding(
                  //   padding: const EdgeInsets.only(left: 8.0),
                  //   child: SvgPicture.asset(
                  //     "asset/img/out.svg",
                  //     height: 20,
                  //     color: sharp,
                  //   ),
                  // ),
                  const Text(
                    'خروجی ها',
                  ),
                ]),
                height: 32,
              ),
              Tab(
                icon: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  // Padding(
                  //   padding: const EdgeInsets.only(left: 8.0),
                  //   child: SvgPicture.asset(
                  //     "asset/img/input.svg",
                  //     height: 20,
                  //     color: sharp,
                  //
                  //   ),
                  // ),
                  const Text(
                    'ورودی ها',
                  ),
                ]),
                height: 32,
              ),
              const Tab(
                icon: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  // Padding(
                  //   padding: const EdgeInsets.only(left: 8.0),
                  //   child: Icon(
                  //     Icons.waves,
                  //     color: sharp,
                  //     size: 20,
                  //   ),
                  // ),
                  const Text(
                    'PWM',
                  ),
                ]),
                    //   ),
                    //
                    // ]),
                  ),
                ],
              ),

          ),
        ),
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(colors: [gradienr_7,gradienr_2],begin: Alignment.topCenter,end: Alignment.bottomCenter,stops: [0,1])
          ),
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height * .665,
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: TabBarView(
              // physics: const NeverScrollableScrollPhysics(),
              controller: viewModel.tabBarController,
              clipBehavior: Clip.none,
              children: [
                /// OUTPUTS
                GetBuilder<HomeViewModel>(
                  init: HomeViewModel(),
                  builder: (v) {
                    return Directionality(
                      textDirection: TextDirection.rtl,
                      child: GridView.builder(
                          padding: const EdgeInsets.only(left: 12, right: 12, top: 8, bottom: 86),
                          shrinkWrap: true,
                          itemCount: viewModel.device.value.relays?.length ?? 0,
                          scrollDirection: Axis.vertical,
                          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2, childAspectRatio: 1.1, crossAxisSpacing: 12, mainAxisSpacing: 12),
                          itemBuilder: (c, index) {
                            int count = 0;
                            // print(e.type);
                            Relay e = viewModel.device.value.relays![index];
                            IconData icon = type.firstWhereOrNull((a) => (e.type ?? "switch") == a["name"])?["icon"] ?? Icons.power_settings_new_rounded;
                            Color color = Color(int.tryParse((e.state ?? false) ? "0xff4cc9f0" : "0xff8d99ae")!);
                            return Container(
                              clipBehavior: Clip.antiAlias,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(borderRadius),
                                  // color: (e.state ?? false) ? black : white2,
                                  // border: Border
                                  gradient: (e.state ?? false) ?  LinearGradient(
                                    colors: [ black , black],
                                    stops: const [0.1, 0.9],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight
                                  ): LinearGradient(colors:[white2,white] )
                                  // begin: const Alignment(-.9, 0.0),
                                  // end: const Alignment(1.0, 1.1),

                                  // ),
                                  // boxShadow: shadows
                              ),
                              padding: const EdgeInsets.only(right: 16, left: 16, bottom: 16, top: 16),
                              child: Column(
                                textDirection: TextDirection.rtl,
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  /// Switch
                                  Row(
                                    textDirection: TextDirection.ltr,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: Column(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          crossAxisAlignment: CrossAxisAlignment.end,
                                          children: [
                                            Icon(
                                              icon,
                                              color: (e.state ?? false) ? base : button_4,
                                              size: 26,
                                            ),
                                            const SizedBox(
                                              height: 8,
                                            ),

                                            // /// button type
                                            // InkWell(
                                            //   onTap: () {
                                            //     viewModel.toggleActionTypeRelay(index);
                                            //   },
                                            //   child: Padding(
                                            //     padding: const EdgeInsets.only(top: 8.0),
                                            //     child: Container(
                                            //       width: 50,
                                            //       padding: EdgeInsets.all(4),
                                            //       decoration: BoxDecoration(borderRadius: BorderRadius.circular(8), color: button_3.withAlpha(50)),
                                            //       child: Row(
                                            //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            //         children: [
                                            //           Icon(
                                            //             (e.action == "0")
                                            //                 ? Icons.lock
                                            //                 : (e.action == "1")
                                            //                     ? Icons.timer
                                            //                     : Icons.electric_bolt,
                                            //             color: (e.state ?? false) ? base : button_4,
                                            //             size: 12,
                                            //           ),
                                            //           Text(
                                            //             (e.action == "0")
                                            //                 ? "قفل"
                                            //                 : (e.action == "1")
                                            //                     ? "${e.actionTime} ثانیه"
                                            //                     : "لحظه ای",
                                            //             style: TextStyle(color: (e.state ?? false) ? base : button_4, fontSize: 8),
                                            //           ),
                                            //         ],
                                            //       ),
                                            //     ),
                                            //   ),
                                            // ),
                                          ],
                                        ),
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
                                                            e.label == null || (e.label ?? "").isEmpty ? "رله ${index + 1}" : e.label ?? "",
                                                            style: TextStyle(
                                                                fontSize: 15, color: (e.state ?? false) ? white_blue : button_4, fontFamily: MyFont.bold),
                                                          )),
                                                    ],
                                                  ),
                                                ),
                                                const SizedBox(
                                                  height: 8,
                                                ),
                                                Text(
                                                  (e.state ?? false) ? " روشن" : "خاموش",
                                                  style: TextStyle(color: (e.state ?? false) ? base : gradienr_4, fontSize: 10),
                                                ),
                                              ],
                                            ),
                                          ),

                                          /// Buttons
                                          GestureDetector(
                                            onTap: () {
                                              if (e.isLoading ?? false) {
                                                return;
                                              }

                                              if (e.timer != null && e.timer?.type != TimerType.disable) {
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
                                            child: Stack(
                                              children: [
                                                Container(
                                                  decoration: BoxDecoration(
                                                    borderRadius: BorderRadius.circular(50),
                                                    color: (e.state ?? false) ? base : base2,
                                                  ),
                                                  height: 64,
                                                  width: 38,
                                                ),
                                                AnimatedPositioned(
                                                  top: (e.state ?? false) ? 1 : 27,
                                                  right: 0,
                                                  left: 0,
                                                  curve: Curves.linearToEaseOut,
                                                  duration: const Duration(milliseconds: 300),
                                                  child: Obx(
                                                    () => Container(
                                                      height: 34,
                                                      width: 34,
                                                      decoration: BoxDecoration(
                                                        // border: Border.all(color: gradienr_3),
                                                        shape: BoxShape.circle,
                                                        color: (e.state ?? false) ? sharp : white,
                                                      ),
                                                      margin: const EdgeInsets.symmetric(vertical: 1),
                                                      child: (viewModel.device.value.relays![index].isLoading ?? false)
                                                          ? const CupertinoActivityIndicator(
                                                              color: dark_blue,
                                                            )
                                                          : Icon(
                                                              Icons.power_settings_new_rounded,
                                                              size: 22,
                                                              weight: 1,
                                                              color: (e.state ?? false) ? white : button_4,
                                                            ),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          )
                                        ],
                                      ),
                                    ],
                                  ),

                                  /// Timer Details
                                  e.timer?.type == TimerType.disable
                                      ? InkWell(
                                          onTap: () {
                                            viewModel.setTimer(index);
                                          },
                                          child: const SizedBox()
                                          // const Padding(
                                          //   padding: EdgeInsets.only(right: 8.0),
                                          //   child: Column(
                                          //     children: [
                                          //       Align(
                                          //           alignment: Alignment.centerRight,
                                          //           child: Text(
                                          //             "بدون تایمر",
                                          //             style: TextStyle(color: white, fontSize: 10),
                                          //           )),
                                          //     ],
                                          //   ),
                                          // ),
                                          )
                                      : Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                                          //timer text
                                          if (e.timer?.type == TimerType.startStop)
                                            Row(
                                              textDirection: TextDirection.ltr,
                                              mainAxisAlignment: MainAxisAlignment.end,
                                              children: [
                                                Text(
                                                  "از ساعت : ${e.timer?.timer?.substring(11, 13)} : ${e.timer?.timer?.substring(8, 10)}  الی  ${e.timer?.timer?.substring(16, 18)} : ${e.timer?.timer?.substring(13, 15)} ",
                                                  textDirection: TextDirection.rtl,
                                                  style: TextStyle(color: (e.state ?? false) ? base : button_4, fontSize: 10),
                                                ),
                                                Padding(
                                                  padding: EdgeInsets.only(
                                                    left: 2.0,
                                                  ),
                                                  child: Icon(
                                                    Icons.timelapse_sharp,
                                                    size: 16,
                                                    color: (e.state ?? false) ? base : button_4,
                                                  ),
                                                )
                                              ],
                                            )
                                          else if (e.timer?.type == TimerType.interval)
                                            Center(
                                              child: Row(
                                                textDirection: TextDirection.ltr,
                                                mainAxisAlignment: MainAxisAlignment.end,
                                                children: [
                                                  Text(
                                                    "هر ${e.timer?.perH} ساعت  ${e.timer?.timer?.substring(14, 16)} :${e.timer?.timer?.substring(11, 13)}  روشن",
                                                    style: TextStyle(color: (e.state ?? false) ? base : button_4, fontSize: 10),
                                                  ),
                                                  Padding(
                                                    padding: EdgeInsets.only(left: 2.0),
                                                    child: Icon(
                                                      Icons.history_toggle_off,
                                                      size: 16,
                                                      color: (e.state ?? false) ? base : button_4,
                                                    ),
                                                  )
                                                ],
                                              ),
                                            )
                                          else if (e.timer?.type == TimerType.temp)
                                            Center(
                                              child: Row(
                                                textDirection: TextDirection.ltr,
                                                mainAxisAlignment: MainAxisAlignment.end,
                                                children: [
                                                  Text(
                                                    "${e.timer?.temperature}° ${e.timer!.timer?[0] == "c" ? "بالاتر از " : "پایینتر از "}",
                                                    style: TextStyle(color: (e.state ?? false) ? base : button_4, fontSize: 10),
                                                    textDirection: TextDirection.ltr,
                                                  ),
                                                  Padding(
                                                    padding: const EdgeInsets.only(left: 2.0),
                                                    child: Icon(
                                                      (e.timer!.timer?[0] == "h") ? Icons.local_fire_department_rounded : Icons.ac_unit,
                                                      size: 16,
                                                      color: (e.state ?? false) ? base : button_4,
                                                    ),
                                                  )
                                                ],
                                              ),
                                            )
                                          else if (e.timer?.type == TimerType.cyclic)
                                            Center(
                                              child: Row(
                                                textDirection: TextDirection.ltr,
                                                mainAxisAlignment: MainAxisAlignment.end,
                                                children: [
                                                  Text(
                                                    "${e.timer?.cycleM} دقیقه روشن ${e.timer?.cycleM} خاموش",
                                                    style: TextStyle(color: (e.state ?? false) ? base : button_4, fontSize: 10),
                                                    textDirection: TextDirection.rtl,
                                                  ),
                                                  Padding(
                                                    padding: EdgeInsets.only(left: 2.0),
                                                    child: Icon(
                                                      Icons.repeat_sharp,
                                                      size: 16,
                                                      color: (e.state ?? false) ? base : button_4,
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
                                            Icon(
                                              Icons.tune_rounded,
                                              color: (e.state ?? false) ? base : button_4,
                                              size: 20,
                                            ),
                                            // SvgPicture.asset(
                                            //   "asset/img/setting.svg",
                                            //   color: white,
                                            //   height: 18,
                                            // ),
                                            InkWell(
                                              onTap: () {
                                                viewModel.toggleActionTypeRelay(index);
                                              },
                                              child: Padding(
                                                padding: const EdgeInsets.only(top: 8.0),
                                                child: Container(
                                                  // width: 50,
                                                  padding: EdgeInsets.all(4),
                                                  // decoration: BoxDecoration(borderRadius: BorderRadius.circular(8), color: button_3.withAlpha(50)),
                                                  child: Row(
                                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                    children: [
                                                      Icon(
                                                        (e.action == "0")
                                                            ? Icons.lock
                                                            : (e.action == "1")
                                                            ? Icons.timer
                                                            : Icons.electric_bolt,
                                                        color: (e.state ?? false) ? base : button_4,
                                                        size: 12,
                                                      ),
                                                      SizedBox(width: 6,),
                                                      Text(
                                                        "خروجی ${index + 1}",
                                                        style: TextStyle(color: (e.state ?? false) ? base : button_4, fontSize: 10),
                                                      ),
                                                      // Text(
                                                      //   (e.action == "0")
                                                      //       ? "قفل"
                                                      //       : (e.action == "1")
                                                      //       ? "${e.actionTime} ثانیه"
                                                      //       : "لحظه ای",
                                                      //   style: TextStyle(color: (e.state ?? false) ? base : button_4, fontSize: 8),
                                                      // ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }),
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
                          child: ListView(
                            children: [
                              // Text(
                              //   " دماسنج ها ",
                              //   style: TextStyle(color: Colors.black, fontSize: 12),
                              // ),

                              /// Temps
                              GridView.builder(
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 3,
                                    childAspectRatio: 1.8,
                                    crossAxisSpacing: 8,
                                    mainAxisSpacing: 0.0,
                                  ),
                                  itemCount: viewModel.device.value.temps?.length ?? 0,
                                  itemBuilder: (context, i) {
                                    int t = (viewModel.device.value.temps?[i] ?? 0).toInt();
                                    // ColorTween col = ColorTween(begin: Color.fromARGB(255, 149, 220, 249), end: Color.fromARGB(255, 250, 220, 41));
                                    // if (t <= -10 ) {
                                    //   col = ColorTween(begin: Color.fromARGB(255, 100, 220, 249), end: Color.fromARGB(255, 250, 240, 141));
                                    // } else if (t>-10 && t <= 6) {
                                    //   col = ColorTween(begin: Color.fromARGB(255, 169, 222, 249), end: Color.fromARGB(255, 169, 250, 104));
                                    // } else if (t > 6 && t < 30) {
                                    //   col = ColorTween(begin: Color.fromARGB(125, 255, 88, 85), end: Color.fromARGB(255, 255, 41, 41));
                                    // } else {
                                    //   col = ColorTween(begin: Color.fromARGB(255, 255, 0, 30), end: Color.fromARGB(255, 255, 4, 41));
                                    // }

                                    return GestureDetector(
                                      onTap: () {},
                                      child: Container(
                                        decoration: BoxDecoration(
                                            color: gr3, // col.lerp((t+27 ) / 223),
                                            // Color(int.tryParse("0xff${colorBox[0]}") ?? 0),
                                            // border: Border.all(color: base),
                                            // gradient: LinearGradient(colors:
                                            // [gr1,gr2],
                                            //   stops: [0.0,1.0],
                                            //
                                            //   begin: Alignment.topLeft,
                                            //   end: Alignment.bottomRight,
                                            // ),
                                            boxShadow: shadows,
                                            borderRadius: BorderRadius.circular(borderRadius)),
                                        margin: const EdgeInsets.symmetric(vertical: 4),
                                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                        height: 80,
                                        child: Row(
                                          textDirection: TextDirection.ltr,
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            Stack(
                                              clipBehavior: Clip.none,
                                              children: [
                                                Column(
                                                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                                                  crossAxisAlignment: CrossAxisAlignment.center,
                                                  children: [
                                                    // Text("${i + 1}",style: TextStyle(color: base),),

                                                    Row(
                                                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                                                      children: [
                                                        Padding(
                                                          padding: EdgeInsets.only(left: 8),
                                                          child: Text(
                                                            " دماسنج ${i + 1}",
                                                            style: TextStyle(color: base, fontSize: 14),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                    Row(
                                                      mainAxisAlignment: MainAxisAlignment.center,
                                                      children: [
                                                        if ((viewModel.device.value.temps?[i] ?? 0.0) != -127.0)
                                                          Text(
                                                            "${((viewModel.device.value.temps?[i] ?? 0.0))}°C",
                                                            style:
                                                                TextStyle(color: base, fontSize: 18, fontFamily: MyFont.regular, fontWeight: FontWeight.w600),
                                                            textDirection: TextDirection.ltr,
                                                            textAlign: TextAlign.center,
                                                          )
                                                        else
                                                          Text(
                                                            "بدون سنسور",
                                                            style: TextStyle(color: base, fontSize: 14, fontFamily: MyFont.regular),
                                                          )
                                                      ],
                                                    )
                                                  ],
                                                ),
                                                Positioned(
                                                  left: -50,
                                                  top: -20,
                                                  child: Icon(
                                                    Icons.device_thermostat_rounded,
                                                    color: base.withAlpha(30),
                                                    size: 100,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  }),

                              /// digitals
                              GridView.builder(
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    childAspectRatio: 2.5,
                                    crossAxisSpacing: 8,
                                    mainAxisSpacing: 0.0,
                                  ),
                                  itemCount: viewModel.device.value.inputs?.length ?? 0,
                                  itemBuilder: (context, i) {
                                    return GestureDetector(
                                      onTap: () {
                                        showModalBottomSheet(
                                            context: context,
                                            elevation: 20,
                                            isScrollControlled: true,
                                            backgroundColor: white,
                                            builder: (context) {
                                              return buildInputNameModal(context, i, ConditionType.digital);
                                            });
                                      },
                                      child: Obx(
                                        () => Container(
                                          decoration: BoxDecoration(
                                              color: (viewModel.device.value.inputs?[i].state ?? false) ? black : white2,
                                              // gradient: RadialGradient(
                                              //     colors: (viewModel.device.value.inputs?[i].state ?? false) ? [org2, org1] : [b1, b2],
                                              //     stops: [0.0, 1.0],
                                              //     radius: 3.5
                                              //     // begin: Alignment.topLeft,
                                              //     // end: Alignment.bottomRight,
                                              //     ),

                                              // Color(int.tryParse("0xff${colorBox[0]}") ?? 0),
                                              // border: Border.all(color: org2),
                                              boxShadow: shadows,
                                              borderRadius: BorderRadius.circular(borderRadius / 2)),
                                          margin: const EdgeInsets.symmetric(vertical: 4),
                                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                                          height: 60,
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Text("${"دیجیتال"} ${i + 1}", style: TextStyle(color:
                                                  (viewModel.device.value.inputs?[i].state ?? false) ? base: grey, fontSize: 14)),
                                                  Align(
                                                      alignment: Alignment.topLeft,
                                                      child: Icon(
                                                        (viewModel.device.value.inputs?[i].state ?? false) ? Icons.toggle_on : Icons.toggle_off_outlined,
                                                        color:  (viewModel.device.value.inputs?[i].state ?? false) ? base: sharp,
                                                      )),
                                                ],
                                              ),
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [

                                                  Text(viewModel.device.value.inputs?[i].label ?? " ${"دیجیتال"} ${i + 1}",
                                                      style:  TextStyle(
                                                        color:  (viewModel.device.value.inputs?[i].state ?? false) ? base: text,
                                                        fontSize: 16,
                                                      )),
                                                  Text((viewModel.device.value.inputs?[i].type ?? "0") == "1" ? "خاموش فعال" : "روشن فعال",
                                                      style: TextStyle(
                                                        color:  (viewModel.device.value.inputs?[i].state ?? false) ? base: text,
                                                        fontSize: 12,
                                                      )),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    );
                                  }),

                              /// analogs
                              GridView.builder(
                                  physics: const NeverScrollableScrollPhysics(),
                                  shrinkWrap: true,
                                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 1,
                                    childAspectRatio: 4.5,
                                    crossAxisSpacing: 8,
                                    mainAxisSpacing: 0.0,
                                  ),
                                  itemCount: viewModel.device.value.analog?.length ?? 0,
                                  itemBuilder: (context, i) {
                                  if(kDebugMode)  print(viewModel.device.value.analog?[i].voltage);
                                    return GestureDetector(
                                      onTap: () {
                                        showModalBottomSheet(
                                            context: context,
                                            elevation: 20,
                                            isScrollControlled: true,
                                            backgroundColor: white,
                                            builder: (context) {
                                              return buildInputNameModal(context, i, ConditionType.analog);
                                            });
                                      },
                                      child: Container(
                                        decoration: BoxDecoration(
                                            color: white2,
                                            // Color(int.tryParse("0xff${colorBox[0]}") ?? 0),
                                            // border: Border.all(color: gradienr_5),
                                            // gradient: RadialGradient(colors:
                                            //
                                            // [b2,b2],
                                            //   stops: [0.0,1.0],
                                            //     radius: 2.5
                                            //
                                            // ),
                                            boxShadow: shadows,
                                            borderRadius: BorderRadius.circular(borderRadius / 2)),
                                        margin: const EdgeInsets.symmetric(vertical: 4),
                                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                                        height: 80,
                                        child: Row(
                                          textDirection: TextDirection.ltr,
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          crossAxisAlignment: CrossAxisAlignment.center,
                                          children: [
                                            Column(
                                              children: [
                                                Text(
                                                  "${((viewModel.device.value.analog?[i].voltage ?? 0) / 40.96).toInt()}%",
                                                  style: const TextStyle(color: grey, fontSize: 16),
                                                ),
                                                Stack(
                                                  alignment: Alignment.center,
                                                  clipBehavior: Clip.none,
                                                  children: [
                                                    Container(
                                                      width: 120,
                                                      alignment: Alignment.center,
                                                      decoration: const BoxDecoration(
                                                          // Color(int.tryParse("0xff${colorBox[0]}") ?? 0),
                                                          color: white_blue,
                                                          borderRadius: BorderRadius.all(Radius.circular(12))),
                                                      margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 1),
                                                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                      height: 4,
                                                    ),
                                                    Positioned(
                                                      left: ((viewModel.device.value.analog?[i].voltage ?? 0)) * 120 / 4096,
                                                      child: Container(
                                                        width: 8,
                                                        height: 8,
                                                        alignment: Alignment.center,
                                                        decoration: const BoxDecoration(
                                                          shape: BoxShape.circle,
                                                          color: black,
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                            Column(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              crossAxisAlignment: CrossAxisAlignment.center,
                                              children: [
                                                // Text("${i + 1}",style: TextStyle(color: base),),
                                                Text(
                                                  " ${"آنالوگ"} ${i + 1}",
                                                  style: const TextStyle(color: text, fontSize: 14),
                                                ),
                                                Text(
                                                  viewModel.device.value.analog?[i].label ?? " ${"سنسور"} ${i + 1}",
                                                  style: const TextStyle(
                                                    color: text,
                                                    fontSize: 16,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  }),

                              /// RF Wireless
                              // GridView.builder(
                              //     shrinkWrap: true,
                              //     physics:const NeverScrollableScrollPhysics(),
                              //     gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                              //       crossAxisCount: 2,
                              //       childAspectRatio: 3,
                              //       crossAxisSpacing: 8,
                              //       mainAxisSpacing: 0.0,
                              //     ),
                              //     itemCount: viewModel.device.value.inputs?.length ?? 0,
                              //     itemBuilder: (context, i) {
                              //
                              //       return GestureDetector(
                              //         onTap: () {
                              //           showModalBottomSheet(
                              //               context: context,
                              //               elevation: 20,
                              //               isScrollControlled: true,
                              //               backgroundColor: white,
                              //               builder: (context) {
                              //                 return buildInputNameModal(context, i,ConditionType.digital);
                              //               });
                              //         },
                              //         child: Obx(()=> Container(
                              //           decoration: BoxDecoration(
                              //               color: button_3,
                              //               gradient: RadialGradient(colors:
                              //               (viewModel.device.value.inputs?[i].state??false)?
                              //               [org2,org1]:
                              //               [b1,b2],
                              //                   stops: [0.0,1.0],
                              //                   radius: 3.5
                              //                 // begin: Alignment.topLeft,
                              //                 // end: Alignment.bottomRight,
                              //               ),
                              //
                              //               // Color(int.tryParse("0xff${colorBox[0]}") ?? 0),
                              //               // border: Border.all(color: org2),
                              //               boxShadow: [
                              //                 if(viewModel.device.value.inputs?[i].state??false)
                              //
                              //                   BoxShadow(color: org1.withAlpha(150), blurRadius: 8, spreadRadius: 1),
                              //               ],
                              //               borderRadius: BorderRadius.circular(borderRadius)),
                              //           margin: const EdgeInsets.symmetric(vertical: 4),
                              //           padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              //           height: 60,
                              //           child: Stack(
                              //             children: [
                              //               Positioned(
                              //                 right:0,
                              //                 child:  Align(
                              //                   alignment: Alignment.centerRight,
                              //                   child:  Text(
                              //                     " ${ " دیجیتال"} ${i + 1}",
                              //                     style: TextStyle(color: text, fontSize: 14),
                              //                   ),
                              //                 ),),
                              //               Align(
                              //                 alignment: Alignment.center,
                              //
                              //                 child: Text(
                              //                   viewModel.device.value.inputs?[i].label??  " ${ "دیجیتال"} ${i + 1}",
                              //                   style: TextStyle(color: text, fontSize: 16),
                              //                 ),
                              //               ),
                              //               Align(
                              //                   alignment: Alignment.topLeft,
                              //
                              //                   child: Icon((viewModel.device.value.inputs?[i].state??false)?Icons.toggle_on : Icons.toggle_off_outlined ,color: text,)
                              //               ),
                              //             ],
                              //           ),
                              //         ),
                              //         ),
                              //       );
                              //     }),
                            ],
                          ),
                        ),
                      );
                    }),

                /// PWM
                ListView.builder(
                  // physics: NeverScrollableScrollPhysics(),
                  padding: EdgeInsets.symmetric(horizontal: 4, vertical: 4),
                  itemCount: viewModel.device.value.pwm?.length ?? 0,
                  itemBuilder: (c, i) {
                    var item = viewModel.device.value.pwm?[i];
                    RxDouble angle = ((((item?.value ?? 0) * 4.6) / 100) + (-2.33)).obs;

                    return Obx(
                      () => Container(
                        height: 160,
                        margin: const EdgeInsets.symmetric(vertical: 4),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(borderRadius),
                          gradient: const LinearGradient(
                            colors: [button_1, button_2],
                            //(viewModel.device.value.pwm?[i].isLoading ?? false) ? [button_3, button_4] :
                            stops: [0, 0.9],
                            begin: Alignment(-.9, 0.0),
                            end: Alignment(1.0, 1.1),
                          ),
                        ),
                        padding: const EdgeInsets.only(right: 10, left: 10, bottom: 8, top: 8),
                        width: MediaQuery.of(context).size.width,
                        child: Row(
                          textDirection: TextDirection.rtl,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            /// Setting Icon
                            Expanded(
                              flex: 1,
                              child: Align(
                                alignment: Alignment.centerRight,
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 6.0),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Align(
                                          alignment: Alignment.centerRight,
                                          child: Text(
                                            item?.label == null || (item?.label ?? "").isEmpty ? "دیمر ${i + 1}" : item?.label ?? "",
                                            style: TextStyle(fontSize: 14, color: white, fontFamily: MyFont.bold),
                                          )),
                                      Text(
                                        "خروجی ${i + 1}",
                                        style: TextStyle(color: base, fontSize: 10),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),

                            /// Switch
                            Expanded(
                              flex: 2,
                              child: Row(
                                textDirection: TextDirection.ltr,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  /// Degrees
                                  Stack(alignment: Alignment.center, children: [
                                    // ...List.generate(10, (c) {
                                    //   return Transform.rotate(
                                    //     angle: (-3 * 3.14 / 4) + (c * (0.52)), // - 3 * 3.14 / 4,
                                    //     child: Transform.translate(
                                    //       offset: Offset(0, -66),
                                    //       child: Container(
                                    //         margin: EdgeInsets.all(4),
                                    //         height: 8,
                                    //         width: 1,
                                    //         decoration: BoxDecoration(color: black, boxShadow: [
                                    //           BoxShadow(
                                    //             blurStyle: BlurStyle.inner,
                                    //             color: Colors.white,
                                    //             spreadRadius: 0.5,
                                    //             blurRadius: 21,
                                    //           ),
                                    //         ]),
                                    //       ),
                                    //     ),
                                    //   );
                                    // }),

                                    /// Slider
                                    IgnorePointer(
                                      ignoring: (viewModel.device.value.pwm?[i].isLoading ?? false),
                                      child: SleekCircularSlider(
                                          initialValue: ((item?.value) ?? 0).toDouble(),
                                          min: 0,
                                          max: 100,
                                          appearance: CircularSliderAppearance(
                                              animationEnabled: !(viewModel.device.value.pwm?[i].isLoading ?? false),
                                              customColors: CustomSliderColors(
                                                dotColor: white,
                                                // hideShadow: true,
                                                dynamicGradient: false,
                                                trackColor: base,
                                                progressBarColor: primary,
                                              ),
                                              size: 120,
                                              infoProperties: InfoProperties(
                                                  mainLabelStyle: TextStyle(fontFamily: MyFont.digital, color: base, fontSize: 40, fontWeight: FontWeight.w900),
                                                  modifier: (double value) {
                                                    final roundedValue = value.ceil().toInt().toString();
                                                    return '$roundedValue';
                                                  }),
                                              customWidths: CustomSliderWidths(
                                                  progressBarWidth: 10,
                                                  handlerSize: (viewModel.device.value.pwm?[i].isLoading ?? false) ? 0 : 8,
                                                  trackWidth: 2)),
                                          onChange: (double value) {
                                            // print(value);

                                            // angle.value = (((value * 4.6) / 100) + (-2.33));
                                            viewModel.setPwm(i, value.ceilToDouble());
                                          }),
                                    ),
                                    //
                                    // Transform.rotate(
                                    //   angle: angle.value, // - 3 * 3.14 / 4,
                                    //   child: Transform.translate(
                                    //     offset: Offset(0, -49),
                                    //     child: Container(
                                    //       height: 16,
                                    //       width: 4,
                                    //       decoration: BoxDecoration(
                                    //           color: black,
                                    //           borderRadius: BorderRadius.only(bottomRight: Radius.circular(8), bottomLeft: Radius.circular(8)),
                                    //           boxShadow: [
                                    //             BoxShadow(
                                    //               blurStyle: BlurStyle.inner,
                                    //               color: Colors.white,
                                    //               spreadRadius: 0.5,
                                    //               blurRadius: 21,
                                    //             ),
                                    //           ]),
                                    //     ),
                                    //   ),
                                    // )
                                  ]),

                                  Stack(
                                    alignment: Alignment.center,
                                    children: [
                                      // Container(
                                      //   alignment: Alignment.center,
                                      //   height: 140,
                                      //   width: 140,
                                      //   decoration: BoxDecoration(
                                      //     shape: BoxShape.circle,
                                      //     color: base.withAlpha(128),
                                      //   ),
                                      // ),
                                      // Container(
                                      //   alignment: Alignment.center,
                                      //   height: 110,
                                      //   width: 110,
                                      //   decoration: BoxDecoration(
                                      //       shape: BoxShape.circle,
                                      //       color: base,
                                      //       gradient: LinearGradient(
                                      //         begin: FractionalOffset.topCenter,
                                      //         end: FractionalOffset.bottomCenter,
                                      //         tileMode: TileMode.repeated,
                                      //         colors: [
                                      //           Colors.grey.withAlpha(0),
                                      //           Colors.black26,
                                      //         ],
                                      //         stops: [0.999, 1.0],
                                      //       ),
                                      //       boxShadow: [
                                      //         BoxShadow(
                                      //           blurStyle: BlurStyle.inner,
                                      //           color: Colors.white,
                                      //           spreadRadius: 0.5,
                                      //           blurRadius: 21,
                                      //         ),
                                      //         BoxShadow(blurStyle: BlurStyle.outer, color: Colors.black54, spreadRadius: .5, blurRadius: 12),
                                      //       ]),
                                      //   // child: Text(
                                      //   //   (item?.value ?? 0).toString(),
                                      //   //   style: TextStyle(color: dark_blue, fontSize: 20),
                                      //   // )
                                      // ),
                                    ],
                                  ),
                                ],
                              ),
                            ),

                            Expanded(
                              flex: 1,
                              child: InkWell(
                                onTap: () {
                                  // viewModel.setTimer(i);
                                },
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    const Icon(
                                      Icons.waves_rounded,
                                      color: white,
                                      size: 24,
                                    ),
                                    // SvgPicture.asset(
                                    //   "asset/img/setting.svg",
                                    //   color: white,
                                    //   height: 18,
                                    // ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget buildInputNameModal(BuildContext context, int index, ConditionType type) {
    String hint = "";
 String inType = "LOW";
    if (type == ConditionType.digital) {
      hint = (viewModel.device.value.inputs?[index].label == null || viewModel.device.value.inputs![index].label!.isEmpty)
          ? "دیجیتال ${index + 1}"
          : viewModel.device.value.inputs![index].label!;
      viewModel.labelController.text = viewModel.device.value.inputs?[index].label??"";
      // set type

    } else {
      hint = (viewModel.device.value.analog?[index].label == null || viewModel.device.value.analog![index].label!.isEmpty)
          ? "آنالوگ ${index + 1}"
          : viewModel.device.value.analog![index].label!;
    }
    // print(hint);
    return MyBottomSheet(
      title: "تنظیمات ورودی",
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 4.0,horizontal: 16),
            child: Column(
              children: [
                const Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                     "نام ورودی",
                    style: TextStyle(fontSize: 14, color: sharp),),
                ),
                SizedBox(
                  width: 280,
                  height: 60,
                  child: TextFormField(
                    textAlign: TextAlign.center,
                    maxLength: 12,
                    textAlignVertical: TextAlignVertical.top,
                    decoration: InputDecoration(
                        contentPadding: const EdgeInsets.only(bottom: 8), hintText: hint, hintStyle: const TextStyle(color: grey, fontSize: 14)),
                    style: const TextStyle(fontSize: 24, color: sharp),
                    controller: viewModel.labelController,
                    onChanged: (value) {
                      // if (value != viewModel.device.value.inputs![index].label) {
                      //   viewModel.labelIsEdited.value = true;
                      // } else {
                      //   viewModel.labelIsEdited.value = false;
                      // }
                    },
                  ),
                ),
              ],
            ),

            // Text(
            //   viewModel.device.relays![selectedRelay].label ?? "",
            //   style: const TextStyle(fontSize: 32, color: primary),
          ),
          const SizedBox(
            height: 24,
          ),
          if(type == ConditionType.digital )
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 4.0,horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [

                SizedBox(
                  width: 120,
                  child: DropdownButtonFormField<dynamic>(
                    decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        isDense: true),
                    items: [
                  DropdownMenuItem<dynamic>(
                  value: "LOW",
                    child: Text("LOW",style: TextStyle(fontSize: 14),),
                    onTap: () {
                      // viewModel.inputVariable.value = {...e};
                      // print("start =>$e");

                    },
                  ),
                  DropdownMenuItem<dynamic>(
                    value: "HIGH",
                    child: Text("HIGH"),
                    onTap: () {
                    },
                  ),
                    ],
                    onChanged: (value) {
                      inType = value == "HIGH" ? "0" : "1";
                    },
                    style: TextStyle(color: sharp),
                    value: viewModel.device.value.inputs?[index].type == "1" ?  "LOW" :"HIGH" ,
                  ),
                ),
                const Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    "حالت  فعال ورودی",
                    style: TextStyle(fontSize: 14, color: sharp),),
                ),
              ],
            ),

            // Text(
            //   viewModel.device.relays![selectedRelay].label ?? "",
            //   style: const TextStyle(fontSize: 32, color: primary),
          ),
          const SizedBox(
            height: 24,
          ),

          if (!viewModel.useInternet.value) buildInfo(text: "برای تغییر این نام یک پیامک ارسال می شود و در دستگاه ذخیره می شود"),
        ],
      ),
      onCloseTap: () {
        viewModel.labelController.clear();
        Navigator.pop(context);
      },
      onSubmit: () {
        Map<String, String> payload = {};

        if (viewModel.isLoading.value) {
          return;
        }
        if(viewModel.labelController.text != viewModel.device.value.inputs?[index].label){
          if (type == ConditionType.digital) {
            List l = (viewModel.device.value.i_labels ?? "").split(',');
            l = [...l, ...List.filled((viewModel.device.value.inputs?.length ?? 0) - l.length, "")];
            l[index] = viewModel.labelController.text;
            payload["i_labels"] = l.join(',');
          } else if (type == ConditionType.analog) {
            // List l = (viewModel.device.value.a_labels??"").split(',');
            List<String> l = viewModel.device.value.analog?.map((e) => e.label ?? "").toList() ?? [];
            l = [...l, ...List.filled((viewModel.device.value.analog?.length ?? 0) - l.length, "")];

            l[index] = viewModel.labelController.text;
            payload["a_labels"] = l.join(',');
          }

          viewModel.updateRelayInternet(event: MqttEvent.label, gpio: index, label: payload);

        }
    if(type == ConditionType.digital && inType != viewModel.device.value.inputs?[index].type) {
      viewModel.updateRelayInternet(event: MqttEvent.inType, gpio: index, program: inType);
    }

    // print(viewModel.labelController.text);
        // print(payload);

        Navigator.pop(context);

        // viewModel.editLabel(selectedRelay);
      },
    );
  }

// Container buildInputModal(BuildContext context, int index) {
//   viewModel.inputType.value = viewModel.device.value.inputs?[index].type == 's'
//       ? InputType.security
//       : viewModel.device.value.inputs?[index].type == 'p'
//       ? InputType.pump
//       : InputType.disable;
//   viewModel.selectedGate = ((viewModel.device.value.inputs?[index].out ?? 0) + 1);
// if(kDebugMode)  print(viewModel.selectedGate);
//   return Container(
//     padding: const EdgeInsets.only(top: 8, right: 8, left: 8, bottom: 24),
//     width: double.infinity,
//     child: Column(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
//       Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           const Expanded(child: SizedBox()),
//           Expanded(
//             flex: 2,
//             child: TitleText(
//               title: "تنظیم ورودی ${index + 1}",
//               color: dark_black,
//               size: 20,
//               weight: FontWeight.w800,
//             ),
//           ),
//           Expanded(
//               child: Align(
//                   alignment: Alignment.centerRight,
//                   child: IconButton(
//                       padding: EdgeInsets.only(right: 8),
//                       onPressed: () {
//                         Navigator.pop(context);
//                       },
//                       icon: const Icon(
//                         Icons.cancel,
//                         color: dark_blue,
//                         size: 30,
//                       ))))
//         ],
//       ),
//       buildInfo(text: "اتصال یک ورودی به خروجی مورد نظر"),
//       Obx(
//             () => Row(
//           mainAxisAlignment: MainAxisAlignment.end,
//           children: [
//             viewModel.inputType.value != InputType.disable
//                 ? Expanded(
//               flex: 3,
//               child: Row(
//                 children: [
//                   Directionality(
//                     textDirection: TextDirection.rtl,
//                     child: DropdownMenu(
//                       label: Text("خروجی"),
//                       textStyle: TextStyle(color: dark_black),
//                       trailingIcon: const Icon(
//                         Icons.arrow_drop_down_sharp,
//                         size: 20,
//                         color: dark_black,
//                       ),
//                       initialSelection: (viewModel.selectedGate - 1).abs(),
//                       selectedTrailingIcon: const SizedBox(),
//                       width: 120,
//                       inputDecorationTheme: InputDecorationTheme(
//                           fillColor: base,
//                           contentPadding: const EdgeInsets.symmetric(horizontal: 8),
//                           filled: true,
//                           border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))),
//                       onSelected: (t) {
//                       if(kDebugMode)  print(t);
//
//                         viewModel.selectedGate = (t as int);
//                       },
//                       dropdownMenuEntries: List.generate(
//                           viewModel.device.value.relays?.length ?? 0,
//                               (i) => DropdownMenuEntry(
//                             labelWidget: Text(
//                               "${i + 1}",
//                               textDirection: TextDirection.rtl,
//                               textAlign: TextAlign.right,
//                               style: const TextStyle(color: dark_black),
//                             ),
//                             value: i,
//                             label: "${i + 1}",
//                           )),
//                     ),
//                   ),
//                   const Padding(
//                     padding: EdgeInsets.only(left: 24.0),
//                     child: Text("متصل به", style: TextStyle(color: dark_black, fontSize: 14)),
//                   ),
//                 ],
//               ),
//             )
//                 : const Expanded(flex: 3, child: SizedBox()),
//             Expanded(
//               flex: 2,
//               child: Directionality(
//                 textDirection: TextDirection.rtl,
//                 child: DropdownMenu(
//                   label: Text("حالت عملکرد"),
//                   textStyle: TextStyle(color: dark_black),
//                   trailingIcon: const Icon(
//                     Icons.arrow_drop_down_sharp,
//                     size: 20,
//                     color: dark_black,
//                   ),
//                   initialSelection: viewModel.inputType.value,
//                   selectedTrailingIcon: SizedBox(),
//                   width: 140,
//                   inputDecorationTheme: InputDecorationTheme(
//                       fillColor: base,
//                       contentPadding: EdgeInsets.symmetric(horizontal: 8),
//                       filled: true,
//                       border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))),
//                   onSelected: (t) {
//                     viewModel.inputType.value = t!;
//                   },
//                   dropdownMenuEntries: InputType.values
//                       .map((e) => DropdownMenuEntry(
//                     labelWidget: Text(
//                       e == InputType.disable
//                           ? "غیر فعال"
//                           : e == InputType.pump
//                           ? "پمپ"
//                           : "دزدگیر",
//                       textDirection: TextDirection.rtl,
//                       textAlign: TextAlign.right,
//                       style: TextStyle(color: dark_black),
//                     ),
//                     value: e,
//                     trailingIcon: Icon(e == InputType.disable
//                         ? Icons.notifications_active
//                         : e == InputType.pump
//                         ? Icons.water_drop
//                         : Icons.security),
//                     label: e == InputType.disable
//                         ? "غیر فعال"
//                         : e == InputType.pump
//                         ? "پمپ"
//                         : "دزدگیر",
//                   ))
//                       .toList(),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//       buildInfo(
//         text: "حالت دزدگیر: با تحریک ورودی، پیامک و تماس با شماره مدیر برقرار خواهد شد ",
//         icon: Icons.security,
//       ),
//       buildInfo(
//         text: "حالت پمپ: درصورت عدم تحریک ورودی، خروجی روشن خواهد شد ",
//         icon: Icons.water_drop,
//       ),
//       Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 8.0),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             BottomButton(
//               padding: 0,
//               minWidth: 170,
//               title: "ذخیره",
//               onPressed: () {
//                 viewModel.setInput(index);
//               },
//             ),
//             BottomButton(
//               padding: 0,
//               minWidth: 170,
//               bgColor: base,
//               txtColor: grey,
//               title: "انصراف",
//               onPressed: () {
//                 Navigator.pop(context);
//               },
//             ),
//           ],
//         ),
//       )
//     ]),
//   );
// }
}

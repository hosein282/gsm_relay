import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_utils/get_utils.dart';
import 'package:gsm_relay/data/constants/constants.dart';
import 'package:gsm_relay/data/models/relay/timer.dart';
import 'package:gsm_relay/screens/home/home_viewmodel.dart';
import 'package:gsm_relay/screens/login/login.dart';
import 'package:gsm_relay/utils/widgets/extensions.dart';
import 'package:gsm_relay/utils/widgets/font_family.dart';
import 'package:gsm_relay/utils/widgets/snack_bar.dart';
import 'package:shamsi_date/shamsi_date.dart';

import '../../data/models/relay/profile.dart';
import '../../data/models/relay/relay.dart';
import '../../utils/widgets/bottom_button.dart';
import '../../utils/widgets/dialog.dart';
import '../../utils/widgets/title_text.dart';

class Home extends StatelessWidget {
  Home({required this.device, super.key}) {
    // stats = device.relays!;
    viewModel.device = device;
  }
  Profile device;
  // List<Relay> stats = [];

  HomeViewModel viewModel = Get.put(HomeViewModel());

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return PopScope(
      onPopInvoked: (a) async {
        print(a);
      },
      child: GestureDetector(
        onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
        child: Scaffold(
          appBar: AppBar(
              toolbarHeight: 60,
              backgroundColor: white,
              automaticallyImplyLeading: false,
              centerTitle: true,
              // actions: [
              //   Builder(builder: (context) {
              //     return InkWell(
              //         onTap: () {
              //           Scaffold.of(context).openEndDrawer();
              //         },
              //         child: const Padding(
              //           padding: EdgeInsets.only(right: 18.0),
              //           child: Icon(
              //             Icons.menu_rounded,
              //             size: 44,
              //             color: base,
              //           ),
              //         ));
              //   })
              // ],
              title: Obx(
                () => Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(
                      width: 200,
                      child: TextFormField(
                        textAlign: TextAlign.center,
                        textAlignVertical: TextAlignVertical.center,
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                        ),
                        style: const TextStyle(fontSize: 34, color: primary, fontWeight: FontWeight.w900),
                        controller: viewModel.deviceNameController,
                        onChanged: (value) {
                          if (value != (device.name ?? "")) {
                            viewModel.labelIsEdited.value = true;
                          } else {
                            viewModel.labelIsEdited.value = false;
                          }
                        },
                      ),
                    ),
                    Positioned(
                      right: 0,
                      child: viewModel.labelIsEdited.value
                          ? InkWell(
                              onTap: () {
                                print("tap");
                                if (viewModel.isLoading.value) {
                                  return;
                                }
                                viewModel.editDeviceLabel();
                              },
                              child: viewModel.isLoading.value
                                  ? const CircularProgressIndicator()
                                  : const Icon(
                                      textDirection: TextDirection.ltr,
                                      Icons.send,
                                      color: Colors.greenAccent,
                                      size: 26,
                                    ),
                            )
                          : const Icon(
                              Icons.edit,
                              color: base,
                              size: 16,
                            ),
                    ),
                    Positioned(
                        left: 0,
                        child: viewModel.labelIsEdited.value
                            ? InkWell(
                                onTap: () {
                                  // viewModel.labelController.text = viewModel.device.relays![selectedRelay].label ?? "";
                                  viewModel.labelIsEdited.value = false;
                                },
                                child: const Icon(
                                  Icons.cancel,
                                  color: Colors.red,
                                  size: 16,
                                ),
                              )
                            : const SizedBox()),
                  ],
                ),
              )),
          // endDrawer: drawer(size),

          bottomNavigationBar: navBar(viewModel: viewModel),
          backgroundColor: white,
          body: Center(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  Container(
                    height: 36,
                    margin: EdgeInsets.symmetric(vertical: 8),
                    decoration: BoxDecoration(color: dark_blue, borderRadius: BorderRadius.circular(12)),
                    child: GetBuilder(
                        init: HomeViewModel(),
                        builder: (v) {
                          return Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              Expanded(
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.thermostat,
                                      size: 16,
                                    ),
                                    Text(
                                      "${viewModel.device.temperature ?? "0"}°",
                                      textDirection: TextDirection.rtl,
                                    ),
                                  ],
                                ),
                              ),
                              Expanded(
                                  child: Text(
                                "${viewModel.device.operator?.capitalize ?? "نا مشخص"}  ",
                                textDirection: TextDirection.ltr,
                                textAlign: TextAlign.center,
                                style: TextStyle(fontFamily: Shabnam.regular, fontSize: 16),
                              )),
                              Expanded(
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    ...List.generate(6, (i) {
                                      bool f = (viewModel.device.signal ?? 1) > (i * 5);
                                      return Container(
                                        alignment: Alignment.topCenter,
                                        margin: EdgeInsets.only(right: 2),
                                        width: 2,
                                        height: (i + 1) * 2,
                                        color: f ? Colors.black : grey,
                                      );
                                    }),
                                  ],
                                ),
                              ),
                            ],
                          );
                        }),
                  ),
                  InkWell(
                    onTap: () {
                      viewModel.syncDevice();
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        GetBuilder<HomeViewModel>(
                            init: HomeViewModel(),
                            builder: (v) {
                              return Text(viewModel.device.lastUpdate?.localDateTime() ?? "-",
                                  style: TextStyle(color: dark_black, fontSize: 12), textDirection: TextDirection.rtl);
                            }),
                        const Row(
                          children: [
                            Text("آخرین به روز رسانی", style: TextStyle(color: black, fontSize: 12), textDirection: TextDirection.rtl),
                            Icon(
                              Icons.refresh,
                              color: black,
                            )
                          ],
                        )
                      ],
                    ),
                  ),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Padding(
                      padding: const EdgeInsets.only(right: 16.0, top: 4),
                      child: Text("خروجی ها", style: TextStyle(color: primary), textDirection: TextDirection.rtl),
                    ),
                  ),
                  GetBuilder<HomeViewModel>(
                    init: HomeViewModel(),
                    builder: (v) {
                      return GridView.builder(
                        shrinkWrap: true,
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 0.9,
                          crossAxisSpacing: 8,
                          mainAxisSpacing: 0.0,
                        ),
                        itemCount: 4,
                        itemBuilder: (c, index) {
                          // double width = 0.0;
                          // double startPosition = 0.0;
                          // double endPosition = 0.0;
                          // startPosition =
                          //     (((viewModel.device.relays![index].timer!.startH ?? 0) * 10) + ((viewModel.device.relays![index].timer!.startM ?? 1) / 6));
                          // endPosition = (((viewModel.device.relays![index].timer!.endH ?? 0) * 10) + ((viewModel.device.relays![index].timer!.endM ?? 1) / 6));
                          //
                          // width = (endPosition - startPosition).abs();
                          int count = 0;

                          List<int> pers = [];

                          // pers.add(count);
                          // while ((count + (viewModel.device.relays![index].timer!.perH ?? 1)) < 24) {
                          //   count += viewModel.device.relays![index].timer!.perH ?? 1;
                          //   pers.add(count);
                          // }
                          IconData icon = type.firstWhereOrNull((a) => viewModel.device.relays![index].type == a["name"])?["icon"];

                          String col = "0xff${colorBox[index]}";
                          Color color = Color(int.tryParse(col) ?? 0xffffff);

                          return Container(
                            clipBehavior: Clip.antiAlias,
                            margin: const EdgeInsets.symmetric(
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color: color,
                            ),
                            padding: const EdgeInsets.only(right: 8, left: 6, bottom: 0, top: 6),
                            child: Column(
                              textDirection: TextDirection.rtl,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                InkWell(
                                  onTap: () {
                                    viewModel.setTimer(index);
                                  },
                                  child: Align(
                                    alignment: Alignment.centerRight,
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          "${index + 1}",
                                          style: TextStyle(color: base),
                                        ),
                                        const Icon(
                                          Icons.settings,
                                          color: white,
                                          size: 16,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),

                                /// Label
                                Expanded(
                                  child: Column(
                                    children: [
                                      Icon(
                                        icon,
                                        color: white,
                                        size: 48,
                                      ),
                                      const SizedBox(
                                        height: 8,
                                      ),
                                      Align(
                                          alignment: Alignment.center,
                                          child: Text(
                                            viewModel.device.relays![index].label == "r${index + 1}"
                                                ? "کلید ${index + 1}"
                                                : viewModel.device.relays![index].label!,
                                            style: const TextStyle(fontSize: 16, color: white, fontWeight: FontWeight.w700),
                                          )),
                                    ],
                                  ),
                                ),
                                viewModel.device.relays![index].timer?.type == TimerType.disable
                                    ? InkWell(
                                        onTap: () {
                                          viewModel.setTimer(index);
                                        },
                                        child: const Column(
                                          children: [
                                            Align(
                                                alignment: Alignment.center,
                                                child: Text(
                                                  "بدون تایمر",
                                                  style: TextStyle(color: white, fontSize: 10),
                                                )),
                                          ],
                                        ),
                                      )
                                    : Column(crossAxisAlignment: CrossAxisAlignment.center, children: [
                                        // weekdays
                                        // viewModel.device.relays![index].timer!.days != null && viewModel.device.relays![index].timer!.days!.isNotEmpty
                                        //     ? SizedBox(
                                        //         height: 16,
                                        //         child: ListView.builder(
                                        //             reverse: true,
                                        //             shrinkWrap: true,
                                        //             scrollDirection: Axis.horizontal,
                                        //             itemCount: 7,
                                        //             itemBuilder: (c, i) {
                                        //               return Padding(
                                        //                 padding: const EdgeInsets.symmetric(horizontal: 4.5),
                                        //                 child: Text(
                                        //                   weekDays[i].toString(),
                                        //                   style: TextStyle(
                                        //                       fontSize: 10,
                                        //                       color: ((viewModel.device.relays![index].timer?.days?[i]) ?? -1) == -1 ? blue : black),
                                        //                 ),
                                        //               );
                                        //             }),
                                        //       )
                                        //     : SizedBox(),
                                        //timer text
                                        if (viewModel.device.relays![index].timer?.type == TimerType.startStop)
                                          Center(
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment.center,
                                              children: [
                                                Text(
                                                  "از ساعت : ${viewModel.device.relays![index].timer?.timer.substring(11, 13)} : ${viewModel.device.relays![index].timer?.timer.substring(8, 10)}  الی  ${viewModel.device.relays![index].timer?.timer.substring(16, 18)} : ${viewModel.device.relays![index].timer?.timer.substring(13, 15)} ",
                                                  textDirection: TextDirection.rtl,
                                                  style: TextStyle(color: white, fontSize: 10),
                                                ),
                                                const Padding(
                                                  padding: EdgeInsets.only(left: 4.0),
                                                  child: Icon(
                                                    Icons.timelapse_sharp,
                                                    size: 16,
                                                    color: white,
                                                  ),
                                                )
                                              ],
                                            ),
                                          )
                                        else if (viewModel.device.relays![index].timer?.type == TimerType.interval)
                                          Center(
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment.center,
                                              children: [
                                                Text(
                                                  "از هر ${viewModel.device.relays![index].timer?.perH} ساعت  ${viewModel.device.relays![index].timer?.timer.substring(14, 16)} :${viewModel.device.relays![index].timer?.timer.substring(11, 13)}  روشن",
                                                  style: TextStyle(color: white, fontSize: 10),
                                                ),
                                                const Padding(
                                                  padding: EdgeInsets.only(left: 4.0),
                                                  child: Icon(
                                                    Icons.history_toggle_off,
                                                    size: 16,
                                                    color: white,
                                                  ),
                                                )
                                              ],
                                            ),
                                          )
                                        else
                                          Center(
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment.center,
                                              children: [
                                                Text(
                                                  "${viewModel.device.relays![index].timer?.temperature}° ${viewModel.device.relays![index].timer!.timer[0] == "h" ? "بالاتر از " : "پایینتر از "}",
                                                  style: const TextStyle(color: white, fontSize: 12),
                                                ),
                                                Padding(
                                                  padding: const EdgeInsets.only(left: 4.0),
                                                  child: Icon(
                                                    (viewModel.device.relays![index].timer!.timer[0] == "h")
                                                        ? Icons.local_fire_department_rounded
                                                        : Icons.ac_unit,
                                                    size: 18,
                                                    color: white,
                                                  ),
                                                )
                                              ],
                                            ),
                                          )
                                      ]),

                                /// Switch
                                GestureDetector(
                                    onTap: () {
                                      // if (viewModel.device.relays![index].isLoading ?? false) {
                                      //   return;
                                      // }
                                      if (viewModel.device.relays![index].timer!.type != TimerType.disable) {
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
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        (viewModel.device.relays![index].state ?? false)
                                            ? const Icon(
                                                Icons.toggle_on,
                                                size: 40,
                                                color: white,
                                              )
                                            : const Icon(
                                                Icons.toggle_off,
                                                size: 40,
                                                color: white,
                                              ),
                                        Text(
                                          (viewModel.device.relays![index].state ?? false) ? " روشن" : "خاموش",
                                          style: TextStyle(color: white),
                                        ),
                                      ],
                                    )),

                                // Switch.adaptive(
                                //   activeColor: primary,
                                //   activeTrackColor: primary.withOpacity(0.2),
                                //   inactiveThumbColor: blue,
                                //   inactiveTrackColor: blue.withOpacity(0.2),
                                //   thumbIcon: WidgetStateProperty.resolveWith((state) {
                                //     state.map((e) => print(e));
                                //     if (state.contains(WidgetState.disabled)) {
                                //     } else if (state.contains(WidgetState.selected)) {
                                //       return Icon(
                                //         Icons.power_settings_new,
                                //         color: base,
                                //       );
                                //     }
                                //     return Icon(
                                //       Icons.power_off,
                                //       color: dark_black,
                                //     );
                                //   }),
                                //   value: viewModel.device.relays![index].state ?? false,
                                //   onChanged: (v) {
                                //     if (viewModel.device.relays![index].isLoading ?? false) {
                                //       return;
                                //     }
                                //     viewModel.toggleRelay(index);
                                //   },
                                // ),
                              ],

                              /// Timer
                              // Expanded(
                              //   flex: 5,
                              //   child: Container(
                              //     padding: const EdgeInsets.only(right: 8.0),
                              //     color: base,
                              //     child: Column(
                              //       crossAxisAlignment: CrossAxisAlignment.center,
                              //       mainAxisAlignment: MainAxisAlignment.spaceAround,
                              //       children: [
                              //         viewModel.device.relays![index].timer?.type == TimerType.disable
                              //             ? InkWell(
                              //                 onTap: () {
                              //                   viewModel.setTimer(index);
                              //                 },
                              //                 child: const Column(
                              //                   children: [
                              //                     Align(alignment: Alignment.center, child: Text("بدون تایمر")),
                              //                     Align(
                              //                         alignment: Alignment.center,
                              //                         child: Text(
                              //                           "+",
                              //                           style: TextStyle(color: Colors.green, fontSize: 24),
                              //                         )),
                              //                   ],
                              //                 ),
                              //               )
                              //             : Column(
                              //                 crossAxisAlignment: CrossAxisAlignment.center,
                              //                 children: [
                              //                   // weekdays
                              //                   viewModel.device.relays![index].timer!.days != null && viewModel.device.relays![index].timer!.days!.isNotEmpty
                              //                       ? SizedBox(
                              //                           height: 16,
                              //                           child: ListView.builder(
                              //                               reverse: true,
                              //                               shrinkWrap: true,
                              //                               scrollDirection: Axis.horizontal,
                              //                               itemCount: 7,
                              //                               itemBuilder: (c, i) {
                              //                                 return Padding(
                              //                                   padding: const EdgeInsets.symmetric(horizontal: 4.5),
                              //                                   child: Text(
                              //                                     weekDays[i].toString(),
                              //                                     style: TextStyle(
                              //                                         fontSize: 10,
                              //                                         color: ((viewModel.device.relays![index].timer?.days?[i]) ?? -1) == -1
                              //                                             ? blue
                              //                                             : black),
                              //                                   ),
                              //                                 );
                              //                               }),
                              //                         )
                              //                       : SizedBox(),
                              //
                              //                   //timer text
                              //                   if (viewModel.device.relays![index].timer?.type == TimerType.startStop)
                              //                     Center(
                              //                       child: Text(
                              //                         "از ساعت : ${viewModel.device.relays![index].timer?.timer.substring(11, 13)} : ${viewModel.device.relays![index].timer?.timer.substring(8, 10)}  الی  ${viewModel.device.relays![index].timer?.timer.substring(16, 18)} : ${viewModel.device.relays![index].timer?.timer.substring(13, 15)} ",
                              //                         textDirection: TextDirection.rtl,
                              //                         style: TextStyle(color: black),
                              //                       ),
                              //                     )
                              //                   else
                              //                     Center(
                              //                         child: Text(
                              //                             "از هر ${viewModel.device.relays![index].timer?.perH} ساعت  ${viewModel.device.relays![index].timer?.timer.substring(14, 16)} :${viewModel.device.relays![index].timer?.timer.substring(11, 13)}  روشن"
                              //                         ,style: TextStyle(color: black),
                              //                         ),
                              //                     ),
                              //
                              //
                              //                   // timeline
                              //                   Row(
                              //                     mainAxisAlignment: MainAxisAlignment.center,
                              //                     children: [
                              //                       Icon(Icons.nightlight_round, color: Colors.blueAccent.shade200, size: 16),
                              //                       Stack(
                              //                         clipBehavior: Clip.none,
                              //                         alignment: Alignment.centerLeft,
                              //                         children: [
                              //                           Container(
                              //                             height: 8,
                              //                             width: 240,
                              //                             decoration: const BoxDecoration(
                              //                               color: Colors.white60,
                              //                             ),
                              //                           ),
                              //
                              //                           // timer texts
                              //                           const Positioned(
                              //                             bottom: -24,
                              //                             right: -20,
                              //                             child: Text("00:00"),
                              //                           ),
                              //
                              //                           const Positioned(
                              //                             bottom: -24,
                              //                             left: -20,
                              //                             child: Text("24:00"),
                              //                           ),
                              //
                              //                           //time line
                              //                           if (viewModel.device.relays![index].timer?.type == TimerType.startStop)
                              //                             Positioned(
                              //                               right: startPosition,
                              //                               child: Container(
                              //                                 height: 8,
                              //                                 width: width,
                              //                                 color: blue,
                              //                               ),
                              //                             )
                              //                           else
                              //                             ...pers.map((e) => Positioned(
                              //                                   right: e * 10,
                              //                                   child: Container(
                              //                                     decoration: BoxDecoration(
                              //                                       color: blue,
                              //                                     ),
                              //                                     height: 8,
                              //                                     width: ((viewModel.device.relays![index].timer!.startH ?? 1) * 10) +
                              //                                         (viewModel.device.relays![index].timer!.startM ?? 1) / 6,
                              //                                   ),
                              //                                 ))
                              //                         ],
                              //                       ),
                              //                       Icon(Icons.sunny, color: Colors.yellow.shade400, size: 16),
                              //                     ],
                              //                   )
                              //                 ],
                              //               ),
                              //       ],
                              //     ),
                              //   ),
                              // ),
                            ),
                          );
                        },
                      );
                    },
                  ),
                  const Align(
                    alignment: Alignment.centerRight,
                    child: Padding(
                      padding: const EdgeInsets.only(right: 16.0, top: 8),
                      child: Text("ورودی ها", style: TextStyle(color: primary), textDirection: TextDirection.rtl),
                    ),
                  ),
                  GetBuilder(
                      init: HomeViewModel(),
                      builder: (v) {
                        return Expanded(
                          child: GridView.builder(
                              shrinkWrap: true,
                              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                childAspectRatio: 3.0,
                                crossAxisSpacing: 8,
                                mainAxisSpacing: 0.0,
                              ),
                              itemCount: viewModel.device.inputs?.length ?? 0,
                              itemBuilder: (context, i) {
                                return GestureDetector(
                                  onTap: () {
                                    showModalBottomSheet(
                                        context: context,
                                        elevation: 20,
                                        constraints: BoxConstraints(maxHeight: 500),
                                        backgroundColor: dark_blue,
                                        builder: (context) {
                                          return buildInputModal(context,i);
                                        });
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                        color: black,
                                        // Color(int.tryParse("0xff${colorBox[0]}") ?? 0),
                                        borderRadius: BorderRadius.circular(12)),
                                    margin: const EdgeInsets.symmetric(vertical: 4),
                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                    height: 60,
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        ((viewModel.device.inputs?[i].value != null) && (viewModel.device.inputs![i].value![0] == "s"))
                                            ? const Icon(
                                                Icons.security,
                                                color: base,
                                              )
                                            : ((viewModel.device.inputs?[i].value != null) && (viewModel.device.inputs![i].value![0] == "p"))
                                                ? const Icon(
                                                    Icons.water_drop_outlined,
                                                    color: base,
                                                  )
                                                : SizedBox(),
                                        Column(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          crossAxisAlignment: CrossAxisAlignment.end,
                                          children: [
                                            // Text("${i + 1}",style: TextStyle(color: base),),

                                            Text(
                                              " ورودی ${i + 1}",
                                              style: TextStyle(color: base),
                                            ),
                                            (viewModel.device.inputs?[i].out != null)
                                                ? Text(
                                                    " متصل به خروجی ${viewModel.device.inputs?[i].out ?? ""}",
                                                    style: TextStyle(color: base),
                                                  )
                                                : SizedBox(),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              }),
                        );
                      }),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Container buildInputModal(BuildContext context ,int index) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 24),
      width: double.infinity,
      child: Column(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        TitleText(
          title: "تنظیم ورودی ${index + 1}",
          color: white,
          size: 20,
          weight: FontWeight.w800,
        ),
        Obx(()=> Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              viewModel.inputType.value != InputType.disable
                  ? Directionality(
                      textDirection: TextDirection.rtl,
                      child: DropdownMenu(
                        label: Text("خروجی"),
                        textStyle: TextStyle(color: white),
                        trailingIcon: const Icon(
                          Icons.arrow_drop_down_sharp,
                          size: 20,
                          color: white,
                        ),
                        initialSelection: 1,
                        selectedTrailingIcon: SizedBox(),
                        width: 120,
                        inputDecorationTheme: InputDecorationTheme(
                            fillColor: dark_blue,
                            contentPadding: const EdgeInsets.symmetric(horizontal: 8),
                            filled: true,
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))),
                        onSelected: ( t) {
                          print(t);

                          viewModel.selectedGate = (t as int );
                        },
                        dropdownMenuEntries: List.generate(
                            viewModel.device.relays?.length ?? 0,
                            (i) => DropdownMenuEntry(
                                  labelWidget: Text(
                                    "${i + 1}",
                                    textDirection: TextDirection.rtl,
                                    textAlign: TextAlign.right,
                                    style: const TextStyle(color: dark_black),
                                  ),
                                  value: i,
                                  label: "${i+1 }",
                                )),
                      ),
                    )
                  : const SizedBox(),

              viewModel.inputType.value != InputType.disable
                  ? const Icon(
                      Icons.keyboard_double_arrow_left_outlined,
                      color: white,
                      size: 20,
                    )
                  : const SizedBox(),
              viewModel.inputType.value != InputType.disable ? const Text("متصل به", style: TextStyle(color: white, fontSize: 14)) : const SizedBox(),
              Directionality(
                textDirection: TextDirection.rtl,
                child: DropdownMenu(
                  label: Text("حالت عملکرد"),
                  textStyle: TextStyle(color: white),
                  trailingIcon: const Icon(
                    Icons.arrow_drop_down_sharp,
                    size: 20,
                    color: white,
                  ),
                  initialSelection: viewModel.inputType.value,
                  selectedTrailingIcon: SizedBox(),
                  width: 140,
                  inputDecorationTheme: InputDecorationTheme(
                      fillColor: dark_blue,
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
                                  ? "فقط پیامک"
                                  : e == InputType.pump
                                      ? "پمپ"
                                      : "دزدگیر",
                              textDirection: TextDirection.rtl,
                              textAlign: TextAlign.right,
                              style: TextStyle(color: dark_black),
                            ),
                            value: e,
                            label: e == InputType.disable
                                ? "فقط پیامک"
                                : e == InputType.pump
                                    ? "پمپ"
                                    : "دزدگیر",
                          ))
                      .toList(),
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              BottomButton(
                minWidth: 180,
                title: "ذخیره",
                onPressed: () {
                  viewModel.setInput(index);
                },
              ),
              BottomButton(
                minWidth: 180,
                bgColor: white,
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

  Container drawer(Size size) {
    return Container(
      color: base,
      width: 200,
      height: size.height,
      child: ListView(
        children: [
          menu_item("تنظیمات"),
          menu_item(" + ثبت دستگاه جدید"),
        ],
      ),
    );
  }

  Widget menu_item(String title) => InkWell(
        onTap: () {
          Get.to(() => Login());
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

class navBar extends StatelessWidget {
  navBar({
    super.key,
    required this.viewModel,
  });

  final HomeViewModel viewModel;

  TextStyle selected = TextStyle(color: white, fontSize: 16);
  TextStyle unSelected = TextStyle(color: base, fontSize: 14);
  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Container(
        height: 73,
        margin: EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(color: blue, borderRadius: BorderRadius.circular(50)),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Expanded(
              child: GestureDetector(
                onTap: () {
                  viewModel.selectedPage.value = 0;
                },
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.settings, size: viewModel.selectedPage.value == 0 ? 36 : 24, color: white),
                    // Text("تنظیمات",style: selected,)
                  ],
                ),
              ),
            ),
            Expanded(
              child: GestureDetector(
                onTap: () {
                  viewModel.selectedPage.value = 1;
                },
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.home_filled,
                      size: viewModel.selectedPage.value == 1 ? 36 : 24,
                      color: white,
                    ),
                    // Text("خانه",style: selected,)
                  ],
                ),
              ),
            ),
            Expanded(
              child: GestureDetector(
                onTap: () {
                  viewModel.selectedPage.value = 2;
                },
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.manage_accounts, size: viewModel.selectedPage.value == 2 ? 36 : 24, color: white),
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

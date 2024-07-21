import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_utils/get_utils.dart';
import 'package:gsm_relay/data/constants/constants.dart';
import 'package:gsm_relay/data/models/relay/timer.dart';
import 'package:gsm_relay/screens/home/home_viewmodel.dart';
import 'package:gsm_relay/screens/login/login.dart';
import 'package:gsm_relay/utils/widgets/extensions.dart';
import 'package:shamsi_date/shamsi_date.dart';

import '../../data/models/relay/profile.dart';
import '../../data/models/relay/relay.dart';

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
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          automaticallyImplyLeading: false,
          centerTitle: true,
          actions: [
            Builder(builder: (context) {
              return InkWell(
                  onTap: () {
                    Scaffold.of(context).openEndDrawer();
                  },
                  child: const Icon(
                    Icons.menu_rounded,
                    size: 44,
                    color: dark_blue,
                  ));
            })
          ],
          title:
          Obx(
                () => Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 340,
                  child: TextFormField(
                    textAlign: TextAlign.center,
                    textAlignVertical: TextAlignVertical.center,
                    decoration: InputDecoration(

                      border: InputBorder.none,
                    ),
                    style: const TextStyle(fontSize: 32, color: primary),
                    controller: viewModel.deviceNameController,
                    onChanged: (value) {
                      if (value != (device.name??"")) {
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
                    onTap: (){
                      if(viewModel.isLoading.value){
                        return;
                      }

                      // viewModel.editLabel(selectedRelay);
                    },
                    child:
                    viewModel.isLoading.value?
                    const CircularProgressIndicator():
                    const Icon(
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
                    child:  viewModel.labelIsEdited.value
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
                        : SizedBox()),

              ],
            ),
          )

        ),
        endDrawer: drawer(size),
        backgroundColor: blue,
        body: Center(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                InkWell(
                  onTap: () {
                    viewModel.syncDevice();
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text("آخرین به روز رسانی", style: TextStyle(color: black), textDirection: TextDirection.rtl),
                          GetBuilder<HomeViewModel>(
                              init: HomeViewModel(),
                              builder: (v) {
                                return Text(viewModel.device.lastUpdate?.localDateTime() ?? "-",
                                    style: TextStyle(color: dark_black, fontSize: 12), textDirection: TextDirection.rtl);
                              }),
                        ],
                      ),
                      const Column(
                        children: [
                          Icon(
                            Icons.refresh,
                            color: black,
                          ),
                          Text("همگام سازی", style: TextStyle(color: dark_black, fontSize: 10), textDirection: TextDirection.rtl),
                        ],
                      )
                    ],
                  ),
                ),
                Expanded(
                  child: GetBuilder<HomeViewModel>(
                    init: HomeViewModel(),
                    builder: (v) {
                      return ListView.builder(
                        itemCount: 4,
                        itemBuilder: (c, index) {
                          double width = 0.0;
                          double startPosition = 0.0;
                          double endPosition = 0.0;
                          startPosition =
                              (((viewModel.device.relays![index].timer!.startH ?? 0) * 10) + ((viewModel.device.relays![index].timer!.startM ?? 1) / 6));
                          endPosition = (((viewModel.device.relays![index].timer!.endH ?? 0) * 10) + ((viewModel.device.relays![index].timer!.endM ?? 1) / 6));

                          width = (endPosition - startPosition).abs();
                          int count = 0;

                          List<int> pers = [];

                          pers.add(count);
                          while ((count + (viewModel.device.relays![index].timer!.perH ?? 1)) < 24) {
                            count += viewModel.device.relays![index].timer!.perH ?? 1;
                            pers.add(count);
                          }

                          return Container(
                            height: 150,
                            clipBehavior: Clip.antiAlias,
                            margin: const EdgeInsets.symmetric(
                              vertical: 12,
                            ),
                            decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
                            child: Column(
                              textDirection: TextDirection.rtl,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                /// Switch
                                Expanded(
                                  flex: 2,
                                  child: Obx(
                                    () => IgnorePointer(
                                      ignoring: (viewModel.isLoading.value),
                                      child: Container(
                                        color: base.withOpacity(0.8),
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                          child: Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              Switch.adaptive(

                                                activeColor: primary,
                                                activeTrackColor: primary.withOpacity(0.2),
                                                inactiveThumbColor: blue,
                                                inactiveTrackColor: blue.withOpacity(0.2),
                                                thumbIcon: WidgetStateProperty.resolveWith(( state){
                                                  state.map((e)=>print(e));
                                                  if(state.contains(WidgetState.disabled) ){

                                                  }else if(state.contains(WidgetState.selected)){
                                                    return Icon(Icons.power_settings_new,color: base,);

                                                  }
                                                  return Icon(Icons.power_off,color: dark_black,);
                                                })

                                                ,
                                                value: viewModel.device.relays![index].state ?? false,
                                                onChanged: (v) {
                                                  if (viewModel.device.relays![index].isLoading ?? false) {
                                                    return;
                                                  }
                                                  viewModel.toggleRelay(index);
                                                },
                                              ),
                                              viewModel.device.relays![index].timer?.type == TimerType.disable
                                                  ? const SizedBox()
                                                  : InkWell(
                                                      onTap: () {
                                                        viewModel.setTimer(index);
                                                      },
                                                      child: const Align(
                                                        alignment: Alignment.center,
                                                        child: Row(
                                                          mainAxisAlignment: MainAxisAlignment.center,
                                                          children: [
                                                            Text(
                                                              "ویرایش",
                                                              style: TextStyle(color: black, fontSize: 12),
                                                            ),
                                                            Icon(
                                                              Icons.edit,
                                                              color: black,
                                                              size: 16,
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                              Align(
                                                  alignment: Alignment.centerRight,
                                                  child: Text(
                                                    viewModel.device.relays![index].label == "r${index + 1}"
                                                        ? "کلید ${index + 1}"
                                                        : viewModel.device.relays![index].label!,
                                                    style: const TextStyle(fontSize: 16,color: dark_blue),
                                                  )),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),

                                /// Timer
                                Expanded(
                                  flex: 5,
                                  child: Container(
                                    padding: const EdgeInsets.only(right: 8.0),
                                    color: base,
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                                      children: [
                                        viewModel.device.relays![index].timer?.type == TimerType.disable
                                            ? InkWell(
                                                onTap: () {
                                                  viewModel.setTimer(index);
                                                },
                                                child: const Column(
                                                  children: [
                                                    Align(alignment: Alignment.center, child: Text("بدون تایمر")),
                                                    Align(
                                                        alignment: Alignment.center,
                                                        child: Text(
                                                          "+",
                                                          style: TextStyle(color: Colors.green, fontSize: 24),
                                                        )),
                                                  ],
                                                ),
                                              )
                                            : Column(
                                                crossAxisAlignment: CrossAxisAlignment.center,
                                                children: [
                                                  // weekdays
                                                  viewModel.device.relays![index].timer!.days != null && viewModel.device.relays![index].timer!.days!.isNotEmpty
                                                      ? SizedBox(
                                                          height: 16,
                                                          child: ListView.builder(
                                                              reverse: true,
                                                              shrinkWrap: true,
                                                              scrollDirection: Axis.horizontal,
                                                              itemCount: 7,
                                                              itemBuilder: (c, i) {
                                                                return Padding(
                                                                  padding: const EdgeInsets.symmetric(horizontal: 4.5),
                                                                  child: Text(
                                                                    weekDays[i].toString(),
                                                                    style: TextStyle(
                                                                        fontSize: 10,
                                                                        color: ((viewModel.device.relays![index].timer?.days?[i]) ?? -1) == -1
                                                                            ? blue
                                                                            : black),
                                                                  ),
                                                                );
                                                              }),
                                                        )
                                                      : SizedBox(),

                                                  //timer text
                                                  if (viewModel.device.relays![index].timer?.type == TimerType.startStop)
                                                    Center(
                                                      child: Text(
                                                        "از ساعت : ${viewModel.device.relays![index].timer?.timer.substring(11, 13)} : ${viewModel.device.relays![index].timer?.timer.substring(8, 10)}  الی  ${viewModel.device.relays![index].timer?.timer.substring(16, 18)} : ${viewModel.device.relays![index].timer?.timer.substring(13, 15)} ",
                                                        textDirection: TextDirection.rtl,
                                                        style: TextStyle(color: black),
                                                      ),
                                                    )
                                                  else
                                                    Center(
                                                        child: Text(
                                                            "از هر ${viewModel.device.relays![index].timer?.perH} ساعت  ${viewModel.device.relays![index].timer?.timer.substring(14, 16)} :${viewModel.device.relays![index].timer?.timer.substring(11, 13)}  روشن"
                                                        ,style: TextStyle(color: black),
                                                        ),
                                                    ),


                                                  // timeline
                                                  Row(
                                                    mainAxisAlignment: MainAxisAlignment.center,
                                                    children: [
                                                      Icon(Icons.nightlight_round, color: Colors.blueAccent.shade200, size: 16),
                                                      Stack(
                                                        clipBehavior: Clip.none,
                                                        alignment: Alignment.centerLeft,
                                                        children: [
                                                          Container(
                                                            height: 8,
                                                            width: 240,
                                                            decoration: const BoxDecoration(
                                                              color: Colors.white60,
                                                            ),
                                                          ),

                                                          // timer texts
                                                          const Positioned(
                                                            bottom: -24,
                                                            right: -20,
                                                            child: Text("00:00"),
                                                          ),

                                                          const Positioned(
                                                            bottom: -24,
                                                            left: -20,
                                                            child: Text("24:00"),
                                                          ),

                                                          //time line
                                                          if (viewModel.device.relays![index].timer?.type == TimerType.startStop)
                                                            Positioned(
                                                              right: startPosition,
                                                              child: Container(
                                                                height: 8,
                                                                width: width,
                                                                color: blue,
                                                              ),
                                                            )
                                                          else
                                                            ...pers.map((e) => Positioned(
                                                                  right: e * 10,
                                                                  child: Container(
                                                                    decoration: BoxDecoration(
                                                                      color: blue,
                                                                    ),
                                                                    height: 8,
                                                                    width: ((viewModel.device.relays![index].timer!.startH ?? 1) * 10) +
                                                                        (viewModel.device.relays![index].timer!.startM ?? 1) / 6,
                                                                  ),
                                                                ))
                                                        ],
                                                      ),
                                                      Icon(Icons.sunny, color: Colors.yellow.shade400, size: 16),
                                                    ],
                                                  )
                                                ],
                                              ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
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

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_utils/get_utils.dart';
import 'package:gsm_relay/data/constants/constants.dart';
import 'package:gsm_relay/data/models/relay/timer.dart';
import 'package:gsm_relay/screens/home/home_viewmodel.dart';

import '../../data/models/relay/relay.dart';

class Home extends StatelessWidget {
  Home({required this.device, super.key}) {
    stats = device["relays"];
    viewModel.device = device;
  }
  Map<String, dynamic> device;
  List<Relay> stats = [];

  HomeViewModel viewModel = Get.put(HomeViewModel());

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        automaticallyImplyLeading: false,
        actions: [
          Builder(builder: (context) {
            return InkWell(
                onTap: () {
                  Scaffold.of(context).openEndDrawer();
                },
                child: Icon(
                  Icons.menu_rounded,
                  size: 44,
                  color: base,
                ));
          })
        ],
        title: Text(
          device["name"],
          style: TextStyle(fontSize: 24, color: base, fontWeight: FontWeight.w900),
        ),
      ),
      endDrawer: drawer(size),
      backgroundColor: blue,
      body: Center(
        child: Column(
          children: [
            Expanded(
              child: SizedBox(
                width: 350,
                child: ListView.builder(
                  itemCount: 4,
                  itemBuilder: (c, index) {
                    double width = 0.0;
                    double startPosition = 0.0;
                    double endPosition = 0.0;
                    startPosition = (((stats[index].timer!.startH ?? 0) * 10) + ((stats[index].timer!.startM ?? 1) / 6));
                    endPosition = (((stats[index].timer!.endH ?? 0) * 10) + ((stats[index].timer!.endM ?? 1) / 6));

                    width = endPosition - startPosition;
                    int count = 0;

                    List<int> pers = [];

                    pers.add(count);
                    while ((count + (stats[index].timer!.perH ?? 1)) < 24) {
                      count += stats[index].timer!.perH ?? 1;
                      pers.add(count);
                    }

                    return Container(
                      height: 150,
                      clipBehavior: Clip.antiAlias,
                      margin: const EdgeInsets.symmetric(
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(borderRadius: BorderRadius.circular(12), color: Colors.white),
                      child: Column(
                        textDirection: TextDirection.rtl,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            flex: 2,
                            child: Container(
                              color: base,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Switch.adaptive(
                                        value: stats[index].state ?? false,
                                        onChanged: (v) {
                                          viewModel.toggleRelay(index);
                                        }),
                                    Align(
                                        alignment: Alignment.centerRight,
                                        child: Text(
                                          stats[index].label ?? "Relay $index",
                                          style: const TextStyle(fontSize: 16),
                                        )),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            flex: 5,
                            child: Container(
                              padding: const EdgeInsets.only(right: 8.0),
                              color: base,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                mainAxisAlignment: MainAxisAlignment.spaceAround,
                                children: [
                                  stats[index].timer?.type == TimerType.disable
                                      ? Align(alignment: Alignment.centerRight, child: Text("بدون تایمر"))
                                      : Column(
                                          crossAxisAlignment: CrossAxisAlignment.end,
                                          children: [
                                            // weekdays
                                            SizedBox(
                                              height: 16,
                                              child: ListView.builder(
                                                  reverse: true,
                                                  scrollDirection: Axis.horizontal,
                                                  itemCount: stats[index].timer?.days?.length,
                                                  itemBuilder: (c, i) {
                                                    return Padding(
                                                      padding: const EdgeInsets.symmetric(horizontal: 4.5),
                                                      child: Text(
                                                        weekDays[i].toString(),
                                                        style: TextStyle(
                                                            fontSize: 8, color: stats[index].timer?.days?[i] == -1 ? Colors.white54 : Colors.green.shade800),
                                                      ),
                                                    );
                                                  }),
                                            ),

                                            //timer text
                                            if (stats[index].timer?.type == TimerType.startStop)
                                              Center(
                                                child: Text(
                                                  "از ساعت : ${stats[index].timer?.timer.substring(11, 13)} : ${stats[index].timer?.timer.substring(8, 10)}  الی  ${stats[index].timer?.timer.substring(16, 18)} : ${stats[index].timer?.timer.substring(13, 15)} ",
                                                  textDirection: TextDirection.rtl,
                                                ),
                                              )
                                            else
                                              Center(
                                                  child: Text(
                                                      "از هر ${stats[index].timer?.perH} ساعت  ${stats[index].timer?.timer.substring(14, 16)} :${stats[index].timer?.timer.substring(11, 13)}  روشن")),

                                            // timeline
                                            Row(
                                              mainAxisAlignment: MainAxisAlignment.center,
                                              children: [
                                                Icon(Icons.nightlight_round, color: Colors.blueAccent.shade100, size: 16),
                                                Stack(
                                                  clipBehavior: Clip.none,
                                                  alignment: Alignment.centerLeft,
                                                  children: [
                                                    Container(
                                                      height: 8,
                                                      width: 240,
                                                      decoration: const BoxDecoration(
                                                        color: Colors.grey,
                                                      ),
                                                    ),

                                                    // timer texts
                                                    const Positioned(
                                                      bottom: -20,
                                                      right: -20,
                                                      child: Text("00:00"),
                                                    ),

                                                    const Positioned(
                                                      bottom: -20,
                                                      left: -20,
                                                      child: Text("24:00"),
                                                    ),

                                                    //time line
                                                    if (stats[index].timer?.type == TimerType.startStop)
                                                      Positioned(
                                                        right: startPosition,
                                                        child: Container(
                                                          height: 8,
                                                          width: width,
                                                          color: Colors.lightGreenAccent,
                                                        ),
                                                      )
                                                    else
                                                      ...pers.map((e) => Positioned(
                                                            right: e * 10,
                                                            child: Container(
                                                              decoration: BoxDecoration(
                                                                color: Colors.lightGreenAccent,
                                                              ),
                                                              height: 8,
                                                              width: ((stats[index].timer!.startH ?? 1) * 10) + (stats[index].timer!.startM ?? 1) / 6,
                                                            ),
                                                          ))
                                                  ],
                                                ),
                                                Icon(Icons.sunny, color: Colors.yellow.shade700, size: 16),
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
                ),
              ),
            ),
          ],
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

  Widget menu_item(String title) => Padding(
        padding: const EdgeInsets.all(16.0),
        child: Text(
          title,
          style: TextStyle(fontSize: 20, color: blue),
          textDirection: TextDirection.rtl,
        ),
      );
}

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../../data/constants/constants.dart';
import '../../utils/widgets/bottom_button.dart';
import '../../utils/widgets/snack_bar.dart';
import 'home_viewmodel.dart';

class SetTimer extends StatelessWidget {
  SetTimer({required this.selectedRelay, super.key});
  HomeViewModel viewModel = Get.put(HomeViewModel());

  int selectedRelay;

  @override
  Widget build(BuildContext context) {

    type[viewModel.selectedName.value]["bg"];
    return Scaffold(
        extendBodyBehindAppBar: true,
        resizeToAvoidBottomInset: false,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          centerTitle: true,
          leading: InkWell(
            onTap: () {
              viewModel.clearForm();
              Get.back();
            },
            child: const Icon(
              Icons.arrow_back_ios_new,
              color: base,
            ),
          ),
          // title: const Text(
          //   "تنظیم تایمر",
          //   style: TextStyle(fontSize: 24, color: base, fontWeight: FontWeight.w900),
          // ),
        ),
        body: Obx(()=> Container(

            decoration: BoxDecoration(
              image: DecorationImage(image: AssetImage(type[viewModel.selectedName.value]["bg"],),alignment: Alignment(1.0,-10.0)),
             color: white
            ),
            child: Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                Expanded(
                  child: ListView(
                    shrinkWrap: true,
                    padding: EdgeInsets.zero,

                    children: [
                      const   SizedBox(
                        height: 300,
                      ),
                      // const Padding(
                      //   padding: EdgeInsets.symmetric(horizontal: 16),
                      //   child: Align(
                      //     child: Text(
                      //       "نام خروجی",
                      //       style: TextStyle(fontSize: 16, color: dark_black, fontFamily: "Shabnam_Bold"),
                      //     ),
                      //   ),
                      // ),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4.0),
                        child: Obx(
                              () => Stack(
                            alignment: Alignment.center,
                            children: [
                              SizedBox(
                                width: 340,
                                height: 60,

                                child: TextFormField(
                                  textAlign: TextAlign.center,
                                  maxLength: 12,

                                  textAlignVertical: TextAlignVertical.center,
                                  decoration: InputDecoration(
                                    border: InputBorder.none,

                                  ),
                                  style: const TextStyle(fontSize: 32, color: white),
                                  controller: viewModel.labelController,

                                  onChanged: (value) {
                                    if (value != viewModel.device.relays![selectedRelay].label) {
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
                                    if (viewModel.isLoading.value) {
                                      return;
                                    }

                                    viewModel.editLabel(selectedRelay);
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
                                      viewModel.labelController.text = viewModel.device.relays![selectedRelay].label ?? "";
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
                        ),
                        // Text(
                        //   viewModel.device.relays![selectedRelay].label ?? "",
                        //   style: const TextStyle(fontSize: 32, color: primary),
                      ),
                      Container(
                        decoration: BoxDecoration(
                            border: Border.all(color: base,width: 0.5),
                            borderRadius: BorderRadius.circular(12)
                        ),
                        child: Column(
                          children: [
                            const Padding(
                              padding: EdgeInsets.symmetric(horizontal: 16),
                              child: Align(
                                alignment: Alignment.centerRight,

                                child: Text(
                                  "نوع خروجی",
                                  style: TextStyle(fontSize: 16, color: base, fontFamily: "Shabnam_Bold"),
                                ),
                              ),
                            ),

                            const SizedBox(
                              height: 8,
                            ),
                            SizedBox(
                              height: 24,
                              child: ListView.builder(
                                  scrollDirection: Axis.horizontal,
                                  reverse: true,
                                  shrinkWrap: true,
                                  itemCount: type.length,
                                  itemBuilder: (c, i) {
                                    return GestureDetector(
                                      onTap: (){

                                        viewModel.setOutputType(i,selectedRelay);
                                      },
                                      child: Obx(()=>Padding(
                                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                        child: Text(
                                          type[i]["label"],
                                          style: TextStyle(color: viewModel.selectedName.value == i ? dark_blue : grey),
                                        ),
                                      ),
                                      ),
                                    );
                                  }),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 16,),
                      Container(
                        decoration: BoxDecoration(
                            border: Border.all(color: base,width: 0.5),
                            borderRadius: BorderRadius.circular(12)
                        ),
                        child: Column(
                          children: [
                            const Padding(
                              padding: EdgeInsets.symmetric(horizontal: 16),
                              child: Align(
                                alignment: Alignment.centerRight,
                                child: Text(
                                  "نوع عملکرد",
                                  style: TextStyle(fontSize: 16, color: white, fontFamily: "Shabnam_Bold"),
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 12.0),
                              child: Obx(
                                    () => Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        const Text(
                                          "(مثال : در دمای بالای 40 درجه روشن شود) ",
                                          style: TextStyle(fontSize: 12, color: dark_blue),
                                        ),
                                        const Text(
                                          "بر اساس دما",
                                          style: TextStyle(fontSize: 16, color: dark_blue),
                                        ),
                                        Radio.adaptive(
                                            value: TimerType.temp,
                                            groupValue: viewModel.timerType.value,
                                            onChanged: (v) {
                                              print(v);
                                              viewModel.setType(v as TimerType);
                                            }),
                                      ],
                                    ),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        const Text(
                                          "(مثال: از ساعت 16:30 تا ساعت  19:00 روشن)  ",
                                          style: TextStyle(fontSize: 12, color: dark_blue),
                                        ),
                                        const Text(
                                          "شروع و پایان",
                                          style: TextStyle(fontSize: 16, color: dark_blue),
                                        ),
                                        Radio.adaptive(
                                            value: TimerType.startStop,
                                            groupValue: viewModel.timerType.value,
                                            onChanged: (v) {
                                              print(v);
                                              viewModel.setType(v as TimerType);
                                            }),
                                      ],
                                    ),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        const Text(
                                          "(مثال: هر 4 ساعت 1 ساعت روشن)  ",
                                          style: TextStyle(fontSize: 12, color: dark_blue),
                                        ),
                                        const Text(
                                          "تکرار شونده",
                                          style: TextStyle(fontSize: 16, color: dark_blue),
                                        ),
                                        Radio.adaptive(
                                            value: TimerType.interval,
                                            groupValue: viewModel.timerType.value,
                                            onChanged: (v) {
                                              viewModel.setType(v as TimerType);
                                            }),
                                      ],
                                    ),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        const Text(
                                          "خاموش",
                                          style: TextStyle(fontSize: 16, color: dark_blue),
                                        ),
                                        Radio.adaptive(
                                            value: TimerType.disable,

                                            // overlayColor: WidgetStateProperty.resolveWith((states){
                                            //   if(states.contains(WidgetState.selected)){
                                            //     return white;
                                            //   }else if(states.contains(WidgetState.disabled)){
                                            //     return white;
                                            //
                                            //   }
                                            // }),
                                            groupValue: viewModel.timerType.value,
                                            onChanged: (v) {
                                              print(v);
                                              viewModel.setType(v as TimerType);
                                            }),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 16,),

                      (viewModel.timerType.value != TimerType.disable && viewModel.timerType.value != TimerType.temp) ?

                      Container(
                        decoration: BoxDecoration(
                            border: Border.all(color: base,width: 0.5),
                            borderRadius: BorderRadius.circular(12)
                        ),
                        child: Column(
                          children: [
                            const Padding(
                              padding: EdgeInsets.symmetric(horizontal: 16),
                              child: Align(
                                alignment: Alignment.centerRight,
                                child: Text(
                                  "روزهای هفته",
                                  style: TextStyle(fontSize: 16, color: white, fontFamily: "Shabnam_Bold"),
                                ),
                              ),
                            ),
                            Container(
                              alignment: Alignment.center,
                              height: 28,
                              width: MediaQuery.of(context).size.width,
                              child: ListView.builder(
                                  reverse: true,
                                  shrinkWrap: true,
                                  scrollDirection: Axis.horizontal,
                                  itemCount: 7,
                                  itemBuilder: (c, i) {
                                    return InkWell(
                                      onTap: () {
                                        viewModel.updateDays(i);
                                      },
                                      child: Obx(
                                            () => Padding(
                                          padding: const EdgeInsets.symmetric(horizontal: 4.5),
                                          child: Text(
                                            weekDays[i].toString(),
                                            style: TextStyle(fontSize: 12, color: viewModel.days[i] == -1 ? grey : white),
                                          ),
                                        ),
                                      ),
                                    );
                                  }),
                            ) ,
                          ],
                        ),
                      ) : const SizedBox(),

                      SizedBox(height: 16,),

                      Container(
                        height: 250,
                        width: MediaQuery.of(context).size.width,
                        decoration: BoxDecoration(
                            border: Border.all(color: base,width: 0.5),
                            borderRadius: BorderRadius.circular(12)
                        ),
                        child: Column(
                          children: [
                            (viewModel.timerType.value != TimerType.disable && viewModel.timerType.value != TimerType.temp) ?

                            const Padding(
                              padding: EdgeInsets.symmetric(horizontal: 16),
                              child: Align(
                                alignment: Alignment.centerRight,

                                child: Text(
                                  "زمان تایمر",
                                  style: TextStyle(fontSize: 18, color: white, fontFamily: "Shabnam_Bold"),
                                ),
                              ),
                            ) : const SizedBox(),
                            Expanded(
                              child: PageView(
                              
                                physics: const NeverScrollableScrollPhysics(),
                                controller: viewModel.pageController,
                                scrollDirection: Axis.horizontal,
                                children: [
                                  /// temperature
                                  Container(
                                    padding: EdgeInsets.only(left: 24,top: 24),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Column(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          crossAxisAlignment: CrossAxisAlignment.end,
                                          children: [
                                            Row(
                                              crossAxisAlignment: CrossAxisAlignment.center,
                                              mainAxisAlignment: MainAxisAlignment.center,
                                              children: [
                                                const Text(
                                                  "درجه ",
                                                  style: TextStyle(fontSize: 16, color: white),
                                                ),
                                                SizedBox(
                                                  height: 160,
                                                  width: 46,
                                                  child: PageView.builder(
                                                    controller: viewModel.tempPageController,
                                                    scrollDirection: Axis.vertical,
                                                    onPageChanged: (p) {
                                                      viewModel.temp.value = p;
                                                    },
                                                    pageSnapping: true,
                                                    itemCount: 120,
                                                    itemBuilder: (c, i) {
                                                      int index =  (i) -39;
                                                      return Obx(
                                                            () => Transform(
                                                          alignment: Alignment.center,
                                                          transform: Matrix4.identity()
                                                            ..rotateX((viewModel.temp.value - i) * 0.5)
                                                            ..scale(
                                                              viewModel.temp.value == (i) ? 1.0 : 0.6,
                                                            )
                                                            ..translate(0.0, (i - viewModel.temp.value)*1, 0.0),
                                                          child: Text("${index + 1}",
                                                              style: TextStyle(fontSize: 24, color: viewModel.temp.value == (i) ? base : Colors.white38),
                                                              textAlign: TextAlign.center),
                                                        ),
                                                      );
                                                    },
                                                  ),
                                                ),
                                                const Text(
                                                  " :آستانه دما ",
                                                  style: TextStyle(fontSize: 16, color: white),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                        Obx(()=> Column(
                                          mainAxisAlignment: MainAxisAlignment.start
                                          ,
                                          crossAxisAlignment: CrossAxisAlignment.end,
                                          children: [
                                            Row(
                                              children: [
                                                const Text(
                                                  "فن",
                                                  style: TextStyle(fontSize: 16, color: white),
                                                ),
                                                Radio.adaptive(
                                                    value: TempType.fan,
                                                    groupValue: viewModel.tempType.value,
                                                    onChanged: (v) {
                                                      print(v);
                                                      viewModel.setTempType(v as TempType);
                                                    }),
                                              ],
                                            ),
                                            Row(
                                              children: [
                                                const Text(
                                                  "هیتر",
                                                  style: TextStyle(fontSize: 16, color: white),
                                                ),
                                                Radio.adaptive(
                                                    value: TempType.heater,
                                                    groupValue: viewModel.tempType.value,
                                                    onChanged: (v) {
                                                      print(v);
                                                      viewModel.setTempType(v as TempType);
                                                    }),
                                              ],
                                            ),
                                          ],
                                        ),
                                        ),
                                      ],
                                    ),
                                  ),
                              
                              
                                  /// interval
                                  SizedBox(
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child: Column(
                                            children: [
                                              const Text(
                                                "روشن",
                                                style: TextStyle(fontSize: 16, color: dark_black),
                                              ),
                                              const SizedBox(
                                                height: 16,
                                              ),
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.center,
                                                crossAxisAlignment: CrossAxisAlignment.center,
                                                children: [
                                                  SizedBox(
                                                    height: 150,
                                                    width: 40,
                                                    child: Obx(
                                                          () => viewModel.perH.value == 0
                                                          ? const Align(
                                                          alignment: Alignment.center,
                                                          child: Text("-", style: TextStyle(fontSize: 24, color: base), textAlign: TextAlign.center))
                                                          : PageView.builder(
                                                        controller: viewModel.startHPageController,
                                                        scrollDirection: Axis.vertical,
                                                        onPageChanged: (p) {
                                                          viewModel.startH.value = p;
                                                        },
                                                        pageSnapping: true,
                                                        itemCount: viewModel.timerType.value == TimerType.startStop ? 24 : perHours[viewModel.perH.value] - 1,
                                                        itemBuilder: (c, i) {
                                                          return Obx(
                                                                () => Transform(
                                                              alignment: Alignment.center,
                                                              transform: Matrix4.identity()
                                                                ..rotateX((viewModel.startH.value - i) * 0.5)
                                                                ..scale(
                                                                  viewModel.startH.value == (i) ? 1.0 : 0.6,
                                                                )
                                                                ..translate(0.0, (i - viewModel.startH.value) * 10, 0.0),
                                                              child: Text("${i + 1}",
                                                                  style: TextStyle(fontSize: 24, color: viewModel.startH.value == (i) ? base : Colors.white38),
                                                                  textAlign: TextAlign.center),
                                                            ),
                                                          );
                                                        },
                                                      ),
                                                    ),
                                                  ),
                                                  const Text(
                                                    " :  ",
                                                    style: TextStyle(
                                                      fontSize: 24,
                                                      color: white,
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    height: 150,
                                                    width: 40,
                                                    child: PageView.builder(
                                                      controller: viewModel.startMPageController,
                                                      scrollDirection: Axis.vertical,
                                                      onPageChanged: (p) {
                                                        viewModel.startM.value = p;
                                                      },
                                                      itemCount: 60,
                                                      itemBuilder: (c, index) {
                                                        String text = (index + 1) < 10 ? "0${index + 1}" : "${index + 1}";
                                                        return Obx(
                                                              () => Transform(
                                                            transform: Matrix4.identity()
                                                              ..rotateX((viewModel.startM.value - index) * .45)
                                                              ..scale(
                                                                viewModel.startM.value == (index) ? 1.0 : 0.6,
                                                              )
                                                              ..translate(0.0, (index - viewModel.startM.value) * 10, 0.0),
                                                            alignment: Alignment.center,
                                                            child: Text(text,
                                                                style: TextStyle(fontSize: 24, color: viewModel.startM.value == (index) ? base : Colors.white38),
                                                                textAlign: TextAlign.center),
                                                          ),
                                                        );
                                                      },
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                        Expanded(
                                          child: Column(
                                            children: [
                                              const Text(
                                                "هر",
                                                style: TextStyle(fontSize: 16, color: white),
                                              ),
                                              const SizedBox(
                                                height: 16,
                                              ),
                                              SizedBox(
                                                height: 150,
                                                width: 40,
                                                child: PageView.builder(
                                                  controller: viewModel.perHPageController,
                                                  scrollDirection: Axis.vertical,
                                                  onPageChanged: (p) {
                                                    if (p < viewModel.startH.value) {
                                                      viewModel.perH.value = p;
                                                      viewModel.startHPageController.jumpToPage(viewModel.startH.value - 1);
                                                    } else {
                                                      viewModel.perH.value = p;
                                                    }
                                                  },
                                                  itemCount: perHours.length,
                                                  itemBuilder: (c, index) {
                                                    String text = "${perHours[index]}";
                                                    return Obx(
                                                          () => Transform(
                                                        transform: Matrix4.identity()
                                                          ..rotateX((viewModel.perH.value - index) * .45)
                                                          ..scale(
                                                            viewModel.perH.value == (index) ? 1.0 : 0.6,
                                                          )
                                                          ..translate(0.0, (index - viewModel.perH.value) * 10, 0.0),
                                                        alignment: Alignment.center,
                                                        child: Text(text,
                                                            style: TextStyle(fontSize: 24, color: viewModel.perH.value == (index) ? base : Colors.white38),
                                                            textAlign: TextAlign.center),
                                                      ),
                                                    );
                                                  },
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                              
                                  /// start stop
                                  SizedBox(
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child: Column(
                                            children: [
                                              const Text(
                                                "تا ساعت",
                                                style: TextStyle(fontSize: 16, color: white),
                                              ),
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.center,
                                                crossAxisAlignment: CrossAxisAlignment.center,
                                                children: [
                                                  SizedBox(
                                                    height: 150,
                                                    width: 40,
                                                    child: PageView.builder(
                                                      controller: viewModel.endHPageController,
                                                      scrollDirection: Axis.vertical,
                                                      onPageChanged: (p) {
                                                        viewModel.endH.value = p + 1;
                                                      },
                                                      pageSnapping: true,
                                                      itemCount: 24,
                                                      itemBuilder: (c, i) {
                                                        return Obx(() => Transform(
                                                          alignment: Alignment.center,
                                                          transform: Matrix4.identity()
                                                            ..rotateX((viewModel.endH.value - (i + 1)) * 0.45)
                                                            ..scale(
                                                              viewModel.endH.value == (i + 1) ? 1.0 : 0.6,
                                                            )
                                                            ..translate(0.0, ((i + 1) - viewModel.endH.value) * 10, 0.0),
                                                          child: Text("${i}",
                                                              style: TextStyle(fontSize: 24, color: viewModel.endH.value == (i + 1) ? base : Colors.white38),
                                                              textAlign: TextAlign.center),
                                                        ));
                                                      },
                                                    ),
                                                  ),
                                                  const Text(
                                                    " :  ",
                                                    style: TextStyle(
                                                      fontSize: 24,
                                                      color: white,
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    height: 150,
                                                    width: 40,
                                                    child: PageView.builder(
                                                      controller: viewModel.endMPageController,
                                                      scrollDirection: Axis.vertical,
                                                      onPageChanged: (p) {
                                                        viewModel.endM.value = p + 1;
                                                      },
                                                      itemCount: 60,
                                                      itemBuilder: (c, index) {
                                                        String text = (index) < 10 ? "0${index}" : "${index}";
                                                        return Obx(
                                                              () => Transform(
                                                            transform: Matrix4.identity()
                                                              ..rotateX((viewModel.endM.value - (index + 1)) * .45)
                                                              ..scale(
                                                                viewModel.endM.value == (index + 1) ? 1.0 : 0.6,
                                                              )
                                                              ..translate(0.0, ((index + 1) - viewModel.endM.value) * 10, 0.0),
                                                            alignment: Alignment.center,
                                                            child: Text(text,
                                                                style: TextStyle(fontSize: 24, color: viewModel.endM.value == (index + 1) ? base : Colors.white38),
                                                                textAlign: TextAlign.center),
                                                          ),
                                                        );
                                                      },
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                        Expanded(
                                          child: Column(
                                            children: [
                                              const Text(
                                                "از ساعت",
                                                style: TextStyle(fontSize: 16, color: white),
                                              ),
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.center,
                                                crossAxisAlignment: CrossAxisAlignment.center,
                                                children: [
                                                  SizedBox(
                                                    height: 150,
                                                    width: 40,
                                                    child: PageView.builder(
                                                      controller: viewModel.startHPageController,
                                                      scrollDirection: Axis.vertical,
                                                      onPageChanged: (p) {
                                                        viewModel.startH.value = p + 1;
                                                      },
                                                      pageSnapping: true,
                                                      itemCount: 24,
                                                      itemBuilder: (c, i) {
                                                        return Obx(
                                                              () => Transform(
                                                            alignment: Alignment.center,
                                                            transform: Matrix4.identity()
                                                              ..rotateX((viewModel.startH.value - i) * 0.45)
                                                              ..scale(
                                                                viewModel.startH.value == (i + 1) ? 1.0 : 0.6,
                                                              )
                                                              ..translate(0.0, ((i + 1) - viewModel.startH.value) * 10, 0.0),
                                                            child: Text("${i}",
                                                                style: TextStyle(fontSize: 24, color: viewModel.startH.value == (i + 1) ? base : Colors.white38),
                                                                textAlign: TextAlign.center),
                                                          ),
                                                        );
                                                      },
                                                    ),
                                                  ),
                                                  const Text(
                                                    " :  ",
                                                    style: TextStyle(
                                                      fontSize: 24,
                                                      color: base,
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    height: 150,
                                                    width: 40,
                                                    child: PageView.builder(
                                                      controller: viewModel.startMPageController,
                                                      scrollDirection: Axis.vertical,
                                                      onPageChanged: (p) {
                                                        viewModel.startM.value = p + 1;
                                                      },
                                                      itemCount: 60,
                                                      itemBuilder: (c, index) {
                                                        String text = (index) < 10 ? "0$index" : "$index";
                                                        return Obx(
                                                              () => Transform(
                                                            transform: Matrix4.identity()
                                                              ..rotateX((viewModel.startM.value - (index + 1)) * .45)
                                                              ..scale(
                                                                viewModel.startM.value == (index + 1) ? 1.0 : 0.6,
                                                              )
                                                              ..translate(0.0, ((index + 1) - viewModel.startM.value) * 10, 0.0),
                                                            alignment: Alignment.center,
                                                            child: Text(text,
                                                                style: TextStyle(fontSize: 24, color: viewModel.startM.value == (index + 1) ? base : Colors.white38),
                                                                textAlign: TextAlign.center),
                                                          ),
                                                        );
                                                      },
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                              
                                  /// empty
                                  const SizedBox()
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                    Obx(
                      () => BottomButton(
                        height: 60,
                        minWidth: 340,
                        isLoading: viewModel.isLoading.value,
                        title: "ذخیره",
                        onPressed: () {
                          viewModel.saveTimer(selectedRelay);
                        },
                      ),
                    ),
                    SizedBox(
                      height: 24,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ));
  }
}

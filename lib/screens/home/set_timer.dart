import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../../data/constants/constants.dart';
import '../../utils/widgets/bottom_button.dart';
import '../../utils/widgets/font_family.dart';
import '../../utils/widgets/modal.dart';
import '../../utils/widgets/snack_bar.dart';
import 'home.dart';
import 'home_viewmodel.dart';

class SetTimer extends StatelessWidget {
  SetTimer({required this.viewModel,required this.selectedRelay, super.key});
  HomeViewModel viewModel;

  int selectedRelay;
TextStyle titleStyle = TextStyle(fontSize: 14, color: base, fontFamily: MyFont.bold);
  @override
  Widget build(BuildContext context) {

    return Scaffold(
        extendBodyBehindAppBar: true,
        resizeToAvoidBottomInset: false,

        appBar: AppBar(
          backgroundColor: sharp,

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
          title:  Align(
            alignment: Alignment.centerRight,
            child: Text(
              "خروجی ${selectedRelay+1}",
              style: TextStyle(fontSize: 24, color: base, fontWeight: FontWeight.w900),
            ),
          ),
        ),
        body: Obx(()=> Container(

            decoration: BoxDecoration(
              // image: DecorationImage(image: AssetImage(type[viewModel.selectedName.value]["bg"],),alignment: Alignment(1.0,-10.0)),
             color: Colors.black87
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
                        height: 100,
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
                      GetBuilder<HomeViewModel>(
                          init: HomeViewModel(),
                          builder: (b) {
                            return InkWell(
                              onTap: (){
                                showModalBottomSheet(
                                    context: context,
                                    elevation: 20,
                                    backgroundColor: white,
                                    useSafeArea: true,
                                    isScrollControlled: true,
                                    builder: (context) {
                                      return buildRelayNameModal(context);
                                    });
                              },
                              child: Padding(
                                padding: const EdgeInsets.all(16.0),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                        flex:1,
                                        child: Icon(Icons.edit,color: white,size: 16,)),
                                    Expanded(
                                      flex:3,

                                      child: Text(
                                        viewModel.device.value.relays?[selectedRelay].label!=null
                                            && viewModel.device.value.relays![selectedRelay].label!.isNotEmpty
                                            ?
                                        viewModel.device.value.relays![selectedRelay].label! : 
                                        "رله ${selectedRelay+1}",
                                        style: TextStyle(color: white, fontSize: 20, fontFamily: MyFont.bold),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                    Expanded(
                                      flex:1,

                                      child: Text(
                                        "عنوان",
                                        style: TextStyle(color: white, fontSize: 12, fontFamily: MyFont.regular),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          }
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16,vertical: 8),
                        child: Align(
                          alignment: Alignment.centerRight,

                          child: Text(
                            "آیکن",
                            style: titleStyle,
                          ),
                        ),
                      ),
                      Container(
                        decoration: BoxDecoration(
                            color: dark_sharp ,
                          
                            // border: Border.all(color: base,width: 0.5),
                            borderRadius: BorderRadius.circular(4)
                        ),
                        child: Column(
                          children: [


                            const SizedBox(
                              height: 8,
                            ),
                            SizedBox(
                              height: 36,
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
                                      child: Obx(()=>Column(
                                        children: [
                                          Icon(type[i]["icon"],color:viewModel.selectedName.value == i ? white : grey,size: 16,),

                                          Padding(
                                            padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                            child: Text(
                                              type[i]["label"],
                                              style: TextStyle(color: viewModel.selectedName.value == i ? white : grey),
                                            ),
                                          ),

                                        ],
                                      ),
                                      ),
                                    );
                                  }),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 8,),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16,vertical: 8),
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: Text(
                            "نوع سوییچ",
                            style:titleStyle,
                          ),
                        ),
                      ),
                      Container(
                        decoration: BoxDecoration(
                            color: dark_sharp ,

                            // border: Border.all(color: base,width: 0.5),
                            borderRadius: BorderRadius.circular(4)
                        ),
                        child: Column(
                          children: [


                            const SizedBox(
                              height: 8,
                            ),
                            SizedBox(
                              height: 24,
                              child: ListView.builder(
                                  scrollDirection: Axis.horizontal,
                                  shrinkWrap: true,
                                  reverse: true,
                                  itemCount: OutputType.values.length,
                                  padding: EdgeInsets.only(right: 0),
                                  itemBuilder: (c, i) {
                                    return GestureDetector(
                                      onTap: (){
                                        viewModel.setOutputActionType(i,selectedRelay);
                                      },
                                      child: Obx(()=>Padding(
                                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                        child: Text(
                                          outType[OutputType.values[i]]??"",
                                          style: TextStyle(color: viewModel.device.value.relays![selectedRelay].action == i.toString() ? dark_blue : grey),
                                        ),
                                      ),
                                      ),
                                    );
                                  }),
                            ),
                          ],
                        ),
                      ),
                      // SizedBox(height: 8,),
                      if(viewModel.device.value.relays![selectedRelay].action == "1")
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16,vertical: 8),
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: Text(
                            "زمان تایمر",
                            style: titleStyle,
                          ),
                        ),
                      ),
                      if(viewModel.device.value.relays![selectedRelay].action == "1")

                      Container(
                        decoration: BoxDecoration(
                            color: dark_sharp ,

                            // border: Border.all(color: base,width: 0.5),
                            borderRadius: BorderRadius.circular(4)
                        ),
                        child: Column(
                          children: [


                            const SizedBox(
                              height: 8,
                            ),
                            SizedBox(
                              height: 24,
                              child: ListView.builder(
                                  scrollDirection: Axis.horizontal,
                                  shrinkWrap: true,
                                  reverse: true,
                                  itemCount: actionTimes.length,
                                  padding: EdgeInsets.only(right: 0),
                                  itemBuilder: (c, i) {
                                    return GestureDetector(
                                      onTap: (){
                                        viewModel.setActionTime(i,selectedRelay);
                                      },
                                      child: Obx(()=>Padding(
                                        padding: const EdgeInsets.symmetric(horizontal: 16.0),
                                        child: Text(
                                          actionTimes[i].toString(),
                                          style: TextStyle(color: viewModel.device.value.relays![selectedRelay].actionTime == actionTimes[i] ? dark_blue : grey),
                                        ),
                                      ),
                                      ),
                                    );
                                  }),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16,vertical: 8),
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: Text(
                            "نوع تایمر",
                            style: titleStyle,
                          ),
                        ),
                      ),
                      Container(
                        decoration: BoxDecoration(
                          color: dark_sharp ,
                            // border: Border.all(color: base,width: 0.5),
                            borderRadius: BorderRadius.circular(4)
                        ),
                        child: Column(
                          children: [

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
                                          "خاموش",
                                          style: TextStyle(fontSize: 14, color: dark_blue),
                                        ),
                                        Radio.adaptive(

                                            visualDensity: VisualDensity.compact,

                                            value: TimerType.disable,
                                            groupValue: viewModel.timerType.value,
                                            onChanged: (v) {
                                              // print(v);
                                              viewModel.setType(v as TimerType);
                                            }),
                                      ],
                                    ),
                                    // Row(
                                    //   mainAxisAlignment: MainAxisAlignment.end,
                                    //   children: [
                                    //     const Text(
                                    //       "(مثال : در دمای بالای 40 درجه روشن شود) ",
                                    //       style: TextStyle(fontSize: 12, color: dark_blue),
                                    //     ),
                                    //     const Text(
                                    //       "بر اساس دما",
                                    //       style: TextStyle(fontSize: 16, color: dark_blue),
                                    //     ),
                                    //     Radio.adaptive(
                                    //         value: TimerType.temp,
                                    //         groupValue: viewModel.timerType.value,
                                    //         onChanged: (v) {
                                    //         if(kDebugMode)  print(v);
                                    //           viewModel.setType(v as TimerType);
                                    //         }),
                                    //   ],
                                    // ),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        const Text(
                                          "(مثال: 10 دقیقه روشن 10 دقیقه خاموش)  ",
                                          style: TextStyle(fontSize: 12, color: dark_blue),
                                        ),
                                        const Text(
                                          "الاکلنگی",
                                          style: TextStyle(fontSize: 14, color: dark_blue),
                                        ),
                                        Radio.adaptive(
                                            visualDensity: VisualDensity.compact,

                                            value: TimerType.cyclic,
                                            groupValue: viewModel.timerType.value,
                                            onChanged: (v) {
                                              // print(v);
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
                                          style: TextStyle(fontSize: 14, color: dark_blue),
                                        ),
                                        Radio.adaptive(

                                          visualDensity: VisualDensity.compact,
                                            value: TimerType.startStop,
                                            groupValue: viewModel.timerType.value,
                                            onChanged: (v) {
                                              // print(v);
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
                                          style: TextStyle(fontSize: 14, color: dark_blue),
                                        ),
                                        Radio.adaptive(
                                            visualDensity: VisualDensity.compact,

                                            value: TimerType.interval,
                                            groupValue: viewModel.timerType.value,
                                            onChanged: (v) {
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
                      SizedBox(height: 8,),


                      /// week days
                      (viewModel.timerType.value != TimerType.disable && viewModel.timerType.value != TimerType.temp
                      && viewModel.timerType.value != TimerType.cyclic
                      ) ?
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16,vertical: 8),
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: Text(
                            "روزهای هفته",
                            style: titleStyle,
                          ),
                        ),
                      ):SizedBox(),
                      (viewModel.timerType.value != TimerType.disable && viewModel.timerType.value != TimerType.temp
                          && viewModel.timerType.value != TimerType.cyclic
                      ) ?
                      Container(
                        decoration: BoxDecoration(
                            color: dark_sharp ,

                            // border: Border.all(color: base,width: 0.5),
                            borderRadius: BorderRadius.circular(4)
                        ),
                        child: Column(
                          children: [

                            Container(
                              alignment: Alignment.center,
                              height: 32,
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
                                          padding: const EdgeInsets.symmetric(horizontal: 4.5,vertical: 8),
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


                      (viewModel.timerType.value != TimerType.disable
                          
                      ) ?
                      Container(
                        height: 280,
                        width: MediaQuery.of(context).size.width,
                        decoration: BoxDecoration(
                            color: dark_sharp ,

                            // border: Border.all(color: base,width: 0.5),
                            borderRadius: BorderRadius.circular(4)
                        ),
                        child: Column(
                          children: [


                             Padding(
                              padding: EdgeInsets.symmetric(horizontal: 16,vertical: 16),
                              child: Align(
                                alignment: Alignment.centerRight,

                                child: Text(
                                  "زمان تایمر",
                                  style: titleStyle,
                                ),
                              ),
                            ) ,
                            Expanded(
                              child: PageView(
                              
                                physics: const NeverScrollableScrollPhysics(),
                                controller: viewModel.pageController,
                                scrollDirection: Axis.horizontal,
                                children: [
                                  /// temperature
                                  // Container(
                                  //   padding: EdgeInsets.only(left: 16,top: 24),
                                  //   child: Row(
                                  //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  //     crossAxisAlignment: CrossAxisAlignment.start,
                                  //     children: [
                                  //       Column(
                                  //         mainAxisAlignment: MainAxisAlignment.start,
                                  //         crossAxisAlignment: CrossAxisAlignment.end,
                                  //         children: [
                                  //           Row(
                                  //             crossAxisAlignment: CrossAxisAlignment.center,
                                  //             mainAxisAlignment: MainAxisAlignment.center,
                                  //             children: [
                                  //               const Text(
                                  //                 "درجه ",
                                  //                 style: TextStyle(fontSize: 16, color: white),
                                  //               ),
                                  //               SizedBox(
                                  //                 height: 160,
                                  //                 width: 46,
                                  //                 child: PageView.builder(
                                  //                   controller: viewModel.tempPageController,
                                  //                   scrollDirection: Axis.vertical,
                                  //                   onPageChanged: (p) {
                                  //                     viewModel.temp.value = p;
                                  //                   },
                                  //                   pageSnapping: true,
                                  //                   itemCount: 120,
                                  //                   itemBuilder: (c, i) {
                                  //                     int index =  (i) -39;
                                  //                     return Obx(
                                  //                           () => Transform(
                                  //                         alignment: Alignment.center,
                                  //                         transform: Matrix4.identity()
                                  //                           ..rotateX((viewModel.temp.value - i) * 0.5)
                                  //                           ..scale(
                                  //                             viewModel.temp.value == (i) ? 1.0 : 0.6,
                                  //                           )
                                  //                           ..translate(0.0, (i - viewModel.temp.value)*1, 0.0),
                                  //                         child: Text("${index + 1}",
                                  //                             style: TextStyle(fontSize: 24, color: viewModel.temp.value == (i) ? base : Colors.white38),
                                  //                             textAlign: TextAlign.center),
                                  //                       ),
                                  //                     );
                                  //                   },
                                  //                 ),
                                  //               ),
                                  //               const Text(
                                  //                 " :آستانه دما ",
                                  //                 style: TextStyle(fontSize: 16, color: white),
                                  //               ),
                                  //             ],
                                  //           ),
                                  //         ],
                                  //       ),
                                  //       Obx(()=> Column(
                                  //         mainAxisAlignment: MainAxisAlignment.center,
                                  //         crossAxisAlignment: CrossAxisAlignment.end,
                                  //         children: [
                                  //           Row(
                                  //             children: [
                                  //               const Text(
                                  //                 "فن",
                                  //                 style: TextStyle(fontSize: 16, color: white),
                                  //               ),
                                  //               Radio.adaptive(
                                  //                   value: TempType.fan,
                                  //                   groupValue: viewModel.tempType.value,
                                  //                   onChanged: (v) {
                                  //                   if(kDebugMode)  print(v);
                                  //                     viewModel.setTempType(v as TempType);
                                  //                   }),
                                  //             ],
                                  //           ),
                                  //           Row(
                                  //             children: [
                                  //               const Text(
                                  //                 "هیتر",
                                  //                 style: TextStyle(fontSize: 16, color: white),
                                  //               ),
                                  //               Radio.adaptive(
                                  //                   value: TempType.heater,
                                  //                   groupValue: viewModel.tempType.value,
                                  //                   onChanged: (v) {
                                  //                   if(kDebugMode)  print(v);
                                  //                     viewModel.setTempType(v as TempType);
                                  //                   }),
                                  //             ],
                                  //           ),
                                  //         ],
                                  //       ),
                                  //       ),
                                  //       Obx(()=> Column(
                                  //         mainAxisAlignment: MainAxisAlignment.start
                                  //         ,
                                  //         crossAxisAlignment: CrossAxisAlignment.end,
                                  //         children: [
                                  //           Row(
                                  //             children: [
                                  //               const Text(
                                  //                 "1 سنسور",
                                  //                 style: TextStyle(fontSize: 16, color: white),
                                  //               ),
                                  //               Radio.adaptive(
                                  //                   value: TempSensor.a,
                                  //                   groupValue: viewModel.tempSensor.value,
                                  //                   onChanged: (v) {
                                  //                   if(kDebugMode)  print(v);
                                  //                     viewModel.setTempSensor(v as TempSensor);
                                  //                   }),
                                  //             ],
                                  //           ),
                                  //           Row(
                                  //             children: [
                                  //               const Text(
                                  //                 "2 سنسور",
                                  //                 style: TextStyle(fontSize: 16, color: white),
                                  //               ),
                                  //               Radio.adaptive(
                                  //                   value: TempSensor.b,
                                  //                   groupValue: viewModel.tempSensor.value,
                                  //                   onChanged: (v) {
                                  //                   if(kDebugMode)  print(v);
                                  //                     viewModel.setTempSensor(v as TempSensor);
                                  //                   }),
                                  //             ],
                                  //           ),
                                  //           Row(
                                  //             children: [
                                  //               const Text(
                                  //                 "3 سنسور",
                                  //                 style: TextStyle(fontSize: 16, color: white),
                                  //               ),
                                  //               Radio.adaptive(
                                  //                   value: TempSensor.c,
                                  //                   groupValue: viewModel.tempSensor.value,
                                  //                   onChanged: (v) {
                                  //                   if(kDebugMode)  print(v);
                                  //                     viewModel.setTempSensor(v as TempSensor);
                                  //                   }),
                                  //             ],
                                  //           ),
                                  //         ],
                                  //       ),
                                  //       ),
                                  //     ],
                                  //   ),
                                  // ),
                                  SizedBox(),
                                  /// interval
                                  SizedBox(
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child: Column(
                                            children: [
                                              const Text(
                                                "روشن",
                                                style: TextStyle(fontSize: 16, color:  white),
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
                                                          // print(p);
                                                        },
                                                        pageSnapping: true,
                                                        itemCount: viewModel.timerType.value == TimerType.startStop ? 24 : perHours[viewModel.perH.value] ,
                                                        itemBuilder: (c, i) {
                                                          return Obx(
                                                                () => Transform(
                                                              alignment: Alignment.center,
                                                              transform: Matrix4.identity()
                                                                ..rotateX((viewModel.startH.value - (i)) * 0.45)
                                                                ..scale(
                                                                  viewModel.startH.value == (i) ? 1.0 : 0.6,
                                                                )
                                                                ..translate(0.0, (i- viewModel.startH.value) * 10, 0.0),
                                                              child: Text("${i}",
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
                                                        String text = (index + 1) < 10 ? "0${index }" : "${index }" ;
                                                        return Obx(
                                                              () => Transform(
                                                            transform: Matrix4.identity()

                                                                  ..rotateX((viewModel.startM.value - (index)) * 0.45)
                                                        ..scale(
                                                        viewModel.startM.value == (index ) ? 1.0 : 0.6,
                                                        )
                                                        ..translate(0.0, ((index) - viewModel.startM.value) * 5, 0.0),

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
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.center,
                                                crossAxisAlignment: CrossAxisAlignment.center,
                                                children: [
                                                  const Text(
                                                    "ساعت",
                                                    style: TextStyle(fontSize: 16, color: white),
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
                                                              ..rotateX((viewModel.perH.value - (index)) * 0.45)
                                                              ..scale(
                                                                viewModel.perH.value == (index ) ? 1.0 : 0.6,
                                                              )
                                                              ..translate(0.0, ((index) - viewModel.perH.value) * 5, 0.0),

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
                                                        viewModel.endH.value = p ;
                                                      },
                                                      pageSnapping: true,
                                                      itemCount: 24,
                                                      itemBuilder: (c, i) {
                                                        return Obx(() => Transform(
                                                          alignment: Alignment.center,
                                                          transform: Matrix4.identity()
                                                            ..rotateX((viewModel.endH.value -i) * 0.45)
                                                            ..scale(
                                                              viewModel.endH.value == (i) ? 1.0 : 0.6,
                                                            )
                                                            ..translate(0.0, ((i ) - viewModel.endH.value) * 5, 0.0),
                                                          child: Text("${i}",
                                                              style: TextStyle(fontSize: 24, color: viewModel.endH.value == (i ) ? base : Colors.white38),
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
                                                        viewModel.endM.value = p ;
                                                      },
                                                      itemCount: 60,
                                                      itemBuilder: (c, index) {
                                                        String text = (index) < 10 ? "0${index}" : "${index}";
                                                        return Obx(
                                                              () => Transform(
                                                            transform: Matrix4.identity()
                                                              ..rotateX((viewModel.endM.value - (index )) * .45)
                                                              ..scale(
                                                                viewModel.endM.value == (index ) ? 1.0 : 0.6,
                                                              )
                                                              ..translate(0.0, ((index ) - viewModel.endM.value) * 5, 0.0),
                                                            alignment: Alignment.center,
                                                            child: Text(text,
                                                                style: TextStyle(fontSize: 24, color: viewModel.endM.value == (index) ? base : Colors.white38),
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
                                                    height: 160,
                                                    width: 40,
                                                    child: PageView.builder(
                                                      controller: viewModel.startHPageController,
                                                      scrollDirection: Axis.vertical,
                                                      onPageChanged: (p) {
                                                        viewModel.startH.value = p ;
                                                        // print(p);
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
                                                                viewModel.startH.value == (i ) ? 1.0 : 0.6,
                                                              )
                                                              ..translate(0.0, ((i) - viewModel.startH.value) * 5, 0.0),
                                                            child: Text("${i}",
                                                                style: TextStyle(fontSize: 24, color: viewModel.startH.value == (i ) ? base : Colors.white38),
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
                                                    height: 160,
                                                    width: 40,
                                                    child: PageView.builder(
                                                      controller: viewModel.startMPageController,
                                                      scrollDirection: Axis.vertical,
                                                      onPageChanged: (p) {
                                                        viewModel.startM.value = p ;
                                                      },
                                                      itemCount: 60,
                                                      itemBuilder: (c, index) {
                                                        String text = (index) < 10 ? "0$index" : "$index";
                                                        return Obx(
                                                              () => Transform(
                                                            transform: Matrix4.identity()
                                                              ..rotateX((viewModel.startM.value - (index )) * .45)
                                                              ..scale(
                                                                viewModel.startM.value == (index) ? 1.0 : 0.6,
                                                              )
                                                              ..translate(0.0, ((index ) - viewModel.startM.value) * 5, 0.0),
                                                            alignment: Alignment.center,
                                                            child: Text(text,
                                                                style: TextStyle(fontSize: 24, color: viewModel.startM.value == (index ) ? base : Colors.white38),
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

                                  /// cyclic
                                  SizedBox(
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child: Column(
                                            children: [

                                              const SizedBox(
                                                height: 16,
                                              ),
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.center,
                                                crossAxisAlignment: CrossAxisAlignment.center,
                                                children: [

                                                   Obx(()=>Text(
                                                      "دقیقه روشن ${viewModel.cycleM.value+1 }  دقیقه خاموش ",
                                                      style: TextStyle(
                                                        fontSize: 14,
                                                        color: white,
                                                      ),
                                                                                                       ),
                                                   ),
                                                  SizedBox(
                                                    height: 150,
                                                    width: 40,
                                                    child:PageView.builder(
                                                      controller: viewModel.cycleMPageController,
                                                      scrollDirection: Axis.vertical,
                                                      onPageChanged: (p) {
                                                        viewModel.cycleM.value = p;
                                                      },
                                                      pageSnapping: true,
                                                      itemCount: 99,
                                                      itemBuilder: (c, i) {
                                                        return Obx(
                                                              () => Transform(
                                                            alignment: Alignment.center,
                                                            transform: Matrix4.identity()
                                                              ..rotateX((viewModel.cycleM.value - (i+1)) * 0.5)
                                                              ..scale(
                                                                viewModel.cycleM.value == (i) ? 1.0 : 0.6,
                                                              )
                                                              ..translate(0.0, (i - viewModel.cycleM.value) * 10, 0.0),
                                                            child: Text("${i + 1}",
                                                                style: TextStyle(fontSize: 24, color: viewModel.cycleM.value == (i) ? base : Colors.white38),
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
                      ): const SizedBox(height: 24,),
                    ],
                  ),
                ),
                    const SizedBox(
                      height: 44,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Obx(
                            () => BottomButton(
                              padding: 0,

                              height: 60,
                              minWidth: 160,
                              isLoading: viewModel.isLoading.value,
                              title: "ذخیره",
                              onPressed: () {
                                viewModel.saveTimer(selectedRelay);
                              },
                            ),
                          ),
                          Obx(
                                () => BottomButton(
                                  padding: 0,
                              height: 60,
                              minWidth: 160,
                              isLoading: viewModel.isLoading.value,
                              title: "بازگشت",
                              bgColor: grey,
                              txtColor: base,
                              onPressed: () {
                                Get.back();
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(
                      height: 24,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ));
  }
  Widget buildRelayNameModal(BuildContext context) {
    return MyBottomSheet(
      title: "نام خروجی",
      body: Column(
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 4.0),
                child: Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox(
                        width: 280,
                        height: 60,
                        child: TextFormField(
                          textAlign: TextAlign.center,
                          maxLength: 12,
                          textAlignVertical: TextAlignVertical.top,

                          decoration: InputDecoration(
                            contentPadding: EdgeInsets.only(bottom:8)
                          ),
                          style: const TextStyle(fontSize: 24, color: sharp),
                          controller: viewModel.labelController,
                          onChanged: (value) {
                            if (value != viewModel.device.value.relays![selectedRelay].label) {
                              viewModel.labelIsEdited.value = true;
                            } else {
                              viewModel.labelIsEdited.value = false;
                            }
                          },
                        ),
                      ),

                    ],
                  ),

                // Text(
                //   viewModel.device.relays![selectedRelay].label ?? "",
                //   style: const TextStyle(fontSize: 32, color: primary),
              ),
            ],
          ),
          SizedBox(height: 24,),
          buildInfo(text: "برای تغییر این نام یک پیامک ارسال می شود و در دستگاه ذخیره می شود"),
        ],
      ),onCloseTap: (){
      viewModel.labelIsEdited.value = false;
    },
      onSubmit: (){
          if (viewModel.isLoading.value) {
            return;
          }
          viewModel.editLabel(selectedRelay);
      },
    );
  }
}

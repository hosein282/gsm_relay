import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gsm_relay/screens/home/home_viewmodel.dart';
import 'package:gsm_relay/utils/widgets/font_family.dart';

import '../../data/constants/constants.dart';
import '../../utils/widgets/bottom_button.dart';
import '../../utils/widgets/text_styles.dart';
import '../../utils/widgets/title_text.dart';
import '../scenario/createScenario.dart';
import 'home.dart';

class ScenarioPage extends StatelessWidget {
  ScenarioPage({required this.viewModel, super.key});
  HomeViewModel viewModel;
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Stack(
        fit: StackFit.expand,
        alignment: Alignment.topCenter,
        // mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Obx(
            () =>
                (viewModel.device.value.scenario == null
                    || viewModel.device.value.scenario!.isEmpty)?

                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    DropdownButton(
                      padding: EdgeInsets.symmetric(horizontal: 48,vertical: 24),
                        borderRadius: BorderRadius.circular(48),
                        style: TextStyle(color: black,fontFamily: MyFont.bold,fontSize: 24),
                        alignment: Alignment.center,
                        elevation: 2,
                        icon: Padding(
                          padding: const EdgeInsets.only(left:8.0),
                          child: Icon(Icons.auto_awesome_mosaic_rounded,size: 24,color: black,),
                        ),
                        // hint: Text("اننتخاب عملکرد ",style: TextStyle(color: sharp),),
                        isDense: false,

                        value: viewModel.selectedScenarioTemp.value,

                        items:
                        viewModel.scenariosTemps.map((e){
                          return    DropdownMenuItem(
                              value: e,
                              child:Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(e,style: TextStyle(color: black,fontSize: 14),),
                                ],
                              ) );
                        }).toList()
                        , onChanged:(v){
                      viewModel.selectedScenarioTemp.value = v as String;
                    })
                  ],
                )

                // const Column(
                //   mainAxisAlignment: MainAxisAlignment.center,
                //   children: [
                //     Icon(Icons.auto_awesome_mosaic_rounded,size: 80,color: gradienr_5,),
                //     Text("سناریویی ثبت نشده",style: TextStyle(color: gradienr_1),),
                //   ],
                // )
                    :
                ListView.builder(
              padding: const EdgeInsets.only(bottom: 190),
              itemCount: viewModel.device.value.scenario?.length ?? 0,
              itemBuilder: (c, index) {
                // Scenario? viewModel.device.value.scenario?[index] = viewModel.device.value.scenario?[index];
                var item = viewModel.device.value.scenario?[index];
                var cond = "";
                String inVal = "";
                String outVal = "";
                String input = "";
                String out = "";
                String oOut = "";
                ////
                if (item?.inType == 'a') {
                  if (
                  viewModel.device.value.analog?[item?.input ?? 0].label != null &&
                      viewModel.device.value.analog![item?.input ?? 0].label!.isNotEmpty) {
                    input = viewModel.device.value.analog?[item?.input ?? 0].label ?? "";
                  } else {
                    input = "آنالوگ";
                  }
                } else if (item?.inType == 't') {
                  input = "دماسنج ${item?.input ?? 0}";
                } else if (item?.inType == 'd') {
                  if (viewModel.device.value.inputs?[item?.input ?? 0].label != null &&
                      viewModel.device.value.inputs![item?.input ?? 0].label!.isNotEmpty) {
                    input = viewModel.device.value.inputs?[item?.input ?? 0].label ?? "";
                  } else {
                    input = "دیجیتال ${(item?.input??0)+1}";
                  }
                }
                /////
                if (item?.value?[1] == 'r') {
                  if (viewModel.device.value.relays?[item?.outPin ?? 0].label != "") {
                    out = viewModel.device.value.relays?[item?.outPin ?? 0].label ?? "";
                  } else {
                    out = "رله ${(item?.outPin ?? 0) + 1}";
                  }
                } else if (item?.value?[1] == 'p') {
                  out = "pwm ${(item?.outPin ?? 0) + 1}";
                }

                ///
                if (viewModel.device.value.relays![item?.outPin ?? 0].label!.isNotEmpty) {
                  oOut = viewModel.device.value.relays![item?.outPin ?? 0].label!;
                } else {
                  oOut = "رله ${(item?.outPin ?? 0) + 1}";
                }

                RxBool active = (viewModel.device.value.scenario?[index].active ?? false).obs;
                if (item != null && item.value != null && item.value!.isNotEmpty) {
                  cond = item.value?[0] == "o" && item.condition == "=="
                      ? "همسو با "
                      : item.value?[0] == "o" && item.condition == "!="
                          ? "معکوس"
                          : item.condition == ">"
                              ? "بیشتر از"
                              : item.condition == "<"
                                  ? "کمتر از "
                                  : item.condition == "=="
                                      ? "برابر با"
                                      : "";

                  if (item.value?[0] == 'd') {
                    if ((int.tryParse(item.value?.split(":")[2] ?? '0') ?? 0) == 1) {
                      inVal = "خاموش، ";
                    } else {
                      inVal = "روشن، ";
                    }
                  } else {
                    inVal = ((double.tryParse(item.value?[2] ?? '0') ?? 0) + 1).toString();
                  }

                  if (item.value?[1] == 'r') {
                    outVal = (item.outState ?? false) ? "روشن" : "خاموش";
                  } else {
                    outVal = (item.outValue ?? 0).toString();
                  }
                }

                return item != null && item.value != null && item.value!.isNotEmpty
                    ? Container(
                        margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                        height: 106,
                        width: double.infinity,
                        decoration: BoxDecoration(
                            color: (item.active??false) ?  button_1:button_3, borderRadius: BorderRadius.circular(24), border: Border.all(color: Colors.black12)),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                PopupMenuButton(
                                  itemBuilder: (BuildContext context) {
                                    return [
                                      // PopupMenuItem(
                                      //     onTap: () {
                                      //     },
                                      //     child: Row(
                                      //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      //       children: [
                                      //         const Icon(
                                      //           Icons.settings,
                                      //           color: button_4,
                                      //           size: 18,
                                      //         ),
                                      //         Text(
                                      //           "تنظیمات",
                                      //           style: descStyle.copyWith(color: button_4, fontSize: 14),
                                      //         ),
                                      //       ],
                                      //     )),${viewModel.device.value.scenario?[index][index].value?[0] == 'd' ? ((int.tryParse(viewModel.device.value.scenario?[index][index].value?[2] ?? '0') ?? 0) + 1).toString() : viewModel.device.value.scenario?[index][index].value?[0] == 't' ?  ((double.tryParse(viewModel.device.value.scenario?[index][index].value?[2] ?? '0') ?? 0) + 1).toString(): ""}"
                                      PopupMenuItem(
                                          onTap: () {
                                            viewModel.removeScenario(index);
                                          },
                                          child: Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              const Icon(
                                                Icons.delete_forever,
                                                color: primary,
                                                size: 18,
                                              ),
                                              Text(
                                                "حذف",
                                                style: descStyle.copyWith(color: primary, fontSize: 14),
                                              ),
                                            ],
                                          ))
                                    ];
                                  },
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                  child: const Icon(
                                    Icons.more_vert,
                                    color: base,
                                    size: 18,
                                  ),
                                ),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(right: 8.0),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.end,
                                        children: [
                                          Text(
                                            "سناریو ${index + 1}",
                                            style: TextStyle(color: base, fontSize: 16, fontFamily: MyFont.bold),
                                          ),
                                          const SizedBox(
                                            height: 6,
                                          ),
                                          Text(
                                            (active.value ?? false) ? " روشن" : "خاموش",
                                            style: TextStyle(color: base, fontSize: 10),
                                          ),
                                        ],
                                      ),
                                    ),

                                    /// Buttons
                                    GestureDetector(
                                      onTap: () {
                                        if (item.isLoading ?? false) {
                                          return;
                                        }

                                        viewModel.toggleScenario(index);
                                      },
                                      child: Stack(
                                        children: [
                                          Container(
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(50),
                                              color: (active.value ?? false) ? base : base2,
                                            ),
                                            height: 64,
                                            width: 38,
                                          ),
                                          AnimatedPositioned(
                                            top: (active.value) ? 1 : 27,
                                            right: 0,
                                            left: 0,
                                            curve: Curves.linearToEaseOut,
                                            duration: const Duration(milliseconds: 300),
                                            child: Obx(
                                              () => Container(
                                                height: 34,
                                                width: 34,
                                                decoration:  BoxDecoration(
                                                  // border: Border.all(color: gradienr_3),
                                                  shape: BoxShape.circle,
                                                  color:  (active.value) ? sharp : white,
                                                ),
                                                margin: const EdgeInsets.symmetric(vertical: 1),
                                                child: (viewModel.device.value.scenario![index].isLoading ?? false)
                                                    ? const CupertinoActivityIndicator(
                                                        color: base,
                                                      )
                                                    : Icon(
                                                        Icons.power_settings_new_rounded,
                                                        size: 22,
                                                        weight: 1,
                                                        color: (active.value) ?  base : grey,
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
                            // Text(
                            //   viewModel.device.value.scenario?[index].value??"",
                            //   style: TextStyle(
                            //     color: base,
                            //     fontSize: 16,
                            //   ),
                            //   textAlign: TextAlign.center,
                            // ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              textDirection: TextDirection.rtl,
                              children: [
                                viewModel.device.value.scenario?[index].value?[0] == 'o'
                                    ? Text(
                                        "خروجی ${((int.tryParse(viewModel.device.value.scenario?[index].value?[2] ?? '0') ?? 0) + 1).toString()} ",
                                        style: const TextStyle(
                                          color: base,
                                          fontSize: 14,
                                        ),
                                        textAlign: TextAlign.center,
                                      )
                                    : Text(
                                        " اگر ${input} ",
                                        style: const TextStyle(
                                          color: base,
                                          fontSize: 14,
                                        ),
                                        textAlign: TextAlign.center,
                                  textDirection: TextDirection.rtl,
                                      ),
                                Text(
                                  " ${cond}",
                                  style: TextStyle(color: base, fontSize: 14),
                                  textAlign: TextAlign.center,
                                ),
                                (item.inType == 'o')
                                    ? const SizedBox()
                                    : Text(
                                        "${viewModel.device.value.scenario?[index].value?[0] == 'a' ? "%${viewModel.device.value.scenario![index].threshold?.toInt()} " : viewModel.device.value.scenario?[index].value?[0] == 'd' || viewModel.device.value.scenario?[index].value?[0] == 'o' ? inVal : viewModel.device.value.scenario?[index].value?[0] == 't' ? "${viewModel.device.value.scenario![index].threshold} درجه " : ""}",
                                        style: const TextStyle(
                                          color: base,
                                          fontSize: 14,
                                        ),
                                        textDirection: TextDirection.rtl,
                                        textAlign: TextAlign.center,
                                      ),
                                (viewModel.device.value.scenario?[index].value?[0] == 'o')
                                    ? Text(
                                        " $out",
                                        style: const TextStyle(
                                          color: base,
                                          fontSize: 14,
                                        ),
                                        textAlign: TextAlign.center,
                                      )
                                    : Text(
                                        " $out",
                                        style: const TextStyle(
                                          color: base,
                                          fontSize: 14,
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                (viewModel.device.value.scenario?[index].value?[0] == 'o')
                                    ? SizedBox()
                                    : Text(
                                        "${outVal}",
                                        style: TextStyle(
                                          color: base,
                                          fontSize: 14,
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                              ],
                            ),
                          ],
                        ))
                    : const SizedBox();
              },
            ),
          ),
          Positioned(
            bottom: 100,
            right: 16,
            child: InkWell(
              onTap: () {
                // var pass = md5.convert(utf8.encode("ll00")).toString();
                // print(pass);
                Get.to(CreateScenario(
                  viewModel: viewModel,
                ));
                // showModalBottomSheet(
                //     context: context,
                //     elevation: 20,
                //     // constraints: BoxConstraints(maxHeight: 640),
                //     backgroundColor: white,
                //     isScrollControlled: true,
                //     builder: (context) {
                //       return buildInputModal(context);
                //     });
              },
              child: Container(
                decoration: const BoxDecoration(shape: BoxShape.circle, color: white, boxShadow: [BoxShadow(color: button_3, blurRadius: 10)]),
                height: 50,
                width: 50,
                child: const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.add_rounded,
                      color: black,
                      size: 40,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  SingleChildScrollView buildInputModal(BuildContext context) {
    // viewModel.inputType.value = viewModel.device.value.inputs?[index].type == 's'
    //     ? InputType.security
    //     : viewModel.device.value.inputs?[index].type == 'p'
    //     ? InputType.pump
    //     : InputType.disable;
    // viewModel.selectedGate = ((viewModel.device.value.inputs?[index].out ?? 0) + 1);
    var digitals = [
      ...(viewModel.device.value.inputs ?? []).map((v) => v.label ?? "دیجیتال ${(viewModel.device.value.inputs?.indexOf(v) ?? 0) + 1}"),
    ];
    var analogs = [
      ...(viewModel.device.value.analog ?? []).map((q) => q.label ?? "آنالوگ ${(viewModel.device.value.analog?.indexOf(q) ?? 0) + 1}"),
    ];
    var temps = [
      ...(viewModel.device.value.temps ?? []).map((e) => "دماسنج ${(viewModel.device.value.temps?.indexOf(e) ?? 0) + 1}"),
    ];
    List input = [];
    analogs.forEach((e) => input.add({'label': e, 'icon': Icons.waves_rounded, 'type': double}));
    digitals.forEach((e) => input.add({'label': e, 'icon': Icons.insert_link_outlined, 'type': bool}));
    temps.forEach((e) => input.add({'label': e, 'icon': Icons.thermostat_auto, 'type': double}));

    if (kDebugMode) {
    if(kDebugMode)  print([
      ...(viewModel.device.value.inputs ?? []).map((v) => v.label ?? "${viewModel.device.value.inputs?.indexOf(v)}"),
      ...(viewModel.device.value.analog ?? []).map((q) => q.label ?? "آنالوگ ${viewModel.device.value.analog?.indexOf(q)}"),
      ...(viewModel.device.value.temps ?? []).map((e) => "دماسنج ${viewModel.device.value.temps?.indexOf(e)}"),
    ]);
    }
  if(kDebugMode)  print(input);
    return SingleChildScrollView(
      padding: MediaQuery.of(context).viewInsets,
      child: Container(
        height: 440,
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
                  title: "طراحی سناریو",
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
          buildInfo(text: "اتصال یک ورودی به خروجی با شرط دلخواه"),
          Obx(
            () => Row(
              textDirection: TextDirection.rtl,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 8.0),
                  child: Text(
                    "اگر",
                    textDirection: TextDirection.rtl,
                    textAlign: TextAlign.right,
                    style: const TextStyle(color: dark_black),
                  ),
                ),
                Directionality(
                  textDirection: TextDirection.rtl,
                  child: DropdownMenu(
                    label: Text("شرط"),
                    textStyle: TextStyle(color: dark_black),
                    trailingIcon: const Icon(
                      Icons.arrow_drop_down_sharp,
                      size: 20,
                      color: dark_black,
                    ),
                    initialSelection: viewModel.inputVariable['label'],
                    selectedTrailingIcon: SizedBox(),
                    width: 130,
                    inputDecorationTheme: InputDecorationTheme(
                        fillColor: base,
                        contentPadding: EdgeInsets.symmetric(horizontal: 8),
                        filled: true,
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))),
                    onSelected: (t) {
                    if(kDebugMode)  print(t);
                      viewModel.inputVariable.value = input.firstWhere((e) => e['label'] == t!);
                    },
                    dropdownMenuEntries: input
                        .map((e) => DropdownMenuEntry(
                              labelWidget: Text(
                                e['label'],
                                textDirection: TextDirection.rtl,
                                textAlign: TextAlign.right,
                                style: TextStyle(color: dark_black),
                              ),
                              value: e['label'],
                              trailingIcon: Icon(e['icon'] ?? Icons.notifications_active),
                              label: e['label'],
                            ))
                        .toList(),
                  ),
                ),
                SizedBox(
                  width: 8,
                ),
                (viewModel.inputVariable['type'] != double)
                    ? DropdownMenu(
                        label: Text("وضعیت"),
                        textStyle: TextStyle(color: dark_black),
                        trailingIcon: const Icon(
                          Icons.arrow_drop_down_sharp,
                          size: 20,
                          color: dark_black,
                        ),
                        initialSelection: viewModel.inputType.value,
                        selectedTrailingIcon: SizedBox(),
                        width: 80,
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
                                    e == InputType.high ? "روشن" : "خاموش",
                                    textDirection: TextDirection.rtl,
                                    textAlign: TextAlign.right,
                                    style: TextStyle(color: dark_black),
                                  ),
                                  value: e,
                                  trailingIcon: Icon(e == InputType.high ? Icons.power : Icons.power_off),
                                  label: e == InputType.high ? "روشن" : "خاموش",
                                ))
                            .toList(),
                      )
                    : SizedBox(
                        child: Row(
                          children: [
                            SizedBox(
                              width: 60,
                              child: TextFormField(
                                controller: viewModel.scenarioThresholdController,
                                decoration: InputDecoration(
                                  border: OutlineInputBorder(borderSide: BorderSide(color: grey)),
                                ),
                                keyboardType: TextInputType.number,
                              ),
                            ),
                            Directionality(
                              textDirection: TextDirection.rtl,
                              child: DropdownMenu(
                                label: Text("وضعیت"),
                                textStyle: TextStyle(color: dark_black),
                                trailingIcon: const Icon(
                                  Icons.arrow_drop_down_sharp,
                                  size: 20,
                                  color: dark_black,
                                ),
                                initialSelection: viewModel.condition.value,
                                selectedTrailingIcon: SizedBox(),
                                width: 120,
                                inputDecorationTheme: InputDecorationTheme(
                                    fillColor: base,
                                    contentPadding: EdgeInsets.symmetric(horizontal: 8),
                                    filled: true,
                                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))),
                                onSelected: (t) {
                                  viewModel.condition.value = t!;
                                },
                                dropdownMenuEntries: Conditions.values
                                    .map((e) => DropdownMenuEntry(
                                          labelWidget: Text(
                                            e == Conditions.gte
                                                ? "بزگتر از"
                                                : e == Conditions.lte
                                                    ? "کوچکتر از"
                                                    : "برابر با",
                                            textDirection: TextDirection.rtl,
                                            textAlign: TextAlign.right,
                                            style: TextStyle(color: dark_black),
                                          ),
                                          value: e,
                                          trailingIcon: Icon(e == Conditions.gte
                                              ? Icons.arrow_forward_ios_rounded
                                              : e == Conditions.lte
                                                  ? Icons.arrow_back_ios_new_rounded
                                                  : Icons.menu),
                                          label: e == Conditions.gte
                                              ? "بزگتر از"
                                              : e == Conditions.lte
                                                  ? "کوچکتر از"
                                                  : "برابر با",
                                        ))
                                    .toList(),
                              ),
                            ),
                          ],
                        ),
                      ),
              ],
            ),
          ),
          const SizedBox(
            height: 16,
          ),
          Row(
            textDirection: TextDirection.rtl,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.only(left: 8.0),
                child: Text(
                  "سپس",
                  textDirection: TextDirection.rtl,
                  textAlign: TextAlign.right,
                  style: const TextStyle(color: dark_black),
                ),
              ),
              Row(
                children: [
                  Directionality(
                    textDirection: TextDirection.rtl,
                    child: DropdownMenu<String>(
                        label: const Text("خروجی"),
                        textStyle: const TextStyle(color: dark_black),
                        trailingIcon: const Icon(
                          Icons.arrow_drop_down_sharp,
                          size: 20,
                          color: dark_black,
                        ),
                        initialSelection: (viewModel.selectedGate),
                        selectedTrailingIcon: const SizedBox(),
                        width: 120,
                        inputDecorationTheme: InputDecorationTheme(
                            fillColor: base,
                            contentPadding: const EdgeInsets.symmetric(horizontal: 8),
                            filled: true,
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))),
                        onSelected: (t) {
                        if(kDebugMode)  print(t);

                          viewModel.selectedGate = (t as String);
                        },
                        dropdownMenuEntries: [
                          ...(viewModel.device.value.relays ?? []).map((v) => v.output ?? "ورودی ${(viewModel.device.value.relays?.indexOf(v) ?? 0) + 1}"),
                          ...(viewModel.device.value.pwm ?? []).map((q) => q.label ?? "pwm ${(viewModel.device.value.pwm?.indexOf(q) ?? 0) + 1}"),
                        ]
                            .map((i) => DropdownMenuEntry<String>(
                                  labelWidget: Text(
                                    "${i}",
                                    textDirection: TextDirection.rtl,
                                    textAlign: TextAlign.right,
                                    style: const TextStyle(color: dark_black),
                                  ),
                                  value: i.toString(),
                                  label: "${i}",
                                ))
                            .toList()
                        // List.generate(
                        //     viewModel.device.value.relays?.length ?? 0,
                        //         (i) => DropdownMenuEntry(
                        //       labelWidget: Text(
                        //         "${i + 1}",
                        //         textDirection: TextDirection.rtl,
                        //         textAlign: TextAlign.right,
                        //         style: const TextStyle(color: dark_black),
                        //       ),
                        //       value: i,
                        //       label: "${i + 1}",
                        //     )),
                        ),
                  ),
                ],
              ),
              const SizedBox(
                width: 8,
              ),
              Directionality(
                textDirection: TextDirection.rtl,
                child: DropdownMenu(
                  label: Text("وضعیت"),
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
                              e == InputType.high ? "روشن" : "خاموش",
                              textDirection: TextDirection.rtl,
                              textAlign: TextAlign.right,
                              style: TextStyle(color: dark_black),
                            ),
                            value: e,
                            trailingIcon: Icon(e == InputType.high ? Icons.power : Icons.power_off),
                            label: e == InputType.high ? "روشن" : "خاموش",
                          ))
                      .toList(),
                ),
              ),
            ],
          ),
          buildInfo(
            text: "حالت دزدگیر: با تحریک ورودی، پیامک و تماس با شماره مدیر برقرار خواهد شد ",
            icon: Icons.security,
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
                    // viewModel.setInput(index);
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
      ),
    );
  }
}

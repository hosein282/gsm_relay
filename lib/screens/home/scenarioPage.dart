import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:gsm_relay/screens/home/home_viewmodel.dart';
import 'package:gsm_relay/utils/widgets/font_family.dart';

import '../../data/constants/constants.dart';
import '../../data/models/relay/scenario.dart';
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
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Obx(
          () => ListView.builder(
            shrinkWrap: true,
            padding: EdgeInsets.zero,
            itemCount: viewModel.device.value.scenario?.length ?? 0,
            itemBuilder: (c, index) {
              // Scenario? viewModel.device.value.scenario?[index] = viewModel.device.value.scenario?[index];
              var cond = "";

              String inVal = "";
              String outVal = "";
              if (viewModel.device.value.scenario?[index] != null &&
                  viewModel.device.value.scenario?[index].value != null &&
                  viewModel.device.value.scenario![index].value!.isNotEmpty) {
                cond = viewModel.device.value.scenario?[index].value?[0] == "o" && viewModel.device.value.scenario?[index].condition == "=="
                    ? "همسو با "
                    : viewModel.device.value.scenario?[index].value?[0] == "o" && viewModel.device.value.scenario?[index].condition == "!="
                        ? "معکوس"
                        : viewModel.device.value.scenario?[index].condition == ">"
                            ? "بیشتر از"
                            : viewModel.device.value.scenario?[index].condition == "<"
                                ? "کمتر از "
                                : viewModel.device.value.scenario?[index].condition == "=="
                                    ? "برابر با"
                                    : "";

                if (viewModel.device.value.scenario?[index].value?[0] == 'd') {
                  if ((int.tryParse(viewModel.device.value.scenario?[index].value?.split(":")[2] ?? '0') ?? 0) == 1) {
                    inVal = "روشن";
                  } else {
                    inVal = "خاموش";
                  }
                } else {
                  inVal = ((double.tryParse(viewModel.device.value.scenario?[index].value?[2] ?? '0') ?? 0) + 1).toString();
                }

                if (viewModel.device.value.scenario?[index].value?[1] == 'r') {
                  outVal = (viewModel.device.value.scenario?[index].outState ?? false) ? "روشن" : "خاموش";
                } else {
                  outVal = (viewModel.device.value.scenario?[index].outValue ?? 0).toString();
                }
              }

              return viewModel.device.value.scenario?[index] != null &&
                      viewModel.device.value.scenario?[index].value != null &&
                      viewModel.device.value.scenario![index].value!.isNotEmpty
                  ? Container(
                      margin: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      height: 76,
                      width: double.infinity,
                      decoration: BoxDecoration(
                          color: (viewModel.device.value.scenario![index].isLoading) ? button_3 : button_1,
                          borderRadius: BorderRadius.circular(4),
                          border: Border.all(color: Colors.black12)),
                      child: Stack(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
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
                                  Text(
                                    "سناریو ${index + 1}",
                                    style: TextStyle(color: base, fontSize: 16, fontFamily: MyFont.bold),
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
                                          style: TextStyle(
                                            color: base,
                                            fontSize: 16,
                                          ),
                                          textAlign: TextAlign.center,
                                        )
                                      : Text(
                                          " اگر ${viewModel.device.value.scenario?[index].value?[0] == 'a' ? "آنالوگ" : viewModel.device.value.scenario?[index].value?[0] == 't' ? "دماسنج" : "دیجیتال"} ${((int.tryParse(viewModel.device.value.scenario?[index].value?[2] ?? '0') ?? 0) + 1).toString()} ",
                                          style: TextStyle(
                                            color: base,
                                            fontSize: 16,
                                          ),
                                          textAlign: TextAlign.center,
                                        ),
                                  Text(
                                    " ${cond}",
                                    style: TextStyle(color: base, fontSize: 16),
                                    textAlign: TextAlign.center,
                                  ),
                                  (viewModel.device.value.scenario?[index].value?[0] == 'o')
                                      ? SizedBox()
                                      : Text(
                                          "${viewModel.device.value.scenario?[index].value?[0] == 'a' ? "%${viewModel.device.value.scenario![index].threshold?.toInt()} " : viewModel.device.value.scenario?[index].value?[0] == 'd' || viewModel.device.value.scenario?[index].value?[0] == 'o' ? inVal :
                                          viewModel.device.value.scenario?[index].value?[0] == 't'? "${viewModel.device.value.scenario![index].threshold} درجه ":
                                          ""}",
                                          style: TextStyle(
                                            color: base,
                                            fontSize: 16,
                                          ),
                                          textDirection: TextDirection.rtl,

                                          textAlign: TextAlign.center,
                                        ),
                                  (viewModel.device.value.scenario?[index].value?[0] == 'o')
                                      ? Text(
                                          "${viewModel.device.value.relays?[viewModel.device.value.scenario?[index].outPin ?? 0].label != null && viewModel.device.value.relays![viewModel.device.value.scenario?[index].outPin ?? 0].label!.isNotEmpty ? viewModel.device.value.relays![viewModel.device.value.scenario![index].outPin ?? 0].label! : "رله ${(viewModel.device.value.scenario?[index].outPin ?? 0) + 1}"}",
                                          style: TextStyle(
                                            color: base,
                                            fontSize: 16,
                                          ),
                                          textAlign: TextAlign.center,
                                        )
                                      : Text(
                                          " ${viewModel.device.value.scenario?[index].value?[1] == 'r' ? "رله" : "pwm"}  ${(viewModel.device.value.scenario?[index].outPin ?? 0) + 1}",
                                          style: TextStyle(
                                            color: base,
                                            fontSize: 16,
                                          ),
                                          textAlign: TextAlign.center,
                                        ),
                                  (viewModel.device.value.scenario?[index].value?[0] == 'o')
                                      ? SizedBox()
                                      : Text(
                                          "${outVal}",
                                          style: TextStyle(
                                            color: base,
                                            fontSize: 16,
                                          ),
                                          textAlign: TextAlign.center,
                                        ),
                                ],
                              ),
                            ],
                          ),
                          Positioned(
                              right: -20,
                              top: -20,
                              child: Icon(
                                Icons.auto_awesome_mosaic_rounded,
                                size: 122,
                                color: white.withAlpha(10),
                              ))
                        ],
                      ))
                  : SizedBox();
            },
          ),
        ),
        InkWell(
          onTap: () {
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
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 60),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.add_circle),
                Text('ِیک سناریوی جدید'),
              ],
            ),
          ),
        )
      ],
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

    print([
      ...(viewModel.device.value.inputs ?? []).map((v) => v.label ?? "${viewModel.device.value.inputs?.indexOf(v)}"),
      ...(viewModel.device.value.analog ?? []).map((q) => q.label ?? "آنالوگ ${viewModel.device.value.analog?.indexOf(q)}"),
      ...(viewModel.device.value.temps ?? []).map((e) => "دماسنج ${viewModel.device.value.temps?.indexOf(e)}"),
    ]);
    print(input);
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
                      print(t);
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
                          print(t);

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

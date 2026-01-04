import 'package:collection/collection.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:gsm_relay/screens/home/home_viewmodel.dart';

import '../../data/constants/constants.dart';
import '../../utils/widgets/bottom_button.dart';
import '../../utils/widgets/title_text.dart';
import '../home/home.dart';

class CreateScenario extends StatelessWidget {
  CreateScenario({required this.viewModel, super.key});
  HomeViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    Map<String, String> types = {'output': 'خروجی', 'digital': 'ورودی دیجیتال', 'analog': 'ورودی آنالوگ', 'temp': 'سنسور دما'};
    var digital = [
      ...(viewModel.device.value.inputs ?? [])
          .map((v) => v.label != null && v.label!.isNotEmpty ? v.label : "دیجیتال ${(viewModel.device.value.inputs?.indexOf(v) ?? 0) + 1}"),
    ];
    var analog = [
      ...(viewModel.device.value.analog ?? [])
          .map((q) => q.label != null && q.label!.isNotEmpty ? q.label : "آنالوگ ${(viewModel.device.value.analog?.indexOf(q) ?? 0) + 1}"),
    ];
    var temps = [
      ...(viewModel.device.value.temps ?? []).mapIndexed((i, e) => "دماسنج ${(i) + 1}"),
    ];
    var relay = [
      ...(viewModel.device.value.relays ?? [])
          .map((v) => (v.label != null && v.label!.isNotEmpty) ? v.label : "رله ${(viewModel.device.value.relays?.indexOf(v) ?? 0) + 1}")
    ];
    var pwm = [
      ...(viewModel.device.value.pwm ?? [])
          .map((q) => q.label != null && q.label!.isNotEmpty ? q.label : "pwm ${(viewModel.device.value.pwm?.indexOf(q) ?? 0) + 1}"),
    ];
    List input = [];
    filterInputType(String type) {
      viewModel.inputVariable['threshold'] = null;
      input = [];
      switch (type) {
        case 'output':
          relay.forEachIndexed((i, e) => input.add({'label': e, 'icon': Icons.toggle_on, 'type': 'output', 'value': 0, 'index': i}));
          break;
        case 'digital':
          digital.forEachIndexed(
              (i, e) => input.add({'label': e, 'icon': Icons.insert_link_outlined, 'type': ConditionType.digital.name, 'threshold': 0.0, 'index': i}));
          viewModel.inputVariable.value;
          break;
        case 'analog':
          analog
              .forEachIndexed((i, e) => input.add({'label': e, 'icon': Icons.waves_rounded, 'type': ConditionType.analog.name, 'threshold': 0.0, 'index': i}));
          break;
        case 'temp':
          temps.forEachIndexed((i, e) => input.add({'label': e, 'icon': Icons.thermostat_auto, 'type': ConditionType.temp.name, 'threshold': 0.0, 'index': i}));
          break;
      }
    }
    // filterInputType(viewModel.inputVariable['type']??"relay");

    // print([
    //   ...(viewModel.device.value.inputs ?? []).map((v) => v.label ?? "${viewModel.device.value.inputs?.indexOf(v)}"),
    //   ...(viewModel.device.value.analog ?? []).map((q) => q.label ?? "آنالوگ ${viewModel.device.value.analog?.indexOf(q)}"),
    //   ...(viewModel.device.value.temps ?? []).map((e) => "دماسنج ${viewModel.device.value.temps?.indexOf(e)}"),
    // ]);

    // print(input);
    List output = [];

    relay.forEachIndexed((i, e) => output.add({'label': e, 'icon': Icons.toggle_on, 'type': 'output', 'value': 0, 'index': i}));
    pwm.forEachIndexed((i, e) => output.add({'label': e, 'icon': Icons.waves, 'type': 'pwm', 'value': 0.0, 'index': i}));
    // print(output);

    filterInput(Map<String, dynamic> input) {
      switch (input['label']) {}
    }

    return PopScope(
      onPopInvokedWithResult: (_, r) {
        viewModel.inputVariable.value = {};
        viewModel.outputVariable.value = {};
        viewModel.scenarioThresholdController.clear();
      },
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: white,
          centerTitle: true,
          toolbarHeight: 60,
          title: TitleText(
            title: "طرح یک سناریو",
            color: dark_black,
            size: 20,
            weight: FontWeight.w800,
          ),
        ),
        body: ListView(children: [
          Container(
            height: MediaQuery.of(context).size.height - 100,
            padding: const EdgeInsets.only(top: 8, right: 16, left: 16, bottom: 24),
            width: double.infinity,
            child: Obx(
              () => Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(children: [
                        buildInfo(text: "ایجاد یک سناریو با شرط دلخواه"),

                        const SizedBox(
                          height: 8,
                        ),

                        /// input type
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          textDirection: TextDirection.rtl,
                          children: types.entries.map((e) {
                            return InkWell(
                              onTap: () {
                                viewModel.inputVariable.value = {'type': e.key};
                                filterInputType(e.key);
                                // print("input =>$input");
                              },
                              child: Container(
                                padding: EdgeInsets.all(6),
                                decoration: BoxDecoration(
                                    color: viewModel.inputVariable['type'] == e.key ? black : white,
                                    border: Border.all(
                                      color: gradienr_4,
                                    ),
                                    borderRadius: BorderRadius.circular(8)),
                                child: Text(
                                  e.value,
                                  style: TextStyle(
                                    color: viewModel.inputVariable['type'] == e.key ? white : black,
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                        const SizedBox(
                          height: 12,
                        ),
                        const Divider(
                          color: base,
                          thickness: 1,
                        ),
                        if(viewModel.inputVariable['type']!=null)

                        Text("اگر"),

                        if(viewModel.inputVariable['type']!=null)
                        /// input
                        SizedBox(
                          width: 120,
                          child: DropdownButtonFormField<dynamic>(
                            decoration: InputDecoration(
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                isDense: true),
                            items: input.map((e) {
                              return DropdownMenuItem<dynamic>(
                                value: e['label'],
                                child: Text(e['label']),
                                onTap: () {
                                  viewModel.inputVariable.value = {...e};
                                  // print("start =>$e");
                                  filterInput(e);
                                },
                              );
                            }).toList(),
                            onChanged: (value) {},
                            value: viewModel.inputVariable['label'],
                          ),
                        ),
                        // Wrap(
                        //   spacing: 8,
                        //   runSpacing: 8,
                        //   textDirection: TextDirection.rtl,
                        //   children: input.map((e) {
                        //     return InkWell(
                        //       onTap: () {
                        //         viewModel.inputVariable.value = {...e};
                        //         // print("start =>$e");
                        //         filterInput(e);
                        //       },
                        //       child: Container(
                        //         decoration: BoxDecoration(
                        //             color: viewModel.inputVariable['label'] == e['label'] ? black : white,
                        //             border: Border.all(
                        //               color: gradienr_4,
                        //             ),
                        //             borderRadius: BorderRadius.circular(8)),
                        //         child: Row(
                        //           mainAxisSize: MainAxisSize.min,
                        //           children: [
                        //             Padding(
                        //               padding: const EdgeInsets.all(6.0),
                        //               child: Text(
                        //                 e['label'],
                        //                 style: TextStyle(
                        //                   color: viewModel.inputVariable['label'] == e['label'] ? white : black,
                        //                 ),
                        //               ),
                        //             ),
                        //             Flexible(
                        //               child: Container(
                        //                 decoration: const BoxDecoration(
                        //                     color: black, borderRadius: BorderRadius.only(topRight: Radius.circular(6), bottomRight: Radius.circular(6))),
                        //                 padding: const EdgeInsets.all(6),
                        //                 child: Text(
                        //                   "${e['index'] + 1}",
                        //                   style: const TextStyle(
                        //                     color: white,
                        //                   ),
                        //                 ),
                        //               ),
                        //             ),
                        //           ],
                        //         ),
                        //       ),
                        //     );
                        //   }).toList(),
                        // ),
                        const SizedBox(
                          height: 12,
                        ),
                        if(viewModel.inputVariable['label']!=null)

                        separator(),
                        (viewModel.inputVariable['type'] == ConditionType.output.name && viewModel.inputVariable['label'] != null)
                            ?

                            /// condition type
                            Wrap(
                                spacing: 8,
                                runSpacing: 8,
                                textDirection: TextDirection.rtl,
                                children: InputType.values.map((e) {
                                  return InkWell(
                                    onTap: () {
                                      viewModel.inputType.value = e;
                                      if (viewModel.inputType.value == InputType.high) {
                                        viewModel.inputVariable['threshold'] = 1.0;
                                      } else {
                                        viewModel.inputVariable['threshold'] = 0.0;
                                      }
                                      // print("input =>$e");
                                    },
                                    child: Container(
                                      padding: EdgeInsets.all(6),
                                      decoration: BoxDecoration(
                                          color: viewModel.inputVariable['threshold'] == (e == InputType.high ? 1 : 0) ? black : white,
                                          border: Border.all(
                                            color: gradienr_4,
                                          ),
                                          borderRadius: BorderRadius.circular(8)),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text(
                                            e == InputType.high ? "روشن" : "خاموش",
                                            style: TextStyle(
                                              color: viewModel.inputVariable['threshold'] == (e == InputType.high ? 1 : 0) ? white : black,
                                            ),
                                          ),
                                          Icon(e == InputType.high ? Icons.power : Icons.power_off,
                                              color: viewModel.inputVariable['threshold'] == (e == InputType.high ? 1 : 0) ? white : black),

                                        ],
                                      ),
                                    ),
                                  );
                                }).toList(),
                              )
                            : (viewModel.inputVariable['type'] == ConditionType.digital.name && viewModel.inputVariable['label'] != null)
                                ?

                                /// condition type
                                Wrap(
                                    spacing: 8,
                                    runSpacing: 8,
                                    textDirection: TextDirection.rtl,
                                    children: InputType.values.map((e) {
                                      return InkWell(
                                        onTap: () {
                                          viewModel.inputType.value = e;
                                          if (viewModel.inputType.value == InputType.high) {
                                            viewModel.inputVariable['threshold'] = 0.0;
                                          } else {
                                            viewModel.inputVariable['threshold'] = 1.0;
                                          }
                                          // print("input =>$e");
                                        },
                                        child: Container(
                                          padding: EdgeInsets.all(6),
                                          decoration: BoxDecoration(
                                              color: viewModel.inputVariable['threshold'] == (e == InputType.low ? 1 : 0) ? black : white,
                                              border: Border.all(
                                                color: gradienr_4,
                                              ),
                                              borderRadius: BorderRadius.circular(8)),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Text(
                                                e == InputType.high ? "روشن" : "خاموش",
                                                style: TextStyle(
                                                  color: viewModel.inputVariable['threshold'] == (e == InputType.low ? 1 : 0) ? white : black,
                                                ),
                                              ),
                                              Icon(e == InputType.high ? Icons.power : Icons.power_off,
                                                  color: viewModel.inputVariable['threshold'] == (e == InputType.low ? 1 : 0) ? white : black),
                                            ],
                                          ),
                                        ),
                                      );
                                    }).toList(),
                                  )
                                : (viewModel.inputVariable['label'] != null && viewModel.inputVariable['type'] == ConditionType.temp.name ||
                                        viewModel.inputVariable['type'] == ConditionType.analog.name)
                                    ?

                                    /// condition type
                                    Wrap(
                                        spacing: 8,
                                        runSpacing: 8,
                                        textDirection: TextDirection.rtl,
                                        children: Conditions.values.map((e) {
                                          return InkWell(
                                            onTap: () {
                                              viewModel.condition.value = e;
                                              // print("input =>$e");
                                            },
                                            child: Container(
                                              padding: EdgeInsets.all(6),
                                              decoration: BoxDecoration(
                                                  color: viewModel.condition.value == e ? black : white,
                                                  border: Border.all(
                                                    color: gradienr_4,
                                                  ),
                                                  borderRadius: BorderRadius.circular(8)),
                                              child: Text(
                                                e == Conditions.gte ? "بیشتر از" : "کمتر از",
                                                style: TextStyle(
                                                  color: viewModel.condition.value == e ? white : black,
                                                ),
                                              ),
                                            ),
                                          );
                                        }).toList(),
                                      )
                                    : const SizedBox(),

                        if (viewModel.inputVariable['type'] == ConditionType.analog.name && viewModel.inputVariable['label'] != null)
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 24.0, horizontal: 24),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  '% ${(viewModel.inputVariable['threshold'] ?? 0.0).toInt()}',
                                  style: TextStyle(fontSize: 20),
                                ),
                                Expanded(
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      Icon(Icons.signal_cellular_alt_1_bar_outlined),
                                      Slider(
                                        min: 0,
                                        max: 100,
                                        divisions: 100,
                                        activeColor: black,
                                        label: (viewModel.inputVariable['threshold'] ?? 0.0).toInt().toString(),
                                        value: viewModel.inputVariable['threshold'] ?? 0.0,
                                        onChanged: (double value) {
                                          viewModel.inputVariable['threshold'] = double.parse(value.toStringAsFixed(2));
                                        if(kDebugMode)  print(viewModel.inputVariable['threshold']);
                                        },
                                      ),
                                      Icon(Icons.signal_cellular_alt),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        if (viewModel.inputVariable['type'] == ConditionType.temp.name && viewModel.inputVariable['label'] != null)
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 24.0, horizontal: 16),
                            child: SizedBox(
                              child: Directionality(
                                textDirection: TextDirection.rtl,
                                child: TextFormField(
                                  textDirection: TextDirection.ltr,
                                  textAlign: TextAlign.center,
                                  controller: viewModel.scenarioThresholdController,
                                  inputFormatters: <TextInputFormatter>[FilteringTextInputFormatter.allow(RegExp(r'^(\d+)?\.?\d{0,2}'))],
                                  onChanged: (v) {
                                    viewModel.inputVariable['threshold'] = double.tryParse(v)?.toStringAsFixed(1);
                                  },
                                  decoration: InputDecoration(
                                    alignLabelWithHint: true,
                                    label: Text("آستانه دما"),
                                    border: OutlineInputBorder(borderSide: BorderSide(color: grey), borderRadius: BorderRadius.circular(12)),
                                  ),
                                  keyboardType: TextInputType.number,
                                ),
                              ),
                            ),
                          ),
                        const SizedBox(
                          height: 12,
                        ),

                        ///////////////////////////////////////////////////// THEN
                        if (viewModel.inputVariable['type'] == 'output' &&
                            viewModel.inputVariable['label'] != null &&
                            viewModel.inputVariable['threshold'] != null)
                          Column(
                            children: [
                              separator(),
                              SizedBox(
                                width: 120,
                                child: DropdownButtonFormField<dynamic>(
                                  decoration: InputDecoration(
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      isDense: true),
                                  items: output.where((r) => r['type'] == 'output' && r['label'] != viewModel.inputVariable['label']).map((e) {
                                    return DropdownMenuItem<dynamic>(
                                      value: e['label'],
                                      child: Text(e['label']),
                                      onTap: () {
                                        viewModel.outputVariable.value = output.firstWhere((i) => e['label'] == i['label']!);

                                      if(kDebugMode)  print("output =>$e");
                                      },
                                    );
                                  }).toList(),
                                  onChanged: (value) {},
                                  value: viewModel.outputVariable['label'],
                                ),
                              ),
                              // Wrap(
                              //   spacing: 8,
                              //   runSpacing: 8,
                              //   textDirection: TextDirection.rtl,
                              //   children: output.where((r) => r['type'] == 'output' && r['label'] != viewModel.inputVariable['label']).map((e) {
                              //     return InkWell(
                              //       onTap: () {
                              //         viewModel.outputVariable.value = output.firstWhere((i) => e['label'] == i['label']!);
                              //
                              //       if(kDebugMode)  print("output =>$e");
                              //       },
                              //       child: Container(
                              //         padding: EdgeInsets.all(6),
                              //         decoration: BoxDecoration(
                              //             color: viewModel.outputVariable == e ? black : white,
                              //             border: Border.all(
                              //               color: gradienr_4,
                              //             ),
                              //             borderRadius: BorderRadius.circular(8)),
                              //         child: Text(
                              //           e['label'],
                              //           style: TextStyle(
                              //             color: viewModel.outputVariable == e ? white : black,
                              //           ),
                              //         ),
                              //       ),
                              //     );
                              //   }).toList(),
                              // ),
                            ],
                          )
                        else if (viewModel.inputVariable['type'] == 'digital' &&
                            viewModel.inputVariable['label'] != null &&
                            viewModel.inputVariable['threshold'] != null)
                          Column(
                            children: [
                              separator(),
                              SizedBox(
                                width: 120,
                                child: DropdownButtonFormField<dynamic>(
                                  decoration: InputDecoration(
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      isDense: true),
                                  items: output.map((e) {
                                    return DropdownMenuItem<dynamic>(
                                      value: e['label'],
                                      child: Text(e['label']),
                                      onTap: () {
                                        viewModel.outputVariable.value = output.firstWhere((i) => e['label'] == i['label']!);

                                      if(kDebugMode)  print("output =>$e");
                                      },
                                    );
                                  }).toList(),
                                  onChanged: (value) {},
                                  value: viewModel.outputVariable['label'],
                                ),
                              ),
                              // Wrap(
                              //   spacing: 8,
                              //   runSpacing: 8,
                              //   textDirection: TextDirection.rtl,
                              //   children: output.map((e) {
                              //     return InkWell(
                              //       onTap: () {
                              //         viewModel.outputVariable.value = output.firstWhere((i) => e['label'] == i['label']!);
                              //
                              //       if(kDebugMode)  print("output =>$e");
                              //       },
                              //       child: Container(
                              //         padding: const EdgeInsets.only(left: 6),
                              //         decoration: BoxDecoration(
                              //             color: viewModel.outputVariable == e ? black : white,
                              //             border: Border.all(
                              //               color: gradienr_4,
                              //             ),
                              //             borderRadius: BorderRadius.circular(8)),
                              //         child: Row(
                              //           mainAxisSize: MainAxisSize.min,
                              //           children: [
                              //             Padding(
                              //               padding: const EdgeInsets.only(right: 6.0),
                              //               child: Text(
                              //                 e['label'],
                              //                 style: TextStyle(
                              //                   color: viewModel.outputVariable == e ? white : black,
                              //                 ),
                              //               ),
                              //             ),
                              //             Flexible(
                              //               child: Container(
                              //                 decoration: const BoxDecoration(
                              //                     color: black, borderRadius: BorderRadius.only(topRight: Radius.circular(6), bottomRight: Radius.circular(6))),
                              //                 padding: const EdgeInsets.all(6),
                              //                 child: Text(
                              //                   "${e['index'] + 1}",
                              //                   style: const TextStyle(
                              //                     color: white,
                              //                   ),
                              //                 ),
                              //               ),
                              //             ),
                              //           ],
                              //         ),
                              //       ),
                              //     );
                              //   }).toList(),
                              // ),
                            ],
                          )
                        else if ((viewModel.inputVariable['type'] == 'temp' || viewModel.inputVariable['type'] == 'analog') &&
                            viewModel.inputVariable['label'] != null &&
                            viewModel.inputVariable['threshold'] != null)
                          Column(
                            children: [
                              separator(),
                              Wrap(
                                spacing: 8,
                                runSpacing: 8,
                                textDirection: TextDirection.rtl,
                                children: output.map((e) {
                                  return InkWell(
                                    onTap: () {
                                      viewModel.outputVariable.value = output.firstWhere((i) => e['label'] == i['label']!);

                                      // print("output =>$e");
                                    },
                                    child: Container(
                                      padding: EdgeInsets.all(6),
                                      decoration: BoxDecoration(
                                          color: viewModel.outputVariable == e ? black : white,
                                          border: Border.all(
                                            color: gradienr_4,
                                          ),
                                          borderRadius: BorderRadius.circular(8)),
                                      child:  Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text(
                                            e['label'],
                                            style: TextStyle(
                                              color: viewModel.outputVariable == e   ? white : black ,
                                            ),
                                          ),

                                        ],
                                      ),
                                    ),
                                  );
                                }).toList(),
                              ),
                            ],
                          ),
                        const SizedBox(
                          height: 12,
                        ),

                        if ((viewModel.inputVariable['type'] == 'digital' ||
                                viewModel.inputVariable['type'] == 'temp' ||
                                viewModel.inputVariable['type'] == 'analog') &&
                            viewModel.inputVariable['threshold'] != null &&
                            viewModel.outputVariable['type'] == 'output')
                          Column(
                            children: [
                              separator(),
                              Wrap(
                                spacing: 8,
                                runSpacing: 8,
                                textDirection: TextDirection.rtl,
                                children: InputType.values.map((e) {
                                  return InkWell(
                                    onTap: () {
                                    if(kDebugMode)  print(e);
                                      viewModel.outputVariable['value'] = e == InputType.high ? "1" : "0";
                                      // print("out :${viewModel.outputVariable['value']}");
                                    },
                                    child: Container(
                                      padding: EdgeInsets.all(6),
                                      decoration: BoxDecoration(
                                          color: viewModel.outputVariable['value'] == (e == InputType.high ? "1" : "0") ? black : white,
                                          border: Border.all(
                                            color: gradienr_4,
                                          ),
                                          borderRadius: BorderRadius.circular(8)),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text(
                                            e == InputType.high ? "روشن" : "خاموش",
                                            style: TextStyle(
                                              color: viewModel.outputVariable['value'] == (e == InputType.high ? "1" : "0") ? white : black,
                                            ),
                                          ),
                                          Icon(e == InputType.high ? Icons.power : Icons.power_off,
                                              color: viewModel.outputVariable['value'] == (e == InputType.high ? "1" : "0") ? white : black),
                                        ],
                                      ),
                                    ),
                                  );
                                }).toList(),
                              ),
                            ],
                          ),
                        if (viewModel.outputVariable['type'] == 'pwm')
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 24.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Icon(Icons.signal_cellular_alt_1_bar_outlined),
                                    Slider(
                                      min: 0,
                                      max: 100,
                                      divisions: 100,
                                      activeColor: black,
                                      label: viewModel.outputVariable['value'].toInt().toString(),
                                      value: viewModel.outputVariable['value'] ?? 0.0,
                                      onChanged: (double value) {
                                      if(kDebugMode)  print(value);
                                        viewModel.outputVariable['value'] = value;
                                      },
                                    ),
                                    Icon(Icons.signal_cellular_alt),
                                  ],
                                ),
                                Text('% ${viewModel.outputVariable['value'].toInt()} برابر با'),
                              ],
                            ),
                          ),

                        if (viewModel.inputVariable['type'] == ConditionType.output.name && viewModel.inputVariable['threshold'] != null)
                          Container(
                            padding: EdgeInsets.all(6),
                            decoration: BoxDecoration(
                                color: black ,
                                border: Border.all(
                                  color: gradienr_4,
                                ),
                                borderRadius: BorderRadius.circular(8)),
                            child: const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                 "روشن",
                                  style: TextStyle(
                                    color:  white,
                                  ),
                                ),
                                Icon( Icons.power ,
                                    color:  white),
                              ],
                            ),
                          ),
                        if (viewModel.outputVariable['type'] == ConditionType.digital.name && viewModel.inputVariable['threshold'] != null)
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 24.0),
                            child: Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              textDirection: TextDirection.rtl,
                              children: OutputType.values.map((e) {
                                return InkWell(
                                  onTap: () {
                                  if(kDebugMode)  print(e);
                                    viewModel.outputType.value = e;
                                    viewModel.outputVariable['oType'] = e == OutputType.instant
                                        ? "0"
                                        : e == OutputType.delay
                                            ? "1"
                                            : "3";
                                  if(kDebugMode)  print(viewModel.outputVariable['oType']);
                                  },
                                  child: Container(
                                    padding: EdgeInsets.all(6),
                                    decoration: BoxDecoration(
                                        color: viewModel.outputType.value == e ? black : white,
                                        border: Border.all(
                                          color: gradienr_4,
                                        ),
                                        borderRadius: BorderRadius.circular(8)),
                                    child: Text(
                                      e == OutputType.instant
                                          ? "لحظه"
                                          : e == OutputType.delay
                                              ? "تاخیر(3)"
                                              : "ثابت",
                                      style: TextStyle(
                                        color: viewModel.outputType.value == (e) ? white : black,
                                      ),
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                          ),
                        if (viewModel.inputVariable['label'] != null &&
                            viewModel.inputVariable['threshold'] != null &&
                            viewModel.inputVariable['type'] != 'output')
                          Column(
                            children: [
                              const SizedBox(
                                height: 16,
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Text(
                                    "بدون اعلان",
                                    style: TextStyle(
                                      color: black,
                                    ),
                                  ),
                                  Radio.adaptive(
                                    visualDensity: VisualDensity.compact,
                                    value: NoticeType.off,
                                    onChanged: (c) {
                                      viewModel.noticeType.value = c as NoticeType;
                                    },
                                    groupValue: viewModel.noticeType.value,
                                  ),
                                ],
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Text(
                                    "ارسال پیامک به مدیر",
                                    style: TextStyle(
                                      color: black,
                                    ),
                                  ),
                                  Radio.adaptive(
                                    visualDensity: VisualDensity.compact,
                                    value: NoticeType.sms,
                                    onChanged: (c) {
                                      viewModel.noticeType.value = c as NoticeType;
                                    },
                                    groupValue: viewModel.noticeType.value,
                                  ),
                                ],
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Text(
                                    "تماس با مدیر",
                                    style: TextStyle(
                                      color: black,
                                    ),
                                  ),
                                  Radio.adaptive(
                                    visualDensity: VisualDensity.compact,
                                    value: NoticeType.call,
                                    onChanged: (c) {
                                      viewModel.noticeType.value = c as NoticeType;
                                    },
                                    groupValue: viewModel.noticeType.value,
                                  ),
                                ],
                              ),
                            ],
                          ),

                        // buildInfo(
                        //   text: "حالت دزدگیر: با تحریک ورودی، پیامک و تماس با شماره مدیر برقرار خواهد شد ",
                        //   icon: Icons.security,
                        // ),
                      ]),
                    ),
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
                            viewModel.setScenario(viewModel.device.value.scenario?.length ?? 0);
                          },
                        ),
                        BottomButton(
                          padding: 0,
                          minWidth: 170,
                          bgColor: base,
                          txtColor: grey,
                          title: "انصراف",
                          onPressed: () {
                            viewModel.inputVariable.value = {};
                            viewModel.outputVariable.value = {};
                            Get.back();
                          },
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
        ]),
      ),
    );
  }

  Widget separator() {
    return const Icon(
      Icons.keyboard_arrow_down_rounded,
      color: grey,
    );
  }
}

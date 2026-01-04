import 'dart:typed_data';

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gsm_relay/screens/home/home_viewmodel.dart';

import '../../data/constants/constants.dart';

class History extends StatelessWidget {
  History({required this.viewModel, super.key});
  HomeViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 4),
        Obx(() => Container(
            decoration: BoxDecoration(color: white, borderRadius: BorderRadius.circular(24)),
            alignment: Alignment.center,
            height: 32,
            width: MediaQuery.of(context).size.width * .8,
            child: Row(
              textDirection: TextDirection.rtl,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: viewModel.historyTypes
                  .map((e) => InkWell(
                        onTap: () {
                          viewModel.setHistoryType(e.keys.first);
                        },
                        child: Container(
                            margin: const EdgeInsets.symmetric(horizontal: 2.0, vertical: 2),
                            width: 90,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                                color: viewModel.selectedHistoryType.value == e.keys.first ? button_1 :white,
                                boxShadow: viewModel.selectedHistoryType.value == e.keys.first
                                    ? const [BoxShadow(color: gradienr_1, blurRadius: 4, spreadRadius: 0.5)]
                                    : [],

                                // border:
                                // viewModel.selectedHistoryType.value == e.keys.first ?
                                // Border(bottom: BorderSide(color: sharp,width: 2)) : null,
                                borderRadius: BorderRadius.circular(24)),
                            child: Text(
                              e.values.first,
                              style: TextStyle(color: viewModel.selectedHistoryType.value == e.keys.first ? base : grey),
                            )),
                      ))
                  .toList(),
            ))),
        // const Divider(height: 0.5,color: button_3),
        const SizedBox(
          height: 8,
        ),
        Obx(
          () => Container(
            decoration: BoxDecoration(color: white, borderRadius: BorderRadius.circular(24)),
            alignment: Alignment.center,
            height: 32,
            width: MediaQuery.of(context).size.width * .95,
            child: Row(
              textDirection: TextDirection.rtl,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: viewModel.historyPeriods
                  .map((e) => InkWell(
                onTap: () {
                  viewModel.prepareDate(e.keys.first);
                },
                child: Container(
                    width: 90,
                    margin: const EdgeInsets.symmetric(horizontal: 2.0, vertical: 2),

                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                        boxShadow: viewModel.selectedHistory.value == e.keys.first
                            ? const [BoxShadow(color: gradienr_1, blurRadius: 4, spreadRadius: 0.5)]
                            : [],
                        color: viewModel.selectedHistory.value == e.keys.first ? button_1 : white2,
                        // border: viewModel.selectedHistory.value == e.keys.first ? Border(bottom: BorderSide(color: sharp, width: 2)) : null,
                        borderRadius: BorderRadius.circular(24)),
                    child: Text(
                      e.values.first,
                      style: TextStyle(color: viewModel.selectedHistory.value == e.keys.first ? base : grey),
                    )),
              ))
                  .toList(),
            ),
          ),
        ),
        // Divider(height: 0.5, color: button_3),
  const SizedBox(height: 16,),
        GetBuilder(
          init: HomeViewModel(),
          builder: (v) => viewModel.lineBarData.isEmpty
              ? const Center(
                  child: SizedBox(
                      height: 440,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.bar_chart,
                            size: 128,
                            color: button_3,
                          ),
                          Text("اطلاعاتی وجود ندارد"),
                        ],
                      )),
                )
              : SizedBox(
                  height: 460,
                  child: LineChart(viewModel.lineChartData,

                  ),
                ),
        ),
      ],
    );
  }
}

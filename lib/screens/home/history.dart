import 'dart:typed_data';

import 'package:eghame/screens/home/home.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../data/constants/constants.dart';
import '../../utils/widgets/appbar.dart';
import '../../utils/widgets/row_detail.dart';
import '../../utils/widgets/text_styles.dart';
import 'home_viewmodel.dart';

class History extends StatelessWidget {
  History({required this.viewModel, super.key});
  HomeViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height ,

      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            height: 110,
            decoration: BoxDecoration(color: org1),
            child: Stack(alignment: Alignment(0.0, -0.3),
              children: [
                Opacity(
                  opacity : 0.15,
                  child: Image.asset("asset/img/bg3.webp",width: 800,fit: BoxFit.cover,
                    alignment: Alignment(0, .14),

                  ),
                ),

                Text(
                  "تراکنش ها",
                  style: titleStyle.copyWith(fontSize: 24, color: Colors.white),
                ),

              ],
            ),

          ),

          Positioned(
            top: 80,
            left: 0,
            right: 0,
            child: Stack(
              clipBehavior: Clip.none,

              children: [
                Obx(
                      () => Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: white,
                    ),
                    clipBehavior: Clip.antiAlias,
                    margin: EdgeInsets.symmetric(horizontal: 8),
                    padding: EdgeInsets.symmetric(horizontal: 8),
                    child: viewModel.campaigns.isNotEmpty
                        ? Container(
                        alignment: Alignment.center,
                        height: MediaQuery.of(context).size.height * .4,
                        margin: EdgeInsets.symmetric(horizontal: 8),
                        child: Row(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "هیچ تراکنشی وجود ندارد",
                              style: descStyle.copyWith(color: grey),textAlign: TextAlign.center,
                            ),
                          ],
                        ))
                        : SizedBox(
                      height: MediaQuery.of(context).size.height -110,

                          child: ListView(
                            padding: const EdgeInsets.only(bottom: 64),
                                                shrinkWrap: true,
                                                children: [],
                                              ),
                        ),
                  ),
                ),
                Positioned(
                  top: -4,
                  right: 36,
                  child: Container(
                    height: 8,
                    width: 68,
                    alignment: Alignment.topCenter,
                    decoration: BoxDecoration(color: org2, borderRadius: BorderRadius.circular(8)),
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}

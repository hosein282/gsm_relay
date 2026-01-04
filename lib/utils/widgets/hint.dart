import 'dart:async';

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gsm_relay/utils/widgets/extensions.dart';
import 'package:gsm_relay/utils/widgets/font_family.dart';
import 'package:gsm_relay/utils/widgets/snack_bar.dart';

import '../../data/constants/constants.dart';

class Hint extends StatelessWidget {
  Hint({required this.hint, this.onTap, this.parentKey, this.iconColor, super.key});

  String hint;
  Function()? onTap;
  GlobalKey? parentKey;

  Color? iconColor;
  RxBool showHint = false.obs;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap ??
          () {
            // print(parentKey?.globalPaintBounds??"");
            var w = MediaQuery.of(context).size.width;
            var h = MediaQuery.of(context).size.height;
            double x = (parentKey?.globalPaintBounds?.left ?? 0) / w;
            double y = ((parentKey?.globalPaintBounds?.top ?? 0) / h);
            if (y > 0.3) {
              y += y * 0.24;
            } else {
              y += y * 0.08;
            }
            // print("height :${MediaQuery.of(context).size.height}");
            // print("left :${(parentKey?.globalPaintBounds?.left??0)}");
            // print("top :${(parentKey?.globalPaintBounds?.top??0)}");
            // print("x :${x}");
            // print("y :${y}");

            showAdaptiveDialog(
                context: Get.context!,
                builder: (BuildContext context) {
                  return AlertDialog.adaptive(
                    title: Text(
                      "راهنما",
                      textDirection: TextDirection.rtl,
                      textAlign: TextAlign.center,
                    ),

                    titleTextStyle: TextStyle(fontFamily: MyFont.bold, fontSize: 14, color: black),
                    elevation: 0,
                    backgroundColor: white,
                    shadowColor: Colors.transparent,
                    alignment: FractionalOffset(x, y),

                    content: Wrap(
                      textDirection: TextDirection.rtl,
                      direction: Axis.horizontal,
                      alignment: WrapAlignment.center,
                      children: [
                        Text(
                          hint,
                          style: TextStyle(height: 1.8, fontSize: 12, fontFamily: MyFont.regular, color: grey),
                          textDirection: TextDirection.rtl,
                        ),
                      ],
                    ),
                    // const Padding(
                    //   padding: EdgeInsets.only(bottom: 8.0),
                    //   child: Icon(Icons.info_outline_rounded,color: gr2,size: 18,),
                    // ),
                  );
                },
                useSafeArea: true,
                barrierDismissible: true);
            // CustomSnackBar(status: SnackStatus.hint,text: hint);
            showHint.value = true;
            // Timer(const Duration(seconds: 3), () {
            //   showHint.value = false;
            //
            // if(kDebugMode)  print("Timer finished!");
            // });
          },
      child: Padding(
        padding: const EdgeInsets.only(right: 8.0),
        child: Icon(
          Icons.info,
          color: iconColor ?? gradienr_1,
          size: 20,
        ),
      ),
    );
  }
}

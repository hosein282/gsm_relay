import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../data/constants/constants.dart';

typedef MyCallBack();

class CustomDialog {
  String title;
  dynamic subTitle;
  String? pText;
  String? cText;
  bool isDismissible;
  double height;
  double width;
  bool isLoading;
  Color? pColor;

  final MyCallBack proceedCallBack;
  final MyCallBack? cancelCallBack;

  CustomDialog(
      {required this.title,
        required this.subTitle,
        this.pText,
        this.isLoading = false,
        this.cText,
        this.height = 180,
        this.width = 300,
        this.pColor,
        this.isDismissible = true,
        this.cancelCallBack,
        required this.proceedCallBack});

  Future<bool> onWillPop() async {
    print(subTitle.runtimeType);
    await Get.defaultDialog<bool>(

      barrierDismissible: isDismissible,
      contentPadding: EdgeInsets.zero,
      title: "",
      onWillPop: () async {
        if(isDismissible){
          return true;
        }
        return false;
      },
      backgroundColor: Colors.transparent,
      content: Container(
        padding: EdgeInsets.symmetric(horizontal:8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color:base,
        ),
        height: height,
        width: width,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              flex: 2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(
                    height: 14,
                  ),
                  Text(
                    title,
                    style: const TextStyle(
                        color: button_2,
                        fontWeight: FontWeight.w700,
                        fontSize: 16.0),
                    textDirection:TextDirection.rtl ,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(
                    height: 8,
                  ),
                  if(subTitle.runtimeType == Column)
                    subTitle
                  else if(subTitle.runtimeType == String)
                  Text(
                    subTitle,
                    style: TextStyle(
                        color: dark_black,
                        fontWeight: FontWeight.w700,
                        height: 1.8,
                        fontSize: 14.0),
                    textAlign: TextAlign.center,
                    textDirection:  TextDirection.rtl ,
                  ),
                  SizedBox(
                    height: 16,
                  ),
                ],
              ),
            ),
            Expanded(
              flex: 1,
              child: Row(
                textDirection: TextDirection.rtl,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (cText != null)
                    Expanded(
                        child: InkWell(
                          onTap: cancelCallBack,
                          child: Container(
                            height: 56,

                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                                border: Border(
                                  top: BorderSide(width: .5, color: dark_black),
                                  left: Get.locale?.languageCode == 'fa'
                                      ? BorderSide.none
                                      : BorderSide(width: .5, color: dark_black),
                                  right: Get.locale?.languageCode == 'fa'
                                      ? BorderSide(width: .5, color: dark_black)
                                      : BorderSide.none,
                                )),
                            child: Text(
                              cText ?? "خیر" ,
                              style: const TextStyle(
                                  color: black,
                                  fontWeight: FontWeight.w700,
                                  fontStyle: FontStyle.normal,
                                  fontSize: 14.0),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        )),
                  Expanded(
                      child: InkWell(
                        onTap: proceedCallBack,
                        child: Container(
                          height: 56,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                              border: Border(
                                top: BorderSide(width: .5, color: dark_black),
                              )),
                          child:
                               Text(
                            pText ?? "بله",
                            style: TextStyle(
                                color: pColor?? primary,
                                fontWeight: FontWeight.w700,
                                fontStyle: FontStyle.normal,
                                fontSize: 14.0),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      )),
                ],
              ),
            )
          ],
        ),
      ),
    ) ??
        false;
    return false;
  }
}

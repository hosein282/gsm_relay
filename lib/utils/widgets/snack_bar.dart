import 'dart:async';
// import 'dart:ffi';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../data/constants/constants.dart';
import '../../main.dart';
import 'font_family.dart';

enum SnackStatus { success, warning, error, message, hint }

enum WifiSearchState { searching, connecting, connected, found }

class CustomSnackBar {
  SnackStatus status;
  String mText = '';
  int mDTime = 2;
  double lineHeight = 2;
  String actionButton = "";
  final VoidCallback? callback;
  Rx<SmsState>? state;

  CustomSnackBar({required this.status, String text = '', this.state, int durationtime = 4, String warningTextButton = '', this.callback}) {
    mText = text;
    mDTime = durationtime;
    actionButton = warningTextButton;
    GetSnackBar();
  }

  /// Success
  GetSnackBar() {
    switch (status) {
      case SnackStatus.success:
        {
          Get.snackbar(
            borderRadius: 32,
            '',
            '',
            // icon: Icon(Icons.person, color: Colors.white),
            snackPosition: SnackPosition.TOP,
            dismissDirection: DismissDirection.horizontal,
            isDismissible: true,
            backgroundColor: Colors.green,
            titleText: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.end,
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 265,
                  child: Text(
                    mText,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.right,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      height: lineHeight,
                    ),
                    textDirection: TextDirection.rtl,
                  ),
                ),
                SizedBox(
                  width: 4,
                ),
                Icon(Icons.check_circle_outline, size: 22, color: Colors.white)
              ],
            ),
            messageText: SizedBox(),
            animationDuration: Duration(seconds: 1),
            duration: Duration(seconds: mDTime),
            margin: EdgeInsets.only(bottom: 16, left: 16, right: 16),
            padding: EdgeInsets.symmetric(vertical: 10, horizontal: 16),
          );
        }
        break;

      /// Warning
      case SnackStatus.warning:
        {
          Get.snackbar(
            '',
            '',
            borderRadius: 32,

            // icon: Icon(Icons.person, color: Colors.white),
            messageText: SizedBox(),
            animationDuration: Duration(seconds: 1),
            duration: mDTime == 0 ? null : Duration(seconds: mDTime),
            // margin: EdgeInsets.only(bottom: 16, left: 16, right: 16),
            // padding: EdgeInsets.symmetric(vertical: 10, horizontal: 16),
            snackPosition: SnackPosition.TOP,
            isDismissible: true,
            backgroundColor: Colors.orange,
            titleText:

                /// with Button
                actionButton.isNotEmpty
                    ? Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              TextButton(
                                  onPressed: callback,
                                  child: Text(
                                    actionButton,
                                    textAlign: TextAlign.right,
                                    style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold),
                                    textDirection: TextDirection.rtl,
                                  )),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Container(
                                width: 180,
                                child: Text(
                                  mText,
                                  maxLines: 2,
                                  textAlign: TextAlign.right,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    color: white,
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                    height: lineHeight,
                                  ),
                                  textDirection: TextDirection.rtl,
                                ),
                              ),
                              SizedBox(
                                width: 2,
                              ),
                              Icon(
                                Icons.error_outline,
                                color: white,
                                size: 24,
                              ),
                            ],
                          )
                        ],
                      )
                    :

                    /// without Button
                    Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            mText,
                            maxLines: 2,
                            textAlign: TextAlign.right,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: white,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              height: lineHeight,
                            ),
                            textDirection: TextDirection.rtl,
                          ),
                          SizedBox(
                            width: 4,
                          ),
                          Icon(
                            Icons.error_outline,
                            color: white,
                            size: 24,
                          ),
                        ],
                      ),
          );
        }
        break;
      case SnackStatus.error:
        {
          Get.snackbar('', '',
              isDismissible: true,
              borderRadius: 32,

              dismissDirection: DismissDirection.horizontal,
              snackPosition: SnackPosition.TOP,
              backgroundColor: Colors.redAccent,
              titleText: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.end,
                mainAxisSize: MainAxisSize.max,
                children: [
                  Container(
                    width: 260,
                    child: Text(
                      mText,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.right,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        height: lineHeight,
                      ),
                      textDirection: TextDirection.rtl,
                    ),
                  ),
                  const SizedBox(
                    width: 4,
                  ),
                  const Icon(
                    Icons.error_outline,
                    color: Colors.white,
                    size: 24,
                  )
                ],
              ),
              messageText: SizedBox(),
              animationDuration: Duration(milliseconds: 500),
              duration: Duration(seconds: mDTime),
              margin: EdgeInsets.only(bottom: 16, left: 16, right: 16),
              padding: EdgeInsets.symmetric(vertical: 10, horizontal: 16));
        }
        break;
      case SnackStatus.message:
        {
          RxDouble width = (smsState.value == SmsState.delivered) ? 120.0.obs : 0.0.obs;
          double min = 0;
          Timer.periodic(Duration(seconds: 1), (s) {
            width.value = ((s.tick * 340) / 100) + min;
            // print(width.value);

            if (s.tick == mDTime) {
              s.cancel();
            }
            if (width.value < 84 && ((smsState.value == SmsState.delivered))) {
              mText = "پیام توسط دستگاه دریافت شد";
              min = 85 - width.value;
              width.value = 85;
            }
            if (width.value > 95 && (smsState.value == SmsState.delivered)) {
              mText = "منتظر پاسخ دستگاه";
            }
            if ((smsState.value == SmsState.complete)) {
              width.value = 295;
              s.cancel();
              Get.back();
            }
            if (width.value > 295) {
              s.cancel();
              Get.back();
            }

            // print("after :${width.value}");
          });
          Get.snackbar(
            '',
            '',
            // icon: Icon(Icons.person, color: Colors.white),
            borderRadius: 32,

            snackPosition: SnackPosition.TOP,
            isDismissible: true,
            backgroundColor: Colors.green,
            titleText: Container(
              width: 354,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.end,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Obx(
                    () => Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Text(
                          mText,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.end,
                          style: const TextStyle(
                            color: white,
                            fontSize: 14,
                          ),
                        ),
                        Stack(
                          alignment: Alignment.centerRight,
                          children: [
                            AnimatedContainer(
                              margin: const EdgeInsets.symmetric(horizontal: 24),
                              duration: const Duration(milliseconds: 200),
                              alignment: Alignment.centerRight,
                              width: width.value,
                              height: 2,
                              color: white,
                            ),
                            SizedBox(
                              width: 340,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Icon(
                                    Icons.done_all,
                                    textDirection: TextDirection.rtl,
                                    color: white,
                                  ),
                                  SizedBox(
                                    width: 80,
                                  ),
                                  Icon(
                                    Icons.mark_email_read,
                                    textDirection: TextDirection.rtl,
                                    color: (smsState.value == SmsState.delivered || smsState.value == SmsState.complete) ? white : base,
                                  ),
                                  Icon(
                                    Icons.send_rounded,
                                    textDirection: TextDirection.rtl,
                                    color: base,
                                  )
                                ],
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
            messageText: SizedBox(),
            animationDuration: Duration(seconds: 1),
            duration: Duration(seconds: mDTime),
            margin: EdgeInsets.only(bottom: 8, left: 8, right: 8),
          );
        }
        break;
      case SnackStatus.hint:
        {
          showCupertinoDialog(
              barrierDismissible: true,

              // icon: Icon(Icons.person, color: Colors.white),
              context: Get.context!,
              builder: (BuildContext context) {
                return CupertinoAlertDialog(
                  content: Text(
                    mText,
                    maxLines: 4,
                    textAlign: TextAlign.right,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(color: sharp, fontSize: 12, fontWeight: FontWeight.bold, height: lineHeight, fontFamily: MyFont.regular),
                    textDirection: TextDirection.rtl,
                  ),
                  actions: [
                    ElevatedButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: const Text(
                          "متوجه شدم",
                          style: TextStyle(color: sharp),
                        )),
                  ],
                );
              }

              /// without Button

              );
        }
        break;
    }
  }
}

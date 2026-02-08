import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../data/constants/constants.dart';
import '../../main.dart';
import 'font_family.dart';

enum SnackStatus { success, warning, error,  hint }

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

            margin: EdgeInsets.only(bottom: 16, left: 16, right: 16,top: 16),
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
            // icon: Icon(Icons.person, color: Colors.white),
            messageText: SizedBox(),
            animationDuration: Duration(seconds: 1),
            duration: mDTime == 0 ? null : Duration(seconds: mDTime),
            margin: EdgeInsets.only(bottom: 16, left: 16, right: 16,top: 16),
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
              margin: EdgeInsets.only(bottom: 16, left: 16, right: 16,top: 16),
              padding: EdgeInsets.symmetric(vertical: 10, horizontal: 16));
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

import 'package:flutter/material.dart';
import 'package:get/get.dart';


enum SnackStatus {
  success,
  warning,
  error,
  massage,
}

class CustomSnackBar {
  SnackStatus status;
  String mText = '';
  int mDTime = 2;
  double lineHeight = 2;
  String actionButton = "";
  final VoidCallback? callback;

  CustomSnackBar(
      {required this.status,
      String text = '',
      int durationtime = 4,
      String warningTextButton = '',
      this.callback}) {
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
            '',
            '',
            // icon: Icon(Icons.person, color: Colors.white),
            snackPosition: SnackPosition.TOP,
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
//       case SnackStatus.warning:
//         {
//           Get.snackbar(
//             '',
//             '',
//             // icon: Icon(Icons.person, color: Colors.white),
//             messageText: SizedBox(),
//             animationDuration: Duration(seconds: 1),
//             duration: mDTime == 0 ? null : Duration(seconds: mDTime),
//             margin: EdgeInsets.only(bottom: 16.h, left: 16.w, right: 16.w),
//             padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 16.w),
//             snackPosition: SnackPosition.TOP,
//             isDismissible: false,
//             backgroundColor: Colors.orange,
//             titleText:
//                 /// with Button
//             actionButton.isNotEmpty?
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                  Row(
//                         children: [
//                           TextButton(
//                               onPressed: callback,
//                               child: Text(
//                                 actionButton,
//                                 textAlign: TextAlign.right,
//                                 style: TextStyle(
//                                     fontFamily: FontFamily.iranSansRegular,
//                                     color: Colors.white,
//                                     fontSize: 12.sm,
//                                     fontWeight: FontWeight.bold),
//                                 textDirection: TextDirection.rtl,
//                               )),
//                         ],
//                       )
//                     ,
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.end,
//                   children: [
//                     Container(
//                       width: 180.w,
//                       child: Text(
//                         mText,
//                         maxLines: 2,
//                         textAlign: TextAlign.right,
//                         overflow: TextOverflow.ellipsis,
//                         style: TextStyle(
//                           fontFamily: FontFamily.iranSansRegular,
//                           color: white,
//                           fontSize: 12.sm,
//                           fontWeight: FontWeight.bold,
//                           height: lineHeight,
//                         ),
//                         textDirection: TextDirection.rtl,
//                       ),
//                     ),
//                     SizedBox(
//                       width: 2.w,
//                     ),
//                     Icon(
//                       Icons.error_outline,
//                       color: white,
//                       size: 24.w,
//                     ),
//
//                   ],
//                 )
//               ],
//             ) :
//                 /// without Button
//             Row(
//               mainAxisAlignment: MainAxisAlignment.end,
//               children: [
//                 Text(
//                   mText,
//                   maxLines: 2,
//                   textAlign: TextAlign.right,
//                   overflow: TextOverflow.ellipsis,
//                   style: TextStyle(
//                     fontFamily: FontFamily.iranSansRegular,
//                     color: white,
//                     fontSize: 12.sm,
//                     fontWeight: FontWeight.bold,
//                     height: lineHeight,
//                   ),
//                   textDirection: TextDirection.rtl,
//                 ),
//                 SizedBox(
//                   width: 4.w,
//                 ),
//                 Icon(
//                   Icons.error_outline,
//                             color: white,
//                             size: 24.w,
//                           ),
//                         ],
//                       ),
//           );
//         }
//         break;
      case SnackStatus.error:
        {
          Get.snackbar('', '',
              isDismissible: false,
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
//       case SnackStatus.massage:
//         {
//           Get.snackbar(
//             '',
//             '',
//             // icon: Icon(Icons.person, color: Colors.white),
//             snackPosition: SnackPosition.TOP,
//             isDismissible: false,
//
//             backgroundColor: Colors.orange,
//             titleText: Row(
//               crossAxisAlignment: CrossAxisAlignment.center,
//               mainAxisAlignment: MainAxisAlignment.end,
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 Container(
//                   width: 270.w,
//                   color: Colors.red,
//                   child: Text(
//                     mText,
//                     maxLines: 2,
//                     overflow: TextOverflow.ellipsis,
//                     textAlign: TextAlign.end,
//                     style: TextStyle(
//                       fontFamily: FontFamily.iranSansRegular,
//                       color: white,
//                       fontSize: 14.sm,
//                       height: lineHeight,
//                     ),
//                   ),
//                 ),
//                 SizedBox(
//                   width: 5.w,
//                 ),
//                 Icon(Icons.error_outline, color: white, size: 24.w)
//               ],
//             ),
//             messageText: SizedBox(),
//             animationDuration: Duration(seconds: 1),
//             duration: Duration(seconds: mDTime),
//             margin: EdgeInsets.only(bottom: 16.h, left: 16.w, right: 16.w),
//           );
//         }
//         break;
      case SnackStatus.warning:
        // TODO: Handle this case.
      case SnackStatus.massage:
        // TODO: Handle this case.
    }
  }
}


import 'package:eghame/data/constants/constants.dart';
import 'package:eghame/utils/widgets/font_family.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pwa_install/pwa_install.dart';
import 'package:web/web.dart' as web;

import '../../data/repo/local/local_source_application_impl.dart';
import 'bottom_button.dart';

class PwaInstallSheet {
  static late LocalRepositoryApplicationImpl localRepository = Get.find(tag: "application");

  static Future<void> show(BuildContext context) async {
    final ua = web.window.navigator.userAgent.toLowerCase();
    final bool isiOS = ua.contains("iphone") || ua.contains("ipad");

    bool canInstall = !isiOS;

    // نسخه iOS — چون event ندارد
    if (isiOS) {
      Future.delayed(const Duration(milliseconds: 300), () {
        showSheet(Get.context ?? Get.overlayContext!, canInstall, isiOS);
      });
    } else {
      localRepository.saveFirstEnterStatus();
      Future.delayed(const Duration(milliseconds: 300), () {
        showSheet(Get.context ?? Get.overlayContext!, canInstall, isiOS);
      });
    }
  }

  static void showSheet(BuildContext context, bool canInstall, bool isiOS) {
    showDialog(
      context: context,
      barrierColor: grey,
      barrierDismissible: true,
      builder: (_) => DefaultTextStyle(
        style: TextStyle(fontFamily: MyFont.regular),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(bottom: 24),
                    child: Container(
                      clipBehavior: Clip.antiAlias,
                      decoration: BoxDecoration(
                        boxShadow: [
                          BoxShadow(
                            color: Colors.white12,
                            spreadRadius: 2,
                            blurRadius: 5,
                          )
                        ],
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Image.asset(
                        "asset/img/logo.png",
                        height: 64,
                        width: 64,
                      ),
                    ),
                  ),
                  if (isiOS)
                    Text(
                      "از طریق مرورگر کروم یا سافاری\nاپ اقامه غدیر را به صفحه اصلی اضافه کنید",
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.white, fontSize: 16, fontFamily: MyFont.bold, height: 1.6),
                    )
                  else
                    Text(
                      "اپ اقامه غدیر را به صفحه اصلی اضافه کنید",
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.white, fontSize: 16, fontFamily: MyFont.bold, height: 1.6),
                    ),
                ],
              ),
              const SizedBox(height: 32),
              if (canInstall)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: const Text(
                    "برای نصب اپ و دسترسی آسان تر ، روی دکمه زیر بزنید.",
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                    textDirection: TextDirection.rtl,
                  ),
                )
              else if (isiOS)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Icon(
                              Icons.ios_share_rounded,
                              color: Colors.white,
                              size: 24,
                            ),
                            const Text(
                              "روی دکمه Share در نوار پایین کلیک کنید",
                              style: TextStyle(color: Colors.white70, fontSize: 14),
                              textDirection: TextDirection.rtl,
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Icon(
                              Icons.add_box_rounded,
                              color: Colors.white,
                              size: 24,
                            ),
                            const Text(
                              "گزینه Add To Home را انتخاب کنید",
                              style: TextStyle(color: Colors.white70, fontSize: 14),
                              textDirection: TextDirection.rtl,
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Icon(
                              Icons.add_home_outlined,
                              color: Colors.white,
                              size: 24,
                            ),
                            const Text(
                              "در نوار بالا روی دکمه Add کلیک کنید",
                              style: TextStyle(color: Colors.white70, fontSize: 14),
                              textDirection: TextDirection.rtl,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              SizedBox(
                height: 64,
              ),
              if (canInstall)
                SizedBox(
                  width: double.infinity,
                  child: BottomButton(
                    onPressed: () {
                      // (web.window as dynamic).pwaShowPrompt();
                      PWAInstall().promptInstall_();
                      Navigator.pop(context);
                    },
                    title: "نصب اپلیکیشن",
                  ),
                )
              else
                Align(
                  alignment: Alignment.centerRight,
                  child: BottomButton(
                    onPressed: () {
                      localRepository.saveFirstEnterStatus();
                      Navigator.pop(context);
                    },
                    title: "متوجه شدم",

                    // style: ButtonStyle(fixedSize: WidgetStatePropertyAll<Size>(Size(200,50))),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

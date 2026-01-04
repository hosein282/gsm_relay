import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gsm_relay/screens/register_device/wifi_setup.dart';
import 'package:gsm_relay/utils/widgets/font_family.dart';

import '../../data/constants/constants.dart';
import '../../data/models/relay/model.dart';
import '../../utils/widgets/bottom_button.dart';

class RegisterHelp extends StatelessWidget {
  RegisterHelp({super.key}) {
    selectedDevice = Get.arguments;
  }
  Model? selectedDevice;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(children: [
        SizedBox(
          height: MediaQuery.of(context).size.height - 80 - MediaQuery.of(context).viewInsets.bottom,
          child: Column(
            children: [
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 38),
                      child: Image.asset("asset/img/G84-TR_pic.gif",
                      width: 320,
                        height: 240,
                      ),
                    ),
                    const SizedBox(
                      height: 90,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 32.0),
                      child: RichText(
                        textDirection: TextDirection.rtl,
                        textAlign: TextAlign.center,
                        text: TextSpan(children: [
                          TextSpan(
                              text: "ابتدا دستگاه را روشن نمایید و اطمینان یابید که", style: TextStyle(color: sharp, fontSize: 16, fontFamily: MyFont.regular)),
                          TextSpan(text: "  WIFI در حالت چشمک زن ", style: TextStyle(color: sharp, fontSize: 16, fontFamily: MyFont.bold)),
                          TextSpan(text: "است.", style: TextStyle(color: sharp, fontSize: 16, fontFamily: MyFont.regular)),
                          const TextSpan(
                              text: "\n\nدر غیر اینصورت دکمه learn روی دستگاه  را بمدت 12 ثانیه نگه دارید تا دستگاه آماده همگام سازی شود",
                              spellOut: true,
                              style: TextStyle(color: grey, fontSize: 15))
                        ]),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: 16,
              ),
              BottomButton(
                  title: "شروع",
                  minWidth: 320,
                  onPressed: () {
                    Get.to(WifiRegister(
                      deviceModel: selectedDevice!,
                      isUpdate: false,
                    ));
                  }),
              const SizedBox(
                height: 16,
              ),
            ],
          ),
        ),
      ]),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:gsm_relay/utils/widgets/title_text.dart';

import '../../data/constants/constants.dart';
import '../../data/models/relay/convertSmsToJson.dart';
import '../../data/models/relay/relay.dart';
import '../../utils/widgets/bottom_button.dart';
import '../../utils/widgets/font_family.dart';
import '../../utils/widgets/snack_bar.dart';
import '../home/home.dart';
import 'login_viewmodel.dart';

LoginViewModel viewModel = Get.put(LoginViewModel());

class Login extends StatelessWidget {
  Login({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: blue,
      body: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [

            const SizedBox(),
            /// text fields
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Icon(
                  Icons.power_settings_new_rounded,
                  size: 120,
                  color: primary,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: TitleText(
                    title: "شماره سیم کارت دستگاه را وارد نمایید",
                    color: black,
                    size: 20,
                  ),
                ),
                const SizedBox(
                  height: 16,
                ),
                Container(
                  width: 400,
                  height: 100,
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  decoration: BoxDecoration(border: Border.all(color: white, width: 0.5)),
                  child: Directionality(
                    textDirection: TextDirection.rtl,
                    child: TextFormField(
                      controller: viewModel.phoneController,
                      keyboardType: TextInputType.phone,
                      style: const TextStyle(
                        fontSize: 24,
                        color: dark_black,
                      ),
                      onChanged: (value) {},
                      decoration: InputDecoration(
                        focusColor: dark_black,
                        //add prefix icon
                        prefixIcon: Icon(Icons.phone_android, color: black),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10.0),
                        ),

                        focusedBorder: OutlineInputBorder(
                          borderSide: const BorderSide(color: dark_black, width: 1.0),
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                        fillColor: Colors.grey,

                        hintText: "(09123456789) موبایل",

                        //make hint text
                        hintStyle: const TextStyle(
                          color: dark_black,
                          fontSize: 16,
                          fontFamily: Shabnam.regular,
                          fontWeight: FontWeight.w400,
                        ),

                        //create lable
                        labelText: "موبایل",
                        //lable style
                        labelStyle: const TextStyle(
                          color: black,
                          fontSize: 16,
                          fontFamily: Shabnam.bold,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            /// buttons
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                BottomButton(
                  title: 'reset',
                  height: 30,
                  minWidth: 100,
                  onPressed: () {
                    viewModel.wipe();
                  },
                ),
                Obx(
                  () => BottomButton(
                    height: 70,
                    minWidth: 340,
                    isLoading: viewModel.isLoading.value,
                    onPressed: () {
                      viewModel.sendSms();
                    },
                  ),
                ),
                const SizedBox(
                  height: 24,
                ),

              ],
            )
            // Expanded(
            //   child: Container(
            //     height: 50,
            //     width: 200,
            //     decoration: BoxDecoration(
            //       borderRadius: BorderRadius.circular(12),
            //       color: Colors.amberAccent,
            //     ),
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}

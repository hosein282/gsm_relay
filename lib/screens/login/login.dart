import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:gsm_relay/utils/widgets/title_text.dart';

import '../../data/constants/constants.dart';
import '../../data/models/relay/convertSmsToJson.dart';
import '../../data/models/relay/relay.dart';
import '../../utils/widgets/bottom_button.dart';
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
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 80,
              width: 200,
              color: Colors.amberAccent,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: TitleText(
                title: "شماره سیم کارت دستگاه را وارد نمایید",
                color: base,
                size: 24,
              ),
            ),
            SizedBox(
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
                    color: base,
                  ),
                  onChanged: (value) {},
                  decoration: InputDecoration(
                    focusColor: base,
                    //add prefix icon
                    prefixIcon: Icon(Icons.phone_android, color: base),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10.0),
                    ),

                    focusedBorder: OutlineInputBorder(
                      borderSide: const BorderSide(color: Colors.blue, width: 1.0),
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                    fillColor: Colors.grey,

                    hintText: "موبایل",

                    //make hint text
                    hintStyle: const TextStyle(
                      color: base,
                      fontSize: 16,
                      fontFamily: "verdana_regular",
                      fontWeight: FontWeight.w400,
                    ),

                    //create lable
                    labelText: "موبایل",
                    //lable style
                    labelStyle: const TextStyle(
                      color: base,
                      fontSize: 16,
                      fontFamily: "verdana_regular",
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ),
            ),
            Obx(
              () => BottomButton(
                height: 70,
                minWidth: 300,
                isLoading: viewModel.isLoading.value,
                onPressed: () {
                  viewModel.sendSms();
                },
              ),
            ),
            const SizedBox(
              height: 16,
            ),
            BottomButton(
              title: 'reset',
              height: 20,
              minWidth: 90,
              onPressed: () {
                viewModel.wipe();
              },
            ),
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

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:gsm_relay/utils/widgets/title_text.dart';

import '../../data/constants/constants.dart';
import '../../data/models/relay/convertSmsToJson.dart';
import '../../data/models/relay/relay.dart';
import '../../utils/widgets/bottom_button.dart';
import '../../utils/widgets/font_family.dart';
import '../../utils/widgets/logo.dart';
import '../../utils/widgets/snack_bar.dart';
import '../home/home.dart';
import 'login_viewmodel.dart';

LoginViewModel viewModel = Get.put(LoginViewModel());

class Login extends StatelessWidget {
  Login({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvoked: (a) async {
        viewModel.isLoading.value = false;
        print(a);
      },
      child: Scaffold(
        backgroundColor: white,
        body: Center(
          child: ListView(
            // crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              /// text fields
              TweenAnimationBuilder(
                tween: Tween<double>(
                  begin:  MediaQuery.of(context).size.height,
                  end:  MediaQuery.of(context).size.height * .85
                ),
                duration: Duration(seconds: 1),
                curve: Curves.easeOut,
                builder: (context,v,w) {
                  return SizedBox(
                    height: v,
                    child: Container(
                      decoration: const BoxDecoration(boxShadow: [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 10,
                        )
                      ], color: white, borderRadius: BorderRadius.only(bottomRight: Radius.circular(40), bottomLeft: Radius.circular(40))),
                      child:   Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 40.0),
                            child: Image.asset(
                              "asset/img/profile.png",
                              height: 220,
                            ),
                          ),

                          const SizedBox(
                            height: 86,
                          ),
                          // Padding(
                          //   padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 16),
                          //   child: TitleText(
                          //     title: "شماره سیم کارت دستگاه را وارد نمایید",
                          //     color: grey,
                          //     size: 20,
                          //   ),
                          // ),

                          Column(

                            children: [
                              Container(
                                width: 400,
                                height: 100,
                                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                                child: Directionality(
                                  textDirection: TextDirection.rtl,
                                  child: TextFormField(
                                    controller: viewModel.phoneController,
                                    keyboardType: TextInputType.phone,
                                    style: const TextStyle(
                                      fontSize: 24,
                                      color: grey,
                                    ),
                                    onChanged: (value) {},
                                    decoration: InputDecoration(
                                      focusColor: grey,
                                      //add prefix icon
                                      prefixIcon: const Icon(Icons.phone_android, color: blue),
                                      border: OutlineInputBorder(

                                        borderRadius: BorderRadius.circular(10.0),
                                        borderSide: BorderSide(color: blue),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderSide: const BorderSide(color: blue, width: 1.0),
                                        borderRadius: BorderRadius.circular(10.0),
                                      ),
                                      fillColor: blue,
                                      hintText: "09123456789",
                                      //make hint text
                                      hintStyle: const TextStyle(
                                        color: Colors.black26,
                                        fontSize: 16,
                                        fontFamily: Shabnam.regular,
                                        fontWeight: FontWeight.w400,
                                      ),
                                      //create lable
                                      labelText: "شماره دستگاه",

                                      //lable style
                                      labelStyle: const TextStyle(
                                        color: grey,
                                        fontSize: 16,
                                        fontFamily: Shabnam.bold,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              /// buttons
                              Obx(
                                    () => BottomButton(
                                  minWidth: 260,
                                  title: "شروع",
                                  isLoading: viewModel.isLoading.value,
                                  onPressed: () {
                                    viewModel.sendSms();
                                  },
                                ),
                              )
                            ],
                          ),


                        ],
                      ),
                    ),
                  );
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
              GestureDetector(
                onTap: (){
                  viewModel.wipe();

                },
                child: const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8.0, vertical: 36),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        " را می پذیرم",
                        style: TextStyle(
                          fontSize: 14,
                          color: dark_black,

                        ),
                        textAlign: TextAlign.center,
                      ),
                      Text(
                        " سیاست حریم خصوصی ",
                        style: TextStyle(
                          fontSize: 14,
                          color: blue,

                        ),
                        textAlign: TextAlign.center,
                      ),
                      Text(
                        "با ورود به برنامه ",
                        style: TextStyle(
                          fontSize: 14,
                          color: dark_black,

                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

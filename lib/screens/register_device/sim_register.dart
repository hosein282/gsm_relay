import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:gsm_relay/main.dart';
import 'package:gsm_relay/utils/widgets/title_text.dart';

import '../../data/constants/constants.dart';
import '../../data/models/relay/convertSmsToJson.dart';
import '../../data/models/relay/relay.dart';
import '../../utils/widgets/bottom_button.dart';
import '../../utils/widgets/font_family.dart';
import '../../utils/widgets/logo.dart';
import '../../utils/widgets/snack_bar.dart';
import '../home/home.dart';
import '../signin/singin_page.dart';
import 'sim_register_viewmodel.dart';


class SimRegister extends StatelessWidget {
  SimRegister({super.key});
  SimRegisterViewModel viewModel = Get.put(SimRegisterViewModel());

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvoked: (a) async {
        viewModel.isLoading.value = false;
        // print(a);
      },
      child: Scaffold(
        backgroundColor: white,
        resizeToAvoidBottomInset: true,
        extendBodyBehindAppBar: true,
        // appBar: AppBar(
        //   automaticallyImplyLeading: false,
        //   toolbarHeight: 30,
        //   title: InkWell(
        //       onTap: ()async{
        //         await supabase.auth.signOut();
        //         Get.offAll(SignInPage());
        //       },
        //       child: Icon(Icons.logout,color: Colors.blue,)),
        // ),
        body: Center(
          child:
          ListView(
            shrinkWrap: true,
            children:[
              SizedBox(
                height: MediaQuery.of(context).size.height - MediaQuery.of(context).viewPadding.top,
                child: Stack(
                  children: [
                    // image
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        ShaderMask(
                          shaderCallback: (Rect bounds) {
                            return LinearGradient(colors: [
                              white,
                              Colors.black.withOpacity(0.0),
                            ], stops: [
                              0.2,
                              1.0
                            ], begin: Alignment.topCenter,end: Alignment.bottomCenter)
                                .createShader(bounds);
                          },
                          child: Image.asset(
                            "asset/img/house.png",
                            height: 262,
                            width: MediaQuery.of(context).size.width,
                            color: Colors.black,
                            colorBlendMode: BlendMode.overlay,
                          ),
                        ),
                        // radial gradient
                        ShaderMask(
                          shaderCallback: (Rect bounds) {
                            return RadialGradient(colors: [
                              white,
                              Colors.transparent,
                            ], stops: [
                              0.5,
                              0.51
                            ],
                              center: Alignment.center,)
                                .createShader(bounds);
                          },
                          child: Image.asset(
                            "asset/img/house.png",
                            height: 262,
                            width: MediaQuery.of(context).size.width,
                            color: Colors.black.withOpacity(0.8),
                            colorBlendMode: BlendMode.difference,
                          ),
                        ),
                        //border
                        Container(
                          height: 135,
                          decoration: BoxDecoration(border: Border.all(color: white, width: 2),shape: BoxShape.circle),
                        ),
                      ],),

                    Container(
                      padding: EdgeInsets.only(top: 260),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(colors: [
                          gradienr_5.withOpacity(0.5),
                          gradienr_4.withOpacity(0.5),
                        ], stops: [
                          0.0,
                          1.0
                        ], begin: Alignment.bottomCenter, end: Alignment.topCenter),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 24.0),
                            child: Column(
                              children: [
                                Align(
                                  alignment: Alignment.centerRight,
                                  child: TitleText(
                                    title: "ثبت دستگاه",
                                    color: sharp,
                                    size: 18,
                                    textAlign: TextAlign.right,
                                  ),
                                ),
                                buildInfo(
                                  text: "با وارد کردن شماره سیم کارت دستگاه، یک پیامک به این شماره ارسال و شماره شما بعنوان مدیر ثبت می شود",
                                  color: grey,
                                ),
                                buildInfo(
                                  text: "هر دستگاه فقط از طریق یک شماره مدیریت می شود",
                                  color: grey,
                                ),
                                const SizedBox(
                                  height: 24,
                                ),


                              ],
                            ),
                          ),
                          // text field

                          Container(
                            width: 300,
                            height: 58,
                            child: Directionality(
                              textDirection: TextDirection.rtl,
                              child: TextFormField(
                                controller: viewModel.phoneController,
                                keyboardType: TextInputType.phone,
                                style: TextStyle(
                                  fontSize: 16,
                                  color: grey,
                                ),
                                onChanged: (value) {},
                                decoration: InputDecoration(
                                  focusColor: grey,
                                  //add prefix icon
                                  // prefixIcon: const Icon(Icons.phone_android, color: blue),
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
                                  hintStyle: TextStyle(
                                    color: Colors.black26,
                                    fontSize: 16,
                                    fontFamily: MyFont.regular,
                                    fontWeight: FontWeight.w400,
                                  ),
                                  //create lable
                                  labelText: "شماره سیمکارت",

                                  //lable style
                                  labelStyle:  TextStyle(
                                    color: grey,
                                    fontSize: 16,
                                    fontFamily: MyFont.regular,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Container(
                            width: 300,
                            height: 58,
                            child: Directionality(
                              textDirection: TextDirection.rtl,
                              child: TextFormField(

                                controller: viewModel.deviceNameController,
                                keyboardType: TextInputType.text,
                                style: const TextStyle(
                                  fontSize: 16,
                                  color: grey,
                                ),
                                onChanged: (value) {},
                                decoration: InputDecoration(
                                  focusColor: base,

                                  //add prefix icon
                                  border: OutlineInputBorder(
                                    borderSide: BorderSide(
                                        color: blue
                                    ),
                                    borderRadius: BorderRadius.circular(10.0),

                                  ),

                                  focusedBorder: OutlineInputBorder(
                                    borderSide: const BorderSide(color: blue, width: 1.0),
                                    borderRadius: BorderRadius.circular(10.0),
                                  ),
                                  fillColor:blue,

                                  hintText: "مثلا : ویلا ،کارگاه و ...",

                                  //make hint text
                                  hintStyle:  TextStyle(
                                    color: grey,
                                    fontSize: 16,
                                    fontFamily: MyFont.regular,
                                    fontWeight: FontWeight.w400,
                                  ),

                                  //create lable
                                  labelText: "نام دستگاه",
                                  //lable style
                                  labelStyle:  TextStyle(
                                    color: grey,
                                    fontSize: 16,
                                    fontFamily: MyFont.regular,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),

                              ),
                            ),
                          ),

                          /// buttons
                          Obx(
                                () => BottomButton(
                              minWidth: 205,
                              title: "ارسال پیام",
                              isLoading: viewModel.isLoading.value,
                              onPressed: () {
                                viewModel.sendSms();
                              },
                            ),
                          ),

                          GestureDetector(
                            onTap: () {
                              viewModel.wipe();
                            },
                            child: const Padding(
                              padding: EdgeInsets.only(bottom: 24),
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

                  ],
                ),
              )
            ] ,
          ),


        ),
      ),
    );
  }
}

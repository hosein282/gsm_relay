import 'package:eghame/screens/signin/signin_page_viewModel.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:pinput/pinput.dart';

import '../../data/constants/constants.dart';
import '../../utils/widgets/bottom_button.dart';
import '../../utils/widgets/font_family.dart';
import '../../utils/widgets/snack_bar.dart';
import '../home/home.dart';

class ForgetPassword extends StatelessWidget {
  ForgetPassword({super.key});
  SignInPageViewmodel viewModel = Get.put(SignInPageViewmodel());

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (c, r) {
        viewModel.passwordController.clear();
        viewModel.repeatPasswordController.clear();
        viewModel.phoneController.clear();
        viewModel.isLoading.value = false;
        viewModel.codeSent.value = false;
        viewModel.page = 0;
      },
      child: Scaffold(
        body: ListView(
          children: [
            SizedBox(
              height: MediaQuery.of(context).size.height - 60 - MediaQuery.of(context).viewInsets.bottom,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                      child: ListView(
                    children: [
                      (MediaQuery.of(context).viewInsets.bottom == 0)
                          ? Padding(
                              padding: const EdgeInsets.only(top: 60.0, right: 16, left: 16),
                              child: Image.asset(
                                "asset/img/forget.jpg",
                                width: MediaQuery.of(context).size.width,
                              ),
                            )
                          : const SizedBox(
                              height: 80,
                            ),
                      const SizedBox(
                        height: 24,
                      ),
                      SizedBox(
                        height: 300,
                        child: PageView(
                          // physics: const NeverScrollableScrollPhysics(),
                          controller: viewModel.pageController,
                          onPageChanged: (p) {
                            viewModel.page = p;
                          },
                          children: [NumberInput(context), codeInput(), PasswordInputs()],
                        ),
                      )
                    ],
                  )),
                  Obx(()=> BottomButton(
                      height: 50,
                      minWidth: 320,
                      isLoading: viewModel.isLoading.value,
                      onPressed: () {
                        if (viewModel.page == 0) {
                          if (viewModel.isRegister) {
                            viewModel.signUp();
                          } else {
                            viewModel.forgetPassword(viewModel.phoneController.text);
                          }
                        } else if (viewModel.page == 1) {
                          if (viewModel.codeController.text.length != 4) {
                            CustomSnackBar(status: SnackStatus.error, text: 'کد دریافتی را وارد نمایید');
                            return;
                          }
                          if (viewModel.isRegister) {
                            viewModel.verifyCode(viewModel.codeController.text);
                          }else{
                            viewModel.verifyForget(viewModel.codeController.text);

                          }


                        } else if (viewModel.page == 2) {
                          if (viewModel.validatePassword()) {
                            if (viewModel.isRegister) {
                              viewModel.verifyRegister(viewModel.codeController.text);
                            } else {
                              viewModel.resetPassword();
                            }
                          }
                        }
                      },
                      title: viewModel.buttonTitle.value,
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget NumberInput(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 16),

      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Text(
            "شماره موبایل خود را وارد نمایید",
            style: TextStyle(
              fontSize: 14,
              fontFamily: MyFont.regular,
              color: base_blue,
            ),
            textAlign: TextAlign.center,
          ),
        ),
        const SizedBox(
          height: 24,
        ),
        Container(
          width: 300,
          height: 58,
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: Obx(
              () => TextFormField(
                textAlign: TextAlign.center,

                maxLength: 11,
                controller: viewModel.phoneController,
                keyboardType: TextInputType.phone,
                enabled: !viewModel.codeSent.value,
                textDirection: TextDirection.ltr,
                style: const TextStyle(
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
                  hintText: "09121234567",
                  //make hint text
                  hintStyle: TextStyle(
                    color: Colors.black26,
                    fontSize: 16,
                    fontFamily: MyFont.regular,
                    fontWeight: FontWeight.w400,

                  ),
                  //create lable
                  labelText: "شماره همراه",

                  counter: SizedBox(),
                  //lable style
                  labelStyle: TextStyle(
                    color: grey,
                    fontSize: 16,
                    fontFamily: MyFont.regular,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ),
          ),
        ),
        buildInfo(text: "یک کد 4 رقمی به شماره شما ارسال خواهد شد")
      ],
    );
  }

  Widget codeInput() {
    return Column(
      children: [
        const SizedBox(
          height: 24,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Text(
            "رمز 4 رقمی ارسال شده به شماره ${viewModel.phoneController.text} را وارد نمایید",
            style: TextStyle(
              fontSize: 14,
              fontFamily: MyFont.regular,
              color: base_blue,
            ),
            textAlign: TextAlign.center,
          ),
        ),
        const SizedBox(
          height: 24,
        ),
        SizedBox(
          width: 300,
          child: Pinput(
            controller: viewModel.codeController,
            length: 4,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            keyboardType: TextInputType.number,
            textInputAction: TextInputAction.done,
            defaultPinTheme: PinTheme(
              width: 50,
              height: 50,
              textStyle: TextStyle(fontSize: 20, color: Color.fromRGBO(30, 60, 87, 1), fontWeight: FontWeight.w600),
              decoration: BoxDecoration(
                color: Color.fromRGBO(10, 10, 10, 0.1),
                // border: Border.all(color: base_blue),
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            onCompleted: (pin){    if (viewModel.isRegister) {
              viewModel.verifyCode(pin);
            }else{
              viewModel.verifyForget(pin);

            }},
          ),
        ),
        SizedBox(
          height: 24,
        ),
        Obx(
          () => viewModel.codeSent.value
              ? TweenAnimationBuilder<Duration>(
                  duration: Duration(seconds: 120),
                  tween: Tween(begin: Duration(seconds: 120), end: Duration.zero),
                  onEnd: () {
                    viewModel.codeSent.value = false;
                  },
                  builder: (BuildContext context, Duration value, Widget? child) {
                    final minutes = value.inMinutes < 10 ? "0${value.inMinutes}" : value.inMinutes;
                    final seconds = value.inSeconds % 60 < 10 ? "0${value.inSeconds % 60}" : value.inSeconds % 60;
                    return
                        // value.inSeconds != 0?
                        Text('$minutes:$seconds', textAlign: TextAlign.center, style: TextStyle(color: black, fontFamily: MyFont.regular, fontSize: 16));
                  })
              : TextButton(
                  onPressed: () {
                    viewModel.buttonTitle.value = "ارسال کد";
                    viewModel.codeSent.value = false;
                    viewModel.pageController.jumpToPage(0);
                  },
                  child: Text('ارسال مجدد')),
        ),
      ],
    );
  }

  Widget PasswordInputs() {
    return ListView(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Text(
            "رمز جدید خود را وارد نمایید",
            style: TextStyle(
              fontSize: 14,
              fontFamily: MyFont.regular,
              color: base_blue,
            ),
            textAlign: TextAlign.center,
          ),
        ),
        const SizedBox(
          height: 24,
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          width: 300,
          height: 58,
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: TextFormField(
              obscureText: true,
              controller: viewModel.passwordController,
              keyboardType: TextInputType.visiblePassword,
              style: const TextStyle(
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
                hintText: "حداقل 8 کاراکتر",
                //make hint text
                hintStyle: TextStyle(
                  color: Colors.black26,
                  fontSize: 16,
                  fontFamily: MyFont.regular,
                  fontWeight: FontWeight.w400,
                ),
                //create lable
                labelText: "رمز عبور",

                //lable style
                labelStyle: TextStyle(
                  color: grey,
                  fontSize: 16,
                  fontFamily: MyFont.regular,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(
          height: 24,
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          width: 300,
          height: 58,
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: TextFormField(
              obscureText: true,
              controller: viewModel.repeatPasswordController,
              keyboardType: TextInputType.visiblePassword,
              style: const TextStyle(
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
                hintText: "حداقل 8 کاراکتر",

                //make hint text
                hintStyle: TextStyle(
                  color: Colors.black26,
                  fontSize: 16,
                  fontFamily: MyFont.regular,
                  fontWeight: FontWeight.w400,
                ),
                //create lable
                labelText: "تکرار رمز عبور",

                //lable style
                labelStyle: TextStyle(
                  color: grey,
                  fontSize: 16,
                  fontFamily: MyFont.regular,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

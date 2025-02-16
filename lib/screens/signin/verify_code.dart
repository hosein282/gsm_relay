import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gsm_relay/screens/signin/signin_page_viewModel.dart';
import 'package:gsm_relay/utils/widgets/bottom_button.dart';
import 'package:gsm_relay/utils/widgets/snack_bar.dart';
import 'package:pinput/pinput.dart';

import '../../data/constants/constants.dart';
import '../../utils/widgets/font_family.dart';

class VerifyCode extends StatelessWidget {
  VerifyCode({super.key});
  SignInPageViewmodel viewModel = Get.put(SignInPageViewmodel());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ListView(
          children: [
            SizedBox(
              height: MediaQuery.of(context).size.height - 100 - MediaQuery.of(context).viewInsets.bottom,
              child: Column(children: [
                Expanded(child: ListView(children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 40.0, right: 16, left: 16),
                    child: Image.asset(
                      "asset/img/verify.png",
                      width: MediaQuery.of(context).size.width,
                    ),
                  ),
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
                    width: 200,
                    child: Pinput(
                      controller: viewModel.codeController,
                      length: 4,
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      keyboardType: TextInputType.number,
                      textInputAction: TextInputAction.done,
                      defaultPinTheme: PinTheme(
                        width: 50,
                        height: 50,
                        textStyle: const TextStyle(fontSize: 20, color: Color.fromRGBO(30, 60, 87, 1), fontWeight: FontWeight.w600),
                        decoration: BoxDecoration(
                          color: const Color.fromRGBO(10, 10, 10, 0.1),
                          // border: Border.all(color: base_blue),
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      onCompleted: (pin) => viewModel.verifyCode(pin),
                    ),
                  ),


                ],))
              ],),
            ),

            BottomButton(
              height: 50,
              onPressed: () {
                if (viewModel.codeController.text.length != 4) {
                  CustomSnackBar(status: SnackStatus.error, text: 'کد دریافتی را وارد نمایید');
                  return;
                }
                viewModel.verifyCode(viewModel.codeController.text);
              },
              title: 'تایید',
            )
          ],
        ),
      ),
    );
  }
}

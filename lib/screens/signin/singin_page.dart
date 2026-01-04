import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gsm_relay/screens/signin/forget_password.dart';
import 'package:gsm_relay/screens/signin/signin_page_viewModel.dart';
import 'package:gsm_relay/utils/widgets/bottom_button.dart';

import '../../data/constants/constants.dart';
import '../../utils/widgets/font_family.dart';

class SignInPage extends StatelessWidget {
  SignInPage({super.key});

  SignInPageViewmodel viewModel = Get.put(SignInPageViewmodel());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: white,
      resizeToAvoidBottomInset: true,
      body: Center(
        child: ListView(
          // mainAxisAlignment: MainAxisAlignment.center,
          children: [
            (MediaQuery.of(context).viewInsets.bottom == 0)
                ? Padding(
                    padding: const EdgeInsets.only(top: 0.0),
                    child: Image.asset(
                      "asset/img/sign.jpg",
                      width: MediaQuery.of(context).size.width,
                    ),
                  )
                : const SizedBox(),
            const SizedBox(
              height: 24,
            ),
            Text(
              "وارد حساب کاربری شوید ",
              style: TextStyle(
                fontSize: 16,
                fontFamily: MyFont.regular,
                color: base_blue,
              ),
              textAlign: TextAlign.center,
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
                  textAlign: TextAlign.center,
                  textDirection: TextDirection.ltr,
                  textInputAction: TextInputAction.next,
                  controller: viewModel.phoneController,
                  keyboardType: TextInputType.phone,
                  style: const TextStyle(
                    fontSize: 16,
                    color: grey,
                  ),
                  onChanged: (value) {},
                  maxLength: 11,
                  decoration: InputDecoration(
                    counter: SizedBox(),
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
                  textDirection: TextDirection.ltr,
                  textAlign: TextAlign.center,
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
                      hintText: "",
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
                      alignLabelWithHint: true),
                ),
              ),
            ),
            const SizedBox(
              height: 24,
            ),
            Obx(() => BottomButton(
                height: 50,
                title: "ورود",
                isLoading: viewModel.isLoading.value,
                onPressed: () {
                  viewModel.signIn();
                })),
            const SizedBox(
              height: 24,
            ),
            // Obx(
            //   () => BottomButton(
            //       height: 50,
            //       title: "ثبت نام",
            //       isLoading: viewModel.isLoading.value,
            //       onPressed: () {
            //         viewModel.signUp();
            //       }),
            // ),

            TextButton(
                style: ButtonStyle(
                  foregroundColor: WidgetStateProperty.all<Color>(black),
                ),
                onPressed: () {
                  viewModel.isRegister = true;
                  Get.to(ForgetPassword());
                },
                child: Text(
                  "ثبت نام",
                  style: TextStyle(fontFamily: MyFont.bold, fontSize: 16),
                )),
            const SizedBox(
              height: 24,
            ),

            TextButton(
                style: ButtonStyle(
                  foregroundColor: WidgetStateProperty.all<Color>(primary),
                ),
                onPressed: () {
                  viewModel.isRegister = false;

                  Get.to(ForgetPassword());
                },
                child: Text(
                  "رمز عبور را فراموش کرده ام",
                  style: TextStyle(fontFamily: MyFont.bold, fontSize: 14),
                )),
          ],
        ),
      ),
    );
  }
}

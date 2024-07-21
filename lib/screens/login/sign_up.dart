import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gsm_relay/utils/widgets/font_family.dart';

import '../../data/constants/constants.dart';
import '../../utils/widgets/bottom_button.dart';
import 'login_viewmodel.dart';

class SignUp extends StatelessWidget {
   SignUp({super.key});
  LoginViewModel viewModel = Get.put(LoginViewModel());

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: blue,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22.0),
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: TextFormField(
              controller: viewModel.deviceNameController,
              keyboardType: TextInputType.text,
              style: const TextStyle(
                fontSize: 24,
                color:dark_black,
              ),
              onChanged: (value) {},
              decoration: InputDecoration(
                focusColor: base,
                //add prefix icon
                prefixIcon: const Icon(Icons.phone_android, color: dark_black),
                border: OutlineInputBorder(

                  borderRadius: BorderRadius.circular(10.0),

                ),

                focusedBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: black, width: 1.0),
                  borderRadius: BorderRadius.circular(10.0),
                ),
                fillColor: Colors.grey,

                hintText: "مثلا : ویلا ،کارگاه و ...",

                //make hint text
                hintStyle: const TextStyle(
                  color: black,
                  fontSize: 16,
                  fontFamily: Shabnam.regular,
                  fontWeight: FontWeight.w400,
                ),

                //create lable
                labelText: "نام دستگاه",
                //lable style
                labelStyle: const TextStyle(
                  color: black,
                  fontSize: 16,
                  fontFamily: Shabnam.regular,
                  fontWeight: FontWeight.w400,
                ),
              ),

            ),
          ),
        ),
        SizedBox(height: 16,),
        Obx(()=> BottomButton(
            height: 70,
            isLoading: viewModel.isLoading.value,
            minWidth: 350,
            onPressed: () {


              viewModel.completeRegister();
            },
          ),
        ),
      ],),
    );
  }
}

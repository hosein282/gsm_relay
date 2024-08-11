import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:gsm_relay/utils/widgets/font_family.dart';

import '../../data/constants/constants.dart';
import '../../utils/widgets/bottom_button.dart';
import '../../utils/widgets/logo.dart';
import 'login_viewmodel.dart';

class SignUp extends StatelessWidget {
   SignUp({super.key});
  LoginViewModel viewModel = Get.put(LoginViewModel());

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: white,
      body: ListView(

        children: [
          Padding(
            padding: const EdgeInsets.only(top: 40.0),
            child: Image.asset(
              "asset/img/profile.png",
              height: 220,
            ),
          ),          const SizedBox(
            height: 100,
          ),
       SizedBox(
         height: 560,
         child: Column(
           mainAxisAlignment: MainAxisAlignment.spaceBetween,
           children: [
           Padding(
             padding: const EdgeInsets.symmetric(horizontal: 22.0,vertical: 24),
             child: Directionality(
               textDirection: TextDirection.rtl,
               child: TextFormField(

                 controller: viewModel.deviceNameController,
                 keyboardType: TextInputType.text,
                 style: const TextStyle(
                   fontSize: 24,
                   color:blue,
                 ),
                 onChanged: (value) {},
                 decoration: InputDecoration(
                   focusColor: base,

                   //add prefix icon
                   prefixIcon: const Icon(Icons.phone_android, color: blue),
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
                   hintStyle: const TextStyle(
                     color: blue,
                     fontSize: 16,
                     fontFamily: Shabnam.regular,
                     fontWeight: FontWeight.w400,
                   ),

                   //create lable
                   labelText: "نام دستگاه",
                   //lable style
                   labelStyle: const TextStyle(
                     color: blue,
                     fontSize: 16,
                     fontFamily: Shabnam.regular,
                     fontWeight: FontWeight.w400,
                   ),
                 ),

               ),
             ),
           ),

           Obx(()=> BottomButton(
             height: 70,
             isLoading: viewModel.isLoading.value,
             title: "تایید",
             minWidth: 260,
             onPressed: () {


               viewModel.completeRegister();
             },
           ),

           ),
             SizedBox(height: 24,),

         ],),
       ),
      ],),
    );
  }
}


import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gsm_relay/utils/widgets/snack_bar.dart';

import '../../data/constants/constants.dart';
import 'hint.dart';

Widget buildSettingRow({
  required String title, required Function(bool) onChange, dynamic value, required IconData icon, String? hint,Widget? setting}) {
  GlobalKey securityKey = GlobalKey();

  return Row(
    key: securityKey,
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      value.runtimeType == int
          ? Padding(
        padding: const EdgeInsets.only(left: 16.0, bottom: 8.0),
        child: Text(value.toString()),
      )
          : value.runtimeType == bool
          ? SizedBox(height:34,width: 40, child: FittedBox(
          fit: BoxFit.contain,
          child: Switch(
            activeColor: black,
            trackOutlineColor:const WidgetStatePropertyAll(grey),
            activeTrackColor: base,
            inactiveTrackColor: base,
            value: value, onChanged: onChange,padding: EdgeInsets.zero,)))
          : const SizedBox(
        height: 32,
      ),
      Row(
        children: [
      if(hint!=null)
        Hint(hint:hint,parentKey: securityKey),
          // if(setting!=null)
          //   setting,
      //     InkWell(
      //   onTap: (){
      //     CustomSnackBar(status: SnackStatus.hint,text: hint);
      //     // showHint.value = true;
      //     // Timer(Duration(seconds: 3), () {
      //     //   showHint.value = false;
      //     //
      //     // if(kDebugMode)  print("Timer finished!");
      //     // });
      //   },

        // child:
  // const  Padding(
  //             padding:  EdgeInsets.only(right: 8.0),
  //             child: Icon(Icons.info,color: gradienr_1,size: 20,),
  //           ),
  //     // ),
          Text(
            title,
            style: TextStyle(color: dark_black, fontSize: 14),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 8.0),
            child: Icon(icon,color: dark_black,size: 20,),
          )
        ],
      ),
    ],

  );
}

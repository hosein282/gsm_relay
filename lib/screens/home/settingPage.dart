import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../data/constants/constants.dart';
import '../../utils/widgets/dialog.dart';
import '../../utils/widgets/font_family.dart';
import '../../utils/widgets/modal.dart';
import '../../utils/widgets/settingRow.dart';
import 'home_viewmodel.dart';

class Settingpage extends StatelessWidget {
  Settingpage({required this.viewModel,  super.key});

  HomeViewModel viewModel;
  @override
  Widget build(BuildContext context) {
    return ListView(
      shrinkWrap: true,
      children: [

      ],
    );
  }

  Widget buildAdminPhoneModal(BuildContext context, int index) {
    return MyBottomSheet(
      title: "ثبت شماره مدیر ",
      body: Column(
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 4.0),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Container(
                      width: 300,
                      height: 68,
                      child: Directionality(
                        textDirection: TextDirection.rtl,
                        child: TextFormField(
                          keyboardType: TextInputType.phone,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 16,
                            color: grey,
                          ),
                          onChanged: (value) {},
                          maxLength: 11,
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
                ),

                // Text(
                //   viewModel.device.relays![selectedRelay].label ?? "",
                //   style: const TextStyle(fontSize: 32, color: primary),
              ),
            ],
          ),
          SizedBox(
            height: 24,
          ),
        ],
      ),
      onCloseTap: () {
        Navigator.pop(context);
      },
      onSubmit: () {
        if (viewModel.isLoading.value) {
          return;
        }


        Navigator.pop(context);

        // viewModel.editLabel(selectedRelay);
      },
    );
  }
}

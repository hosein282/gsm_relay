import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/constants/constants.dart';
import '../../utils/widgets/font_family.dart';
import '../../utils/widgets/modal.dart';
import 'home.dart';
import 'home_viewmodel.dart';

class SetTimer extends StatelessWidget {
  SetTimer({required this.viewModel,required this.selectedRelay, super.key});
  HomeViewModel viewModel;

  int selectedRelay;
TextStyle titleStyle = TextStyle(fontSize: 14, color: base, fontFamily: MyFont.bold);
  @override
  Widget build(BuildContext context) {

    return Scaffold(
        extendBodyBehindAppBar: true,
        resizeToAvoidBottomInset: false,

        appBar: AppBar(
          backgroundColor: sharp,

          leading: InkWell(
            onTap: () {
              Get.back();
            },
            child: const Icon(
              Icons.arrow_back_ios_new,
              color: base,
            ),
          ),
          title:  Align(
            alignment: Alignment.centerRight,
            child: Text(
              "خروجی ${selectedRelay+1}",
              style: TextStyle(fontSize: 24, color: base, fontWeight: FontWeight.w900),
            ),
          ),
        ),
        body: Obx(()=> Container(

            decoration: BoxDecoration(
              // image: DecorationImage(image: AssetImage(type[viewModel.selectedName.value]["bg"],),alignment: Alignment(1.0,-10.0)),
             color: Colors.black87
            ),
            child: Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [

                  ],
                ),
              ),
            ),
          ),
        ));
  }
  Widget buildRelayNameModal(BuildContext context) {
    return MyBottomSheet(
      title: "نام خروجی",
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
                      SizedBox(
                        width: 280,
                        height: 60,
                        child: TextFormField(
                          textAlign: TextAlign.center,
                          maxLength: 12,
                          textAlignVertical: TextAlignVertical.top,

                          decoration: InputDecoration(
                            contentPadding: EdgeInsets.only(bottom:8)
                          ),
                          style: const TextStyle(fontSize: 24, color: sharp),
                          onChanged: (value) {

                          },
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
          SizedBox(height: 24,),
          buildInfo(text: "برای تغییر این نام یک پیامک ارسال می شود و در دستگاه ذخیره می شود"),
        ],
      ),onCloseTap: (){
    },
      onSubmit: (){
          if (viewModel.isLoading.value) {
            return;
          }
      },
    );
  }
}

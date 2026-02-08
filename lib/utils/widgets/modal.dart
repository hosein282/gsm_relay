import 'package:eghame/utils/widgets/title_text.dart';
import 'package:flutter/material.dart';

import '../../data/constants/constants.dart';
import '../../screens/home/home.dart';
import 'bottom_button.dart';


class MyBottomSheet extends StatelessWidget {
  final String title;
  final String? subTitle;
  final String? submit;
  final String? cancel;
  final Widget body;
  final  VoidCallback? onCloseTap;
  final  Function onSubmit;
  bool? isDark = false;

  MyBottomSheet({super.key, required this.title,this.subTitle, required this.body, this.isDark,this.onCloseTap,required this.onSubmit,this.submit,this.cancel});

  @override
  Widget build(BuildContext context) {

    return  SingleChildScrollView(
      padding: MediaQuery.of(context).viewInsets,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.only(top: 8, right: 8, left: 8, bottom: 24),
            width: double.infinity,
            child: Column(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Expanded(child: SizedBox()),
                  Expanded(
                    flex: 2,
                    child: Column(
                      children: [
                        TitleText(
                          title: title,
                          color: grey,
                          size: 18,
                          weight: FontWeight.w500,
                        ),
                        subTitle!=null && subTitle!.isNotEmpty?
                        TitleText(
                          title: subTitle!,
                          color: black,
                          size: 20,
                          weight: FontWeight.w800,
                        ) : SizedBox(),
                      ],
                    ),
                  ),
                  Expanded(
                      child: Align(
                          alignment: Alignment.centerRight,
                          child: IconButton(
                              padding: EdgeInsets.all(8),
                              onPressed: onCloseTap?? () {
                                Navigator.pop(context);
                              },
                              icon: const Icon(
                                Icons.cancel,
                                color: dark_blue,
                                size: 30,
                              ))))
                ],
              ),

             body,

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: BottomButton(
                        padding: 4,
                        minWidth: 140,
                        title: submit??"تایید",
                        onPressed: onSubmit??(){},
                      ),
                    ),
                    Expanded(
                      child: BottomButton(
                        minWidth: 140,
                        padding: 4,

                        bgColor: base,
                        txtColor: grey,
                        title: cancel?? "انصراف",
                        onPressed:onCloseTap?? () {
                          Navigator.pop(context);
                        },
                      ),
                    ),
                  ],
                ),
              )
            ]),
          ),
        ],
      ),
    );
  }
}

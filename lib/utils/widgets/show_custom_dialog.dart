
import 'package:eghame/data/constants/constants.dart';
import 'package:flutter/material.dart';

import 'bottom_button.dart';
import 'font_family.dart';

void showCustomDialog({
  required BuildContext context,
  required dynamic title,
  String? subTitle,
  Widget? child,
  Function? onProceed,
  Function? onCancel,
}) {
  showDialog(
    context: context,
    barrierDismissible: true,
    useSafeArea: true,
    builder: (context) {
      return Dialog(
        
        insetPadding: EdgeInsets.all(24),
        backgroundColor: Colors.transparent,

        child: Container(
          decoration: BoxDecoration(
            color: white,
            borderRadius: const BorderRadius.all(
               Radius.circular(24),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if(title.runtimeType == String)
              Container(
                width: MediaQuery.of(context).size.width,
                padding: const EdgeInsets.symmetric(
                  vertical: 16,
                ),

                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 22,
                    fontFamily: MyFont.bold,
                    color: gr3,
                  ),
                  textAlign: TextAlign.center,
                ),
              )
              else
                title
              ,

              Container(
                  width: MediaQuery.of(context).size.width,
                  padding: const EdgeInsets.symmetric(vertical: 24),
                  decoration: BoxDecoration(
                    border: Border(top: BorderSide(color: Colors.white70,width: 1,)),

                  ),
                  child: Column(
                    children: [
                      child ??
                          Text(
                            subTitle ?? "",
                            style: TextStyle(color: Colors.black, fontSize: 16),textAlign: TextAlign.center,
                          ),
                      if (onProceed != null || onCancel != null)

                      SizedBox(
                        height: 24,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          if (onCancel != null)
                            BottomButton(
                              minWidth: 120,
                              bgColor: Colors.red,
                              title: "انصراف",
                              onPressed: () => onCancel(),
                            ),
                          SizedBox(
                            width: 8,
                          ),
                          if (onProceed != null)

                          BottomButton(
                            minWidth: 120,

                            title: "تایید",
                            onPressed: () =>  onProceed() ,
                          ),
                        ],
                      ),
                    ],
                  )),
            ],
          ),
        ),
      );
    },
  );
}

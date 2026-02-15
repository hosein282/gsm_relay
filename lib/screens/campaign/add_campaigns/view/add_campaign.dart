import 'package:eghame/utils/widgets/appbar.dart';
import 'package:eghame/utils/widgets/extensions.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:persian_datetime_picker/persian_datetime_picker.dart';
import 'package:shamsi_date/shamsi_date.dart';

import '../../../../data/constants/constants.dart';
import '../../../../utils/widgets/bottom_button.dart';
import '../../../../utils/widgets/font_family.dart';
import '../../../../utils/widgets/price_formatter.dart';
import '../../../../utils/widgets/show_custom_dialog.dart';
import '../../../../utils/widgets/text_styles.dart';
import '../viewmodel/add_campaign_viewmodel.dart';



class AddCampaign extends StatelessWidget {
  AddCampaign({super.key});
  AddCampaignViewModel viewModel = Get.put(AddCampaignViewModel());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyAppBar(
        title: "ایجاد پویش",
      ),
      body: Column(
        children: [
          ListView(
            shrinkWrap: true,
            padding: EdgeInsets.symmetric(horizontal: 16),
            children: [
              const SizedBox(
                height: 16,
              ),
              Directionality(
                textDirection: TextDirection.rtl,
                child: TextFormField(
                  controller: viewModel.titleCtl,
                  focusNode: viewModel.titleFNode,
                  textAlign: TextAlign.right,
                  validator: (v) {
                    // print("save1 ->${field.controller.text}");
                    return null;
                  },
                  keyboardType: TextInputType.text,
                  style: TextStyle(color: grey, fontFamily: MyFont.regular, fontSize: 14),
                  decoration: inputDecoration(title: "نام پویش"),
                  onTap: () {},
                ),
              ),
              const SizedBox(
                height: 16,
              ),

              Directionality(
                textDirection: TextDirection.rtl,
                child: TextFormField(
                  controller: viewModel.descCtl,
                  focusNode: viewModel.descFNode,
                  textAlign: TextAlign.right,
                  validator: (v) {
                    // print("save1 ->${field.controller.text}");
                    return null;
                  },
                  keyboardType: TextInputType.text,
                  style: TextStyle(color: grey, fontFamily: MyFont.regular, fontSize: 14),
                  decoration: inputDecoration(title: "توضیحات"),
                  onTap: () {},
                ),
              ),
              const SizedBox(
                height: 16,
              ),
              Directionality(
                textDirection: TextDirection.rtl,
                child:

                  DropdownMenu<CampaignCategory>(
                      width: MediaQuery.of(context).size.width,
                      enableSearch: false,
                      requestFocusOnTap: false,
                      label: Text(
                        "هدف پویش",
                        style: descStyle,
                      ),
                      textStyle: TextStyle(color: Colors.black),
                      // initialSelection: viewModel.province.firstWhere((e)=>e["city"] == viewModel.selectedProvince.value),
                      onSelected: (category) {
                        viewModel.category = category!;
                        viewModel.selectedProvince.refresh();
                      },
                      menuStyle: menuStyle,
                      inputDecorationTheme: dropDownDecoration,
                      dropdownMenuEntries: CampaignCategory.values.map((e) {
                        return DropdownMenuEntry<CampaignCategory>(
                            labelWidget: Text(
                              campaignCategory[e]  ?? "",
                              style: TextStyle(color: Colors.black),
                            ),
                            // value: e["name"].toString(),
                            label: campaignCategory[e]??"", value: e);
                      }).toList()) ,

              ),
              const SizedBox(
                height: 16,
              ),

              Directionality(
                textDirection: TextDirection.rtl,
                child: Form(
                  child: TextFormField(
                    textAlign: TextAlign.center,
                    controller: viewModel.targetAmountCtl,
                    focusNode: viewModel.targetAmountFNode,
                    textAlignVertical: TextAlignVertical.top,
                    keyboardType: TextInputType.number,
                    errorBuilder: (context, text) {
                      return Text(
                        text,
                        style: titleStyle.copyWith(color: Colors.red, fontSize: 10),
                      );
                    },
                    validator: (v) {
                      viewModel.targetAmountCtl.text = (v ?? "").replaceAll(",", "");
                      if (viewModel.targetAmountCtl.text.isEmpty || viewModel.targetAmountCtl.text == "0") {
                        return "مبلغ را وارد نمایید";
                      }
                      return null;
                    },
                    inputFormatters: [DecimalFormatter()],
                    decoration: InputDecoration(
                        focusColor: grey,
                        border: inputBorder,
                        focusedBorder:focusBorder,
                        fillColor: white,
                        hintText: "حداقل 5.000.000 تومان",
                        //make hint text
                        hintStyle: TextStyle(
                          color: Colors.black26,
                          fontSize: 14,
                          fontFamily: MyFont.regular,
                          fontWeight: FontWeight.w400,
                        ),
                        //create lable
                        labelText: "مبلغ هدف",
                        floatingLabelAlignment: FloatingLabelAlignment.start,
                        suffixText: "تومان",

                        //lable style
                        labelStyle: TextStyle(
                          color: Colors.black,
                          fontSize: 14,
                          fontFamily: MyFont.regular,
                          fontWeight: FontWeight.w400,
                        ),
                        disabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: const BorderSide(
                            color: grey,
                          ),
                        ),
                        alignLabelWithHint: false),
                    style: const TextStyle(fontSize: 14, color: sharp),
                    onChanged: (value) {},
                  ),
                ),
              ),
              const SizedBox(
                height: 16,
              ),

              /// Address
              Directionality(
                textDirection: TextDirection.rtl,
                child: Obx(
                      () => DropdownMenu<Map<String,dynamic>>(
                      width: MediaQuery.of(context).size.width,
                      enableSearch: false,
                      requestFocusOnTap: false,
                      label: Text(
                        "استان *",
                        style: descStyle,
                      ),
                      textStyle: TextStyle(color: Colors.black),
                      initialSelection: state.firstWhere((e)=>e["id"] == viewModel.selectedState.value),
                      onSelected: (state) {
                        viewModel.selectedProvince.value = "";
                        viewModel.selectedState.value = state!["id"]??6;
                        viewModel.selectedState.refresh();
                        viewModel.selectedProvince.refresh();
                        viewModel.filterProvince(state["name"]);
                      },
                      menuStyle: menuStyle,
                      inputDecorationTheme: dropDownDecoration,
                      dropdownMenuEntries: state.map((e) {
                        return DropdownMenuEntry<Map<String,dynamic>>(
                            labelWidget: Text(
                              e["name"].toString() ?? "",
                              style: TextStyle(color: Colors.black),
                            ),
                            label: e["name"].toString() ?? "", value: e);
                      }).toList()),
                ),
              ),
              const SizedBox(height: 16,),

              Directionality(
                textDirection: TextDirection.rtl,
                child: Obx(
                      () =>
                  viewModel.province.isNotEmpty?
                  DropdownMenu<Map<String,dynamic>>(
                      width: MediaQuery.of(context).size.width,
                      enableSearch: false,
                      requestFocusOnTap: false,
                      label: Text(
                        "شهر *",
                        style: descStyle,
                      ),
                      textStyle: TextStyle(color: Colors.black),
                      // initialSelection: viewModel.province.firstWhere((e)=>e["city"] == viewModel.selectedProvince.value),
                      onSelected: (state) {
                        viewModel.selectedProvince.value = state!["city"]??"";
                        viewModel.selectedProvince.refresh();
                      },
                      menuStyle: menuStyle,
                      inputDecorationTheme: dropDownDecoration,
                      dropdownMenuEntries: viewModel.province.map((e) {
                        return DropdownMenuEntry<Map<String,dynamic>>(
                            labelWidget: Text(
                              e["city"].toString() ?? "",
                              style: TextStyle(color: Colors.black),
                            ),
                            // value: e["name"].toString(),
                            label: e["city"].toString() ?? "", value: e);
                      }).toList()) : SizedBox(height: 32,),
                ),
              ),
              const SizedBox(height: 16,),
              /// start date
              ///
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                
                children: [
                  SizedBox(),
                  Expanded(
                    flex: 3,
                    child: Obx(()=> Row(
                        children: [
                          viewModel.startDate.value.isEmpty
                              ? Text(
                                  "تعیین نشده",
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontFamily: MyFont.regular,
                                    color: grey,
                                  ),
                                  textAlign: TextAlign.center,
                                )
                              : Text(
                                  viewModel.startDate.value.localDateTime(),
                            style: titleStyle.copyWith(color: Colors.black),

                            textAlign: TextAlign.center,
                                ),
                          Text(
                            " :تاریخ شروع پویش",
                            style: titleStyle.copyWith(color: Colors.black),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        showCustomDialog(
                            title: "تاریخ شروع پویش",
                            onProceed: () {
                              if (viewModel.startDate.value.isEmpty) {
                                viewModel.startDate.value = DateTime.now().toIso8601String();
                              }
                              Navigator.pop(context);
                            },
                            context: context,
                            child: Container(
                              height: 200,
                              width: MediaQuery.of(context).size.width * .95,
                              child: PersianCupertinoDatePicker(
                                initialDateTime: Jalali.now().addHours(1),
                                mode: PersianCupertinoDatePickerMode.date,
                                dateOrder: DatePickerDateOrder.ymd,
                                backgroundColor: white,
                                minimumDate: Jalali.now(),
                                maximumDate: Jalali.now().addMonths(60),
                                itemExtent: 40,
                                onDateTimeChanged: (Jalali dateTime) {
                                  viewModel.startDate.value = dateTime.toDateTime().toIso8601String();
                                },
                              ),
                            )


                            );
                      },
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: Container(
                          decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white),
                          child: Icon(
                            Icons.calendar_month_rounded,
                            color: black,
                          ),
                          padding: EdgeInsets.all(4.0),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(
                height: 16,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(),
                  Expanded(
                    flex: 3,
                    child: Obx(()=>Row(
                        children: [
                          viewModel.endDate.value.isEmpty
                              ? Text(
                                  "تعیین نشده",
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontFamily: MyFont.regular,
                                    color: grey,
                                  ),
                                  textAlign: TextAlign.center,
                                )
                              : Text(
                                  viewModel.endDate.value.localDateTime(),
                            style: titleStyle.copyWith(color: Colors.black),

                            textAlign: TextAlign.center,
                                ),
                          Text(
                            " :تاریخ پایان پویش",
                            style: titleStyle.copyWith(color: Colors.black),

                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        showCustomDialog(
                            title: "تاریخ پایان پویش",
                            onProceed: () {
                              if (viewModel.endDate.value.isEmpty) {
                                viewModel.endDate.value = DateTime.now().toIso8601String();
                              }
                              Navigator.pop(context);
                            },
                            context: context,
                            child: Container(
                              height: 200,
                              width: MediaQuery.of(context).size.width * .95,
                              child: PersianCupertinoDatePicker(
                                initialDateTime: Jalali.now().addHours(1),
                                mode: PersianCupertinoDatePickerMode.date,
                                dateOrder: DatePickerDateOrder.ymd,
                                backgroundColor: white,
                                minimumDate: Jalali.now(),
                                maximumDate: Jalali.now().addMonths(60),
                                itemExtent: 40,
                                onDateTimeChanged: (Jalali dateTime) {
                                  viewModel.endDate.value = dateTime.toDateTime().toIso8601String();
                                },
                              ),
                            )

                            );
                      },
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: Container(
                          decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white),
                          child: Icon(
                            Icons.calendar_month_rounded,
                            color: black,
                          ),
                          padding: EdgeInsets.all(4.0),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 32,)
            ],
          ),
          BottomButton(
            isLoading: viewModel.isLoading.value,
            onPressed: () {
              viewModel.requestAddCampaign();
            },
            title: "تایید",
          )
        ],
      ),
    );
  }
}

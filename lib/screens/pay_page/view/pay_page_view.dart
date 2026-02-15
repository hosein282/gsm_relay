import 'package:cached_network_image/cached_network_image.dart';
import 'package:eghame/data/models/campaign/campaign.dart';
import 'package:eghame/screens/pay_page/viewmodel/pay_page_viewmodel.dart';
import 'package:eghame/utils/widgets/appbar.dart';
import 'package:eghame/utils/widgets/extensions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../data/constants/constants.dart';
import '../../../utils/routing/navigation.dart';
import '../../../utils/widgets/bottom_button.dart';
import '../../../utils/widgets/font_family.dart';
import '../../../utils/widgets/price_formatter.dart';
import '../../../utils/widgets/row_detail.dart';
import '../../../utils/widgets/snack_bar.dart';
import '../../../utils/widgets/text_styles.dart';
import '../../home/home.dart';

class PayPage extends StatelessWidget {
  PayPage({required this.item, super.key});

  Campaign item;
  GlobalKey<FormState> _key = GlobalKey<FormState>();
  PayPageViewModel viewModel = Get.put(PayPageViewModel());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyAppBar(
        title: "پویش ${item.title}" ?? "",
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12.0, ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // CachedNetworkImage(
            //   height: 160,
            //   width: MediaQuery.of(context).size.width,
            //   fit: BoxFit.fitHeight,
            //   imageUrl: item.coverImage!,
            // ),
            ListView(
              shrinkWrap: true,
              children: [
                const SizedBox(
                  height: 8,
                ),
                Container(
                  decoration: BoxDecoration(
                      gradient: LinearGradient(colors: [white, white_blue], begin: Alignment.topCenter, end: Alignment.bottomCenter),
                      borderRadius: BorderRadius.circular(12)),
                  padding: EdgeInsets.all(8),
                  child: ListView(
                    shrinkWrap: true,
                    children: [
                      buildRowDetail(title: 'توضیحات', desc: item.description ?? ""),
                      buildRowDetail(title: 'مبلغ هدف', desc: "${item.targetAmount?.priceFormatter()} تومان" ?? ""),
                      buildRowDetail(title: 'تعداد مشارکت', desc: item.donationCount.toString() ?? ""),
                      buildRowDetail(title: 'مبلغ جمع آوری شده', desc: "${item.currentAmount?.priceFormatter()} تومان" ?? ""),
                      buildRowDetail(title: 'تاریخ شروع', desc: item.startDate?.localDateTime() ?? ""),
                      buildRowDetail(title: 'تاریخ پایان', desc: item.endDate?.localDateTime() ?? ""),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 8,
                ),
                buildInfo(text: "لطفا مبلغ دلخواه برای شرکت در این طرح را وارد نمایید"),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4.0, ),
                  child: SizedBox(
                    height: 60,
                    child: Directionality(
                      textDirection: TextDirection.rtl,
                      child: Form(
                        key: _key,
                        child: TextFormField(
                          textAlign: TextAlign.center,
                          controller: viewModel.amountController,
                          textAlignVertical: TextAlignVertical.top,
                          keyboardType: TextInputType.number,
                          // errorBuilder: (context, text) {
                          //   return Text(
                          //     text,
                          //     style: titleStyle.copyWith(color: Colors.red, fontSize: 10),
                          //   );
                          // },
                          validator: (v) {
                            viewModel.amountController.text = (v ?? "").replaceAll(",", "");
                            if (viewModel.amountController.text.isEmpty || viewModel.amountController.text == "0") {
                              return "مبلغ را وارد نمایید";
                            }
                            return null;
                          },
                          inputFormatters: [DecimalFormatter()],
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
                              hintText: "حداقل 10.000 تومان",
                              //make hint text
                              hintStyle: TextStyle(
                                color: Colors.black26,
                                fontSize: 16,
                                fontFamily: MyFont.regular,
                                fontWeight: FontWeight.w400,
                              ),
                              //create lable
                              labelText: "مبلغ",
                              floatingLabelAlignment: FloatingLabelAlignment.start,
                              suffixText: "تومان",

                              //lable style
                              labelStyle: TextStyle(
                                color: grey,
                                fontSize: 16,
                                fontFamily: MyFont.regular,
                                fontWeight: FontWeight.w400,
                              ),
                              alignLabelWithHint: false),
                          style: const TextStyle(fontSize: 24, color: sharp),
                          onChanged: (value) {},
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: 8,
                ),
                Obx(() => Align(
                  alignment: Alignment.centerRight,
                  child: Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: Text(
                      viewModel.numInWords.value.isEmpty ? "مبلغ به حروف" : viewModel.numInWords.value,
                      textAlign: TextAlign.right,
                      style: TextStyle(color: Colors.black, fontSize: 10),
                    ),
                  ),
                )),
                SizedBox(
                  height: 16,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text("الان پرداخت میکنم"),
                    Obx(()=> Radio.adaptive(
                        value: "now",
                        groupValue: viewModel.payMethod.value,
                        onChanged: (v) {
                          viewModel.payMethod.value = v ?? "";
                        }),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text("درخواست وام دارم"),
                    Obx(()=> Radio.adaptive(
                        value: "loan",
                        groupValue: viewModel.payMethod.value,
                        onChanged: (v) {
                          viewModel.payMethod.value = v ?? "";
                        }),
                    ),
                  ],
                ),

                if(viewModel.payMethod.value == "loan")
                  Container(
                    decoration: BoxDecoration(
                        gradient: LinearGradient(colors: [white, white_blue], begin: Alignment.topCenter, end: Alignment.bottomCenter),
                        borderRadius: BorderRadius.circular(12)),
                    padding: EdgeInsets.all(8),
                    child: Column(
                      children: [

                      ],
                    ),
                  ),
              ],
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0,vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: BottomButton(
                      padding: 4,
                      minWidth: 140,
                      title: "تایید",
                      onPressed: (){
                        if (viewModel.isLoading.value) {
                          return;
                        }



                        _key.currentState?.validate();
                        viewModel.requestPayment();
                      },
                    ),
                  ),
                  Expanded(
                    child: BottomButton(
                      minWidth: 140,
                      padding: 4,

                      bgColor: base,
                      txtColor: grey,
                      title:  "انصراف",
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                  ),
                ],
              ),
            )

          ],
        ),
      ),
    );
  }
}

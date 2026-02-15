import 'package:cached_network_image/cached_network_image.dart';
import 'package:eghame/data/models/campaign/campaign.dart';
import 'package:eghame/utils/routing/navigation.dart';
import 'package:eghame/utils/widgets/extensions.dart';
import 'package:eghame/utils/widgets/snack_bar.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/constants/constants.dart';
import '../../utils/widgets/appbar.dart';
import '../../utils/widgets/font_family.dart';
import '../../utils/widgets/modal.dart';
import '../../utils/widgets/price_formatter.dart';
import '../../utils/widgets/row_detail.dart';
import '../../utils/widgets/text_styles.dart';
import 'home.dart';
import 'home_viewmodel.dart';

class BasePage extends StatelessWidget {
  BasePage({required this.viewModel, super.key});

  HomeViewModel viewModel;
  double borderRadius = 32;
  List<BoxShadow>? shadows = const [BoxShadow(color: gradienr_1, blurRadius: 3, spreadRadius: 0.5)];


  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height,
      child: Stack(
        fit: StackFit.loose,
        children: [
          Container(
            height: 110,
            decoration: BoxDecoration(color: gr1),
            child: Stack(
              alignment: Alignment(0.0, -0.3),
              children: [
                Opacity(
                  opacity: 0.15,
                  child: Image.asset(
                    "asset/img/bg3.webp",
                    width: 800,
                    fit: BoxFit.cover,
                    alignment: Alignment(0, .14),
                  ),
                ),
                Text(
                  "پویش ها",
                  style: titleStyle.copyWith(fontSize: 24, color: Colors.white),
                ),
              ],
            ),
          ),
          Obx(
            () => Positioned(
              top: 80,
              left: 0,
              right: 0,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: white,
                    ),
                    clipBehavior: Clip.antiAlias,
                    margin: const EdgeInsets.symmetric(horizontal: 8),
                    height: MediaQuery.of(context).size.height - 110,
                    child: viewModel.isLoading.value
                        ? const Center(child: CircularProgressIndicator())
                        : ListView.builder(
                            padding: const EdgeInsets.only(bottom: 64),
                            primary: true,
                            itemCount: viewModel.campaigns.length,
                            itemBuilder: (context, index) {
                              Campaign item = viewModel.campaigns[index];
                              return InkWell(
                                onTap: () {
                                  AppNavigation().goToPayPage(args: item);
                                  // showModalBottomSheet(
                                  //     context: context,
                                  //     elevation: 20,
                                  //     backgroundColor: white,
                                  //     useSafeArea: true,
                                  //     isScrollControlled: true,
                                  //     builder: (context) {
                                  //       return buildPayModal(context, item);
                                  //     });
                                },
                                child: Container(
                                  margin: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                                  height: 200,
                                  clipBehavior: Clip.antiAlias,
                                  decoration: BoxDecoration(boxShadow: const [
                                    BoxShadow(
                                      color: grey,
                                      spreadRadius: 0.1,
                                      blurRadius: 1,
                                    )
                                  ], borderRadius: BorderRadius.circular(12), color: myWhite),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        flex: 3,
                                        child: CachedNetworkImage(
                                          height: 200,
                                          width: 200,
                                          fit: BoxFit.cover,
                                          imageUrl: item.coverImage!,
                                        ),
                                      ),
                                      Expanded(
                                        flex: 4,
                                        child: Padding(
                                          padding: EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                                          child: Column(
                                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                                            crossAxisAlignment: CrossAxisAlignment.end,
                                            children: [
                                              Container(
                                                padding: const EdgeInsets.symmetric(horizontal: 4),
                                                decoration: BoxDecoration(color: gr2, borderRadius: BorderRadius.circular(4)),
                                                child: Text(
                                                  campaignCategory[item.category ?? ""] ?? "",
                                                  style: titleStyle.copyWith(color: white),textAlign: TextAlign.right,
                                                ),
                                              ),
                                              Text(
                                                item.title ?? "",
                                                style: titleStyle,textAlign: TextAlign.right
                                              ),
                                              Text(
                                                item.description ?? "",
                                                style: descStyle,
                                                textDirection: TextDirection.rtl,
                                              ),
                                              Text(
                                                "مبلغ هدف : ${item.targetAmount?.priceFormatter()} تومان" ?? "",
                                                style: descStyle,
                                                textDirection: TextDirection.rtl,
                                              ),
                                              Text(
                                                "پایان پویش : ${item.endDate?.localDateTime()}",
                                                style: descStyle,
                                                textDirection: TextDirection.rtl,
                                              ),
                                            ],
                                          ),
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                              );
                            }),
                  ),
                  Positioned(
                    top: -4,
                    right: 36,
                    child: Container(
                      height: 8,
                      width: 68,
                      alignment: Alignment.topCenter,
                      decoration: BoxDecoration(color: green_gr1, borderRadius: BorderRadius.circular(8)),
                    ),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildPayModal(BuildContext context, Campaign item) {
    RxString numInWords = "".obs;
    GlobalKey<FormState> _key = GlobalKey<FormState>();
    // viewModel.amountController.addListener(() => numInWords.value = updateNumToWord(viewModel.amountController.text));
    return MyBottomSheet(
      title: "پویش",
      subTitle: item.title ?? "",
      body: Column(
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
                buildRowDetail(title: 'تعداد مشارکت', desc: item.donationCount.toString() ?? ""),
                buildRowDetail(title: 'مبلغ هدف', desc: "${item.targetAmount?.priceFormatter()} تومان" ?? ""),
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
            padding: const EdgeInsets.symmetric(vertical: 4.0),
            child: SizedBox(
              height: 60,
              child: Directionality(
                textDirection: TextDirection.rtl,
                child: Form(
                  key: _key,
                  child: TextFormField(
                    textAlign: TextAlign.center,
                    // controller: viewModel.amountController,
                    textAlignVertical: TextAlignVertical.top,
                    keyboardType: TextInputType.number,
                    errorBuilder: (context, text) {
                      return Text(
                        text,
                        style: titleStyle.copyWith(color: Colors.red, fontSize: 10),
                      );
                    },
                    validator: (v) {
                      // viewModel.amountController.text = (v ?? "").replaceAll(",", "");
                      // if (viewModel.amountController.text.isEmpty || viewModel.amountController.text == "0") {
                      //   return "مبلغ را وارد نمایید";
                      // }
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
                    numInWords.value.isEmpty ? "مبلغ به حروف" : numInWords.value,
                    textAlign: TextAlign.right,
                    style: TextStyle(color: Colors.black, fontSize: 10),
                  ),
                ),
              )),
          SizedBox(
            height: 16,
          ),
        ],
      ),
      onCloseTap: () {
        // viewModel.amountController.removeListener(() {});
        // viewModel.amountController.clear();
        Navigator.pop(context);
      },
      onSubmit: () {
        if (viewModel.isLoading.value) {
          return;
        }
        if (viewModel.user.value.id == null) {
          CustomSnackBar(status: SnackStatus.success, text: "ابتدا وارد حساب کاربری شوید");
          AppNavigation().goToLoginScreen();
          return;
        }
        _key.currentState?.validate();
        // viewModel.requestPayment();
      },
    );
  }
}

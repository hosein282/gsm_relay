import 'package:eghame/data/models/campaign/campaign.dart';
import 'package:eghame/screens/home/home.dart';
import 'package:eghame/utils/widgets/extensions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/constants/constants.dart';
import '../../utils/widgets/text_styles.dart';
import 'home_viewmodel.dart';

class Chart extends StatelessWidget {
  Chart({required this.viewModel, super.key});
  HomeViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            height: 110,
            decoration: BoxDecoration(color: org1),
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
                  "رتبه بندی",
                  style: titleStyle.copyWith(fontSize: 24, color: Colors.white),
                ),
                // Padding(
                //   padding: const EdgeInsets.only(bottom: 12.0),
                //   child: Column(
                //     mainAxisAlignment: MainAxisAlignment.center,
                //     children: [
                //       Text(
                //         "رتبه بندی",
                //         style: titleStyle.copyWith(fontSize: 24, color: Colors.white),
                //       ),
                //       Text(
                //         "وَالسَّابِقُونَ السَّابِقُونَ أُولَئِكَ الْمُقَرَّبُونَ",
                //         style: descStyle.copyWith(fontSize: 14, color: Colors.white70),
                //       ),
                //     ],
                //   ),
                // ),
              ],
            ),
          ),
          Positioned(
            top: 80,
            left: 0,
            right: 0,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Obx(
                  () => Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: white,
                    ),
                    clipBehavior: Clip.antiAlias,
                    margin: EdgeInsets.symmetric(horizontal: 8),
                    padding: EdgeInsets.symmetric(horizontal: 8),
                    child: viewModel.isLoading.value
                        ? const CircularProgressIndicator()
                        : SizedBox(
                            height: MediaQuery.of(context).size.height - 100,
                            child: Column(
                              // shrinkWrap: true,
                              // primary: false,
                              // physics: NeverScrollableScrollPhysics(),
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                const SizedBox(
                                  height: 8,
                                ),

                                /// banner
                                ClipRRect(borderRadius: BorderRadius.circular(12), child: Image.asset("asset/img/bg1.jpg")),

                                buildInfo(text: " رتبه بندی پویش های فعال بر اساس مبلغ جمع آوری شده"),

                                /// table titles
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  textDirection: TextDirection.rtl,
                                  children: [
                                    Expanded(
                                      flex: 1,
                                      child: Text(
                                        "رتبه",
                                        style: titleStyle.copyWith(fontSize: 14, color: Colors.black),
                                        textAlign: TextAlign.right,
                                      ),
                                    ),
                                    Expanded(
                                      flex: 3,
                                      child: Text(
                                        "نام پویش",
                                        style: titleStyle.copyWith(fontSize: 14, color: Colors.black),
                                        textAlign: TextAlign.right,
                                      ),
                                    ),
                                    Expanded(
                                      flex: 1,
                                      child: Text(
                                        "مشارکت",
                                        style: titleStyle.copyWith(fontSize: 14, color: Colors.black),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                    Expanded(
                                      flex: 1,
                                      child: Text(
                                        "مبلغ",
                                        style: titleStyle.copyWith(fontSize: 14, color: Colors.black),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                  ],
                                ),
                                const Divider(
                                  height: 1,
                                  color: Colors.black,
                                  thickness: 2,
                                ),
                                Flexible(
                                  child: ListView.separated(
                                    itemCount: viewModel.leaderBoards.length,
                                    padding: const EdgeInsets.only(bottom: 64),
                                    shrinkWrap: true,
                                    separatorBuilder: (context, i) {
                                      return const Divider(
                                        height: 1,
                                        color: grey,
                                        thickness: 1,
                                      );
                                    },
                                    itemBuilder: (context, index) {
                                      final item = viewModel.leaderBoards[index];
                                      return
                                        Padding(
                                          padding: const EdgeInsets.symmetric(vertical: 4.0),
                                          child: Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            textDirection: TextDirection.rtl,
                                            children: [
                                              Flexible(
                                                flex: 1,
                                                child: Text(
                                                  "${index + 1}",
                                                  style: titleStyle.copyWith(fontSize: 14, color: Colors.black),
                                                  textAlign: TextAlign.center,
                                                ),
                                              ),
                                              Expanded(
                                                flex: 3,
                                                child: Column(
                                                  crossAxisAlignment : CrossAxisAlignment.end,
                                                  children: [
                                                    Text(
                                                      item.title ?? "",
                                                      style: titleStyle.copyWith(fontSize: 14, color: Colors.black),
                                                      textAlign: TextAlign.right,
                                                    ),
                                                    Text(
                                                      campaignCategory[item.category] ?? "",
                                                      style: descStyle.copyWith(fontSize: 10, color: grey),
                                                      textAlign: TextAlign.right,

                                                    ),
                                                  ],
                                                ),
                                              ),
                                              Expanded(
                                                flex: 1,
                                                child: Text(
                                                  "${item.donationCount ?? "0"}",
                                                  style: titleStyle.copyWith(fontSize: 14, color: Colors.black),
                                                  textAlign: TextAlign.left,
                                                ),
                                              ),
                                              Expanded(
                                                flex: 1,
                                                child: FittedBox(
                                                  fit: BoxFit.fitWidth,
                                                  child: Text(
                                                    item.currentAmount?.priceFormatter() ?? "0",
                                                    style: titleStyle.copyWith(fontSize: 14, color: Colors.black),
                                                    textAlign: TextAlign.right,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        );


                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),
                  ),
                ),
                Positioned(
                  top: -4,
                  right: 36,
                  child: Container(
                    height: 8,
                    width: 68,
                    alignment: Alignment.topCenter,
                    decoration: BoxDecoration(color: org2, borderRadius: BorderRadius.circular(8)),
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}

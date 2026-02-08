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
                            height: MediaQuery.of(context).size.height - 110,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                SizedBox(height: 8,),
                                ClipRRect(
                                    borderRadius: BorderRadius.circular(12),
                                    child: Image.asset("asset/img/bg1.jpg")),

                                buildInfo(text: " رتبه بندی پویش های فعال بر اساس مبلغ جمع آوری شده"),
                                Directionality(
                                  textDirection: TextDirection.rtl,
                                  child: ListTile(
                                    leading: Text("رتبه",style: titleStyle.copyWith(fontSize: 14,color: Colors.black),),
                                    title: SizedBox(
                                      width: 40,

                                      child: Text(
                                         "نام پویش",
                                        style: titleStyle.copyWith(fontSize: 14,color: Colors.black),
                                      ),
                                    ),

                                    trailing: Text(
                                      "مجموع مبلغ",
                                      style: titleStyle.copyWith(fontSize: 14,color: Colors.black),
                                    ),
                                  ),
                                ),
                                Divider(
                                  height: 1,
                                  color: Colors.black,
                                  thickness: 2,
                                ),
                                ListView.separated(
                                  separatorBuilder: (context,i){
                                    return const Divider(
                                      height: 1,
                                      color: grey,
                                      thickness: 1,
                                    );
                                  },
                                  itemCount: viewModel.leaderBoards.length,
                                  padding: const EdgeInsets.only(bottom: 64),
                                  shrinkWrap: true,
                                  itemBuilder: (context, index) {
                                    final item = viewModel.leaderBoards[index];
                                    return Directionality(
                                      textDirection: TextDirection.rtl,
                                      child: ListTile(
                                        leading: SizedBox(
                                          width: 40,
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            mainAxisAlignment: MainAxisAlignment.start,
                                            children: [

                                              // if(index == 0) Image.asset("asset/img/gold.png",width: 20,)
                                              // else if(index == 1) Image.asset("asset/img/silver.png",width: 20)
                                              // else if(index ==2) Image.asset("asset/img/bronze.png",width: 20)
                                               Text("${index + 1}",style: titleStyle.copyWith(fontSize: 16,color: Colors.black),),


                                              // Icon(Icons.military_tech_rounded,color: org2,)
                                            ],
                                          ),
                                        ),
                                        title: Text(
                                          item.title ?? "",
                                          style: titleStyle,
                                        ),
                                        subtitle: Text(
                                          campaignCategory[item.category]??"",
                                          style: descStyle.copyWith(fontSize: 10),
                                        ),
                                        trailing: Text(
                                          item.currentAmount?.priceFormatter() ?? "0",
                                          style: descStyle,
                                        ),
                                      ),
                                    );
                                  },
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

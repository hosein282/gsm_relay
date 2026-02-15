import 'package:cached_network_image/cached_network_image.dart';
import 'package:eghame/main.dart';
import 'package:eghame/screens/campaign/my_campaigns/viewmodel/my_campaigns_viewmodel.dart';
import 'package:eghame/utils/widgets/appbar.dart';
import 'package:eghame/utils/widgets/extensions.dart';
import 'package:eghame/utils/widgets/show_custom_dialog.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../data/constants/constants.dart';
import '../../../../data/models/campaign/campaign.dart';
import '../../../../utils/widgets/text_styles.dart';

class MyCampaigns extends StatelessWidget {
  MyCampaigns({super.key});
  MyCampaignsViewModel viewModel = Get.put(MyCampaignsViewModel());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyAppBar(title: "پویش های من",),
      body: SizedBox(
        height: MediaQuery.of(context).size.height,
        child: Obx(
          () => viewModel.isLoading.value
              ? const Center(child: CircularProgressIndicator())
              : Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: white,
                  ),
                  clipBehavior: Clip.antiAlias,
                  margin: const EdgeInsets.symmetric(horizontal: 8),
                  child: viewModel.isLoading.value
                      ? const Center(child: CircularProgressIndicator())
                      : ListView.builder(
                          padding: const EdgeInsets.only(bottom: 64),
                          primary: true,
                          shrinkWrap: true,
                          itemCount: viewModel.campaigns.length,
                          itemBuilder: (context, index) {
                            Campaign item = viewModel.campaigns[index];
                            return Container(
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
                                              style: titleStyle.copyWith(color: white),
                                              textAlign: TextAlign.right,
                                            ),
                                          ),
                                          Text(item.title ?? "", style: titleStyle, textAlign: TextAlign.right),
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
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              (item.status != CampaignStatus.ARCHIVED)?

                                              IconButton(onPressed: (){
                                                showCustomDialog(context: context, title:"حذف پویش" ,
                                                subTitle: "آیا از حذف این پویش اطمینان دارید?",
                                                onProceed: (){
                                                  Navigator.pop(context);
                                                  viewModel.deleteCampaign(item.id??"");},
                                                  onCancel: (){
                                                  Navigator.pop(context);
                                                  }
                                                );


                                              }, icon: Icon(Icons.close,size: 16,),color: Colors.red,):const SizedBox(),
                                             Text(
                                                "وضعیت : ${campaignStatusLabel[item.status]}",
                                                style: descStyle.copyWith(color: item.status == CampaignStatus.ACTIVE ? Colors.green :
                                                item.status == CampaignStatus.DRAFT ? org1 : item.status == CampaignStatus.CANCELLED ? Colors.red :
                                                    Colors.black
                                                ),
                                                textDirection: TextDirection.rtl,
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  )
                                ],
                              ),
                            );
                          }),
                ),
        ),
      ),
    );
  }
}

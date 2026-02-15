import 'package:cached_network_image/cached_network_image.dart';
import 'package:eghame/screens/home/home_viewmodel.dart';
import 'package:eghame/utils/widgets/extensions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../data/constants/constants.dart';
import '../../data/models/campaign/campaign.dart';
import '../../utils/routing/navigation.dart';
import '../../utils/widgets/text_styles.dart';

class CampaignManager extends StatelessWidget {
   CampaignManager({super.key});
   HomeViewModel viewModel = Get.find();
  @override
  Widget build(BuildContext context) {
    return  SizedBox(
      height: MediaQuery.of(context).size.height,
      child: Stack(
        children: [
          Container(
            height: 110,
            decoration: BoxDecoration(color: button_1),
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
                  "مدیریت پویش ها",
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
                        : ListView(
                        padding: const EdgeInsets.only(bottom: 64),
                        primary: true,
                      children: [
                        SizedBox(height: 48,),

                        createCampaignButton(title: "پویش های من",navigation: (){
                          AppNavigation().goToMyCampaignsScreen();
                        }),

                        createCampaignButton(title: "ایجاد پویش جدید",navigation: (){
                          AppNavigation().goToAddCampaignScreen();
                        }),
                      ],
                    ),

                  ),
                  Positioned(
                    top: -4,
                    right: 36,
                    child: Container(
                      height: 8,
                      width: 68,
                      alignment: Alignment.topCenter,
                      decoration: BoxDecoration(color: button_5, borderRadius: BorderRadius.circular(8)),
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

   createCampaignButton({required String title,required Function navigation}) {
     return viewModel.user.value.role == "CAMPAIGN_MANAGER"
         ? InkWell(
       onTap: ()=>navigation(),
       child: Container(
         decoration: BoxDecoration(color: base_blue, borderRadius: BorderRadius.circular(12)),
         padding: EdgeInsets.symmetric(horizontal: 8, vertical: 12),
         margin: EdgeInsets.only(bottom: 20,left: 16,right: 8),
         child: Row(
           mainAxisSize: MainAxisSize.min,
           mainAxisAlignment: MainAxisAlignment.center,
           children: [
             Text(
               title,
               style: titleStyle.copyWith(color: white),
             ),

           ],
         ),
       ),
     )
         : SizedBox();
   }
}

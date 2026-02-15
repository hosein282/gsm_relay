import 'package:eghame/utils/routing/navigation.dart';
import 'package:eghame/utils/widgets/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import '../../data/constants/constants.dart';
import '../../utils/widgets/appbar.dart';
import '../../utils/widgets/font_family.dart';
import '../../utils/widgets/modal.dart';
import '../../utils/widgets/row_detail.dart';
import '../../utils/widgets/text_styles.dart';
import 'home.dart';
import 'home_viewmodel.dart';

class ProfilePage extends StatelessWidget {
  ProfilePage({required this.viewModel, super.key});

  // Profile device;

  HomeViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height ,

      child: Stack(
        fit: StackFit.loose,
        children: [

          Container(
            height: 110,
            decoration: BoxDecoration(color: black),
            child: Stack(alignment: Alignment(0.0, -0.4),
              children: [
                Opacity(
                  opacity : 0.1,
                  child: Image.asset("asset/img/bg3.webp",width: 800,fit: BoxFit.cover,

                    alignment: Alignment(0, .14),
                  ),
                ),
                Text(
                  "حساب کاربری",
                  style: titleStyle.copyWith(fontSize: 24, color: Colors.white),
                ),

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
                Container(
                  alignment: Alignment.center,
                  height: MediaQuery.of(context).size.height*.8,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: white,

                  ),
                  clipBehavior: Clip.antiAlias,
                  margin: const EdgeInsets.symmetric(horizontal: 8),
                  padding:const  EdgeInsets.symmetric(horizontal: 8),
                  child:
                  viewModel.user.value.id == null?
                  ElevatedButton(
                      style: ButtonStyle(backgroundColor: WidgetStatePropertyAll<Color>(white_blue2)),
                      onPressed: () {
                        AppNavigation().goToLoginScreen();
                      },
                      child: Text(
                        "ورود به حساب کاربری",
                        style: titleStyle.copyWith(color: gr1),
                      )):
                  ListView(
                    shrinkWrap: true,
                    children: [

                      const SizedBox(height: 28,),
                      Container(
                        clipBehavior: Clip.antiAlias,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: grey,width: 1)
                        ),
                        child: Transform.translate(
                          offset: Offset(0.0, 8.0),
                          child: Transform.scale(
                              scale: 1.2,
                              child: Icon(Icons.person_rounded,size: 80,color: black,)),
                        ),
                      ),
                      buildRowDetail(desc: viewModel.user.value.phone ?? "-", title: "شماره همراه"),
                      buildRowDetail(desc: viewModel.user.value.fullName ?? "-", title: "نام و نام خانوادگی"),
                      buildRowDetail(desc: viewModel.user.value.nationalCode ?? "-", title: "کد ملی"),
                      buildRowDetail(desc: viewModel.user.value.groupName ?? "-", title: "نام گروه"),
                      buildRowDetail(desc: (state.firstWhere((e )=> (e)["id"] == (viewModel.user.value.state ??6))["name"] as String ?? "-"), title: "استان"),
                      buildRowDetail(desc: viewModel.user.value.province ?? "-", title: "شهر"),
                      buildRowDetail(
                          desc: (viewModel.user.value.role ?? "") == "USER"
                              ? "کاربر عادی"
                              : (viewModel.user.value.role ?? "") == "CAMPAIGN_MANAGER"
                                  ? "پرچمدار"
                                  : "مدیر",
                          title: "نوع عضویت"),
                      buildRowDetail(desc: viewModel.user.value.createdAt?.localDateTime() ?? "", title: "تاریخ عضویت"),
                      SizedBox(
                        height: 8,
                      ),
                      Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: ElevatedButton(
                            style: ButtonStyle(backgroundColor: WidgetStatePropertyAll<Color>(white_blue2)),

                            onPressed: () {
                              AppNavigation().goToProfileScreen();
                            },
                            child: Text(
                              "ویرایش حساب کاربری",
                              style: titleStyle.copyWith(color: button_5),
                            )),
                      ),
                      SizedBox(
                        height: 8,
                      ),
                      Padding(
                        padding: const EdgeInsets.all(12.0),

                        child: ElevatedButton(

                            style: ButtonStyle(backgroundColor: WidgetStatePropertyAll<Color>(white_blue2)),
                            onPressed: () {
                              viewModel.logout();
                            },
                            child: Text(
                              "خروج از حساب کاربری",
                              style: titleStyle.copyWith(color: gr3),
                            )),
                      )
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
          )
        ],
      ),
    );
  }
}

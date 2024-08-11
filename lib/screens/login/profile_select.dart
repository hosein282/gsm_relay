import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:gsm_relay/screens/login/login.dart';
import 'package:gsm_relay/utils/widgets/extensions.dart';
import 'package:gsm_relay/utils/widgets/font_family.dart';
import 'package:shamsi_date/shamsi_date.dart';

import '../../data/constants/constants.dart';
import '../../data/models/relay/profile.dart';
import '../../utils/widgets/logo.dart';
import '../home/home.dart';

class ProfileSelect extends StatelessWidget {
  ProfileSelect({required this.profiles, super.key});
  List<Profile> profiles;
  @override
  Widget build(BuildContext context) {
    TextStyle titleStyle = TextStyle(fontSize: 14, color: base);
    TextStyle descStyle = TextStyle(fontSize: 26, color: white, fontWeight: FontWeight.w900);
    return Scaffold(
        backgroundColor: white,
        body: Center(
            child: Stack(
              clipBehavior: Clip.none,
          alignment: Alignment.bottomCenter,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 70.0),
              child: buidLogoWidget(
                height: 100,
              ),
            ),
            TweenAnimationBuilder(
              curve: Curves.easeOut,
              tween: Tween<double>(
                begin:  MediaQuery.of(context).size.height ,
                end:  MediaQuery.of(context).size.height * .74
              ),
              duration: Duration(seconds: 1),
              builder: (context,v,w) {
                return Container(
                  width: MediaQuery.of(context).size.width,
                  height: v,
                  decoration: const BoxDecoration(
                      color: white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 10,
                        )
                      ],
                      borderRadius: BorderRadius.only(topLeft: Radius.circular(36), topRight: Radius.circular(36))),
                  child: Column(mainAxisAlignment: MainAxisAlignment.start, crossAxisAlignment: CrossAxisAlignment.center, children: [
                    const SizedBox(
                      height: 16,
                    ),
                    // const Text(
                    //   "انتخاب دستگاه",
                    //   style: TextStyle(fontSize: 24, color: black, fontFamily: "Shabnam_Bold"),
                    // ),
                    const SizedBox(
                      height: 8,
                    ),
                    ...profiles.map((e) {
                      return InkWell(
                        onTap: () {
                          Get.to(() => Home(
                                device: e,
                              ));
                        },
                        child: Container(
                          margin: const EdgeInsets.symmetric(vertical: 12),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20), color: blue,
                            //     boxShadow: const [
                            //   BoxShadow(
                            //     color: blue,
                            //     blurRadius: 10,
                            //   )
                            // ]
                          ),
                          height: 220,
                          width: 340,
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                          alignment: Alignment.center,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  PopupMenuButton(
                                    itemBuilder: (BuildContext context) {
                                      return [
                                        PopupMenuItem(
                                            onTap: () {
                                              viewModel.removeDeviceData(e.phone ?? "");
                                              profiles.removeWhere((l)=>e.phone == l.phone);


                                            },
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                const Icon(
                                                  Icons.delete_forever,
                                                  color: base,
                                                  size: 18,
                                                ),
                                                Text(
                                                  "حذف",
                                                  style: descStyle.copyWith(color: primary,fontSize: 14),
                                                ),
                                              ],
                                            ))
                                      ];
                                    },
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                    child: const Icon(
                                      Icons.more_vert,
                                      color: base,
                                      size: 24,
                                    ),
                                  ),
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Text("نام دستگاه", style: titleStyle),
                                      Text(e.name ?? "", style: descStyle.copyWith(fontSize: 24, fontWeight: FontWeight.w500)),
                                    ],
                                  ),
                                ],
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text("شماره سیم کارت", style: titleStyle),
                                  Text(e.phone?.localizePhone() ?? "", style: descStyle),
                                ],
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  // const SizedBox(),
                                  Expanded(
                                    flex: 1,
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      children: [
                                        Text(
                                          "آخرین بروزرسانی",
                                          style: titleStyle.copyWith(fontSize: 10, fontWeight: FontWeight.w600),
                                          textAlign: TextAlign.center,
                                        ),
                                        Text(e.lastUpdate?.localDateTime() ?? "-", style: titleStyle.copyWith(fontSize: 12), textAlign: TextAlign.center),
                                      ],
                                    ),
                                  ),
                                  Expanded(
                                    flex: 2,
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      children: [
                                        Text("تعداد ورودی", style: titleStyle),
                                        Text(e.inputs?.length.toString() ?? "0", style: descStyle),
                                      ],
                                    ),
                                  ),
                                  Expanded(
                                    flex: 1,
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      children: [
                                        Text("تعداد کلید", style: titleStyle),
                                        Text(e.relays?.length.toString() ?? "0", style: descStyle),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    }),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 24.0),
                      child: InkWell(
                          onTap: () {
                            Get.to(() => Login());
                          },
                          child: const Icon(
                            Icons.add_circle,
                            size: 60,
                            color: blue,
                          )),
                    )
                  ]),
                );
              }
            ),
          ],
        )));
  }
}

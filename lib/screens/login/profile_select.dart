import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gsm_relay/screens/login/login.dart';
import 'package:gsm_relay/utils/widgets/extensions.dart';
import 'package:shamsi_date/shamsi_date.dart';

import '../../data/constants/constants.dart';
import '../../data/models/relay/profile.dart';
import '../home/home.dart';

class ProfileSelect extends StatelessWidget {
  ProfileSelect({required this.profiles, super.key});
  List<Profile> profiles;
  @override
  Widget build(BuildContext context) {
    TextStyle titleStyle = TextStyle(fontSize: 16, color: black);
    TextStyle descStyle = TextStyle(fontSize: 14, color: dark_black);
    return Scaffold(
      backgroundColor: blue,
      body: Center(
        child: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.center, children: [
          const Text(
            "انتخاب دستگاه",
            style: TextStyle(fontSize: 32, color: primary, fontFamily: "Shabnam_Bold"),
          ),
          const SizedBox(
            height: 64,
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
                  borderRadius: BorderRadius.circular(24), color: base,
                  //     boxShadow: const [
                  //   BoxShadow(
                  //     color: blue,
                  //     blurRadius: 10,
                  //   )
                  // ]
                ),
                height: 220,
                width: 300,
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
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
                                    viewModel.removeDeviceData(e.phone??"");
                                  },
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      const Icon(
                                        Icons.delete_forever,
                                        color: Colors.red,
                                        size: 18,
                                      ),
                                      Text(
                                        "حذف",
                                        style: descStyle,
                                      ),
                                    ],
                                  ))
                            ];
                          },
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          child: const Icon(
                            Icons.more_vert,
                            color: black,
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
                    Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text("تعداد کلید", style: titleStyle),
                        Text(e.relays?.length.toString() ?? "0", style: descStyle),
                      ],
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text("آخرین بروزرسانی", style: titleStyle.copyWith(fontSize: 14)),
                        Text(e.lastUpdate?.localDateTime() ?? "-", style: descStyle),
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
                  color: black,
                )),
          )
        ]),
      ),
    );
  }
}

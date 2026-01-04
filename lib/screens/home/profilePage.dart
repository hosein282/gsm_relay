import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:gsm_relay/screens/home/home_viewmodel.dart';
import 'package:gsm_relay/screens/splash/splash.dart';
import 'package:gsm_relay/utils/widgets/extensions.dart';
import 'package:gsm_relay/utils/widgets/hint.dart';
import 'package:mqtt_client/mqtt_client.dart';

import '../../data/constants/constants.dart';
import '../../data/models/relay/profile.dart';
import '../../utils/widgets/font_family.dart';
import '../../utils/widgets/modal.dart';
import '../../utils/widgets/splash_route.dart';
import '../register_device/profile_select.dart';
import '../register_device/sim_register.dart';
import 'home.dart';

class ProfilePage extends StatelessWidget {
   ProfilePage({required this.viewModel,super.key});
   // Profile device;

HomeViewModel viewModel;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [

        Container(
          decoration: BoxDecoration(color: b3),
          child: Align(
            alignment: Alignment.centerRight,
            child: Padding(
              padding: const EdgeInsets.only(right: 16.0, top: 8, bottom: 8, left: 24),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Align(
                    alignment: Alignment.topCenter,
                    child: Icon(
                      Icons.electrical_services,
                      color: black,
                    ),
                  ),
                  Text("حساب کاربری", style: TextStyle(color: button_1, fontFamily: MyFont.bold), textDirection: TextDirection.rtl),
                ],
              ),
            ),
          ),
        ),
        ListView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          shrinkWrap: true,
          children: [
            buildRowDetail(title: "نام دستگاه", desc: viewModel.device.value.label ?? ""),
            buildRowDetail(title: "مدل", desc: viewModel.device.value.model ?? ""),
            buildRowDetail(title: "تعداد خروجی", desc: ((viewModel.device.value.outStates?.length??1)~/2).toString() ?? ""),
            buildRowDetail(title: "تعداد ورودی", desc: ((viewModel.device.value.inStates?.length??1)~/2).toString() ?? ""),
            buildRowDetail(title: "شماره سریال", desc: viewModel.device.value.mac ?? ""),
            buildRowDetail(title: "اپراتور", desc: viewModel.device.value.operator ?? "سیم ندارد"),
            buildRowDetail(title: "شماره سیم دستگاه", desc: viewModel.device.value.phone ?? "ثبت نشده"),
            buildRowDetail(
                title: "مالک دستگاه", desc: (viewModel.user.phone == viewModel.device.value.owner)? "خودم" :viewModel.device.value.owner??"",

            ),
            Divider(color: gradienr_1,height: 6,),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    viewModel.user.phone??"",
                    style: const TextStyle(color: black, fontSize: 16),
                    textDirection: TextDirection.rtl,
                  ),
                  const Text(
                    "شماره همراه حساب کاربری",
                    style: TextStyle(color: grey, fontSize: 12),
                    textDirection: TextDirection.rtl,
                  ),

                ],
              ),
            ),
            ElevatedButton(
              onPressed: () {
                viewModel.mqtt?.client.unsubscribe("sub/${viewModel.device.value.mac}");
                viewModel.mqtt?.client.disconnect();

                Get.delete<HomeViewModel>();
                MyRouter().routeIntro();
              },
              child: const Padding(
                padding: EdgeInsets.symmetric(vertical: 12.0),
                child: Text(
                  "مدیریت دستگاهها",
                  style: TextStyle(color: black, fontSize: 14),
                  textDirection: TextDirection.rtl,
                ),
              ),
            ),
           const SizedBox(height: 8),

            ElevatedButton(
              onPressed: () => viewModel.logOut(),
              child: const Text(
                "خروج از حساب کاربری",
                style: TextStyle(color: Colors.red, fontSize: 16),
                textDirection: TextDirection.rtl,
              ),
            ),
            const SizedBox(height: 48),
          ],
        ),
      ],
    );
  }
   Widget buildDeviceNameModal(BuildContext context) {
     return MyBottomSheet(
       title: "نام دستگاه",
       body: Column(
         children: [
           Stack(
             alignment: Alignment.center,
             children: [
               SizedBox(
                 width: 280,
                 child: TextFormField(
                   textAlign: TextAlign.right,
                   textAlignVertical: TextAlignVertical.top,
                   decoration: const InputDecoration(),
                   autofocus: true,
                   style: const TextStyle(fontSize: 20, color: button_1, fontWeight: FontWeight.w900),
                   controller: viewModel.deviceNameController,
                   onChanged: (value) {
                     if (value != (viewModel.device.value.label ?? "")) {
                       viewModel.labelIsEdited.value = true;
                     } else {
                       viewModel.labelIsEdited.value = false;
                     }
                   },
                 ),
               ),

             ],
           ),
           SizedBox(
             height: 24,
           ),
           buildInfo(text: "این نام فقط برای تشخیص دستگاه است و کاربرد دیگری ندارد"),
         ],
       ),
       onCloseTap: () {
         viewModel.labelIsEdited.value = false;
       },
       onSubmit: () {
         if (viewModel.isLoading.value) {
           return;
         }
         viewModel.editDeviceLabel(context);
       },
     );
   }
   Padding buildRowDetail({required String title, required String desc,String? hint}) {
    GlobalKey key = GlobalKey();
     return Padding(
       key: key,
       padding: const EdgeInsets.symmetric(vertical: 10.0),
       child: Row(
         mainAxisAlignment: MainAxisAlignment.spaceBetween,
         children: [
           Text(desc, style: TextStyle(color: grey, fontFamily: MyFont.bold), textDirection: TextDirection.rtl),
           Row(
             children: [
           if(hint!=null)Hint(hint: hint,parentKey: key,),
               Text(title, style: TextStyle(color: dark_black, fontFamily: MyFont.bold), textDirection: TextDirection.rtl),
             ],
           ),
         ],
       ),
     );
   }

   Container drawer(Size size) {
     return Container(
       color: base,
       width: 310,
       height: size.height,
       child: ListView(
         children: [
           Padding(
             padding: const EdgeInsets.only(top: 24, right: 10),
             child: Row(
               mainAxisAlignment: MainAxisAlignment.end,
               crossAxisAlignment: CrossAxisAlignment.end,
               children: [
                 /// name and refresh
                 Column(
                   crossAxisAlignment: CrossAxisAlignment.end,
                   children: [
                     Row(
                       children: [
                         Obx(
                               () => Text(
                             viewModel.device.value.label == null
                                 ? "دستگاه هوشمند"
                                 : viewModel.device.value.label!.isEmpty
                                 ? "دستگاه هوشمند"
                                 : viewModel.device.value.label!,
                             style: TextStyle(color: button_1, fontSize: 18, fontFamily: MyFont.bold),
                             textAlign: TextAlign.right,
                           ),
                         ),
                       ],
                     ),
                     SizedBox(
                       width: 240,
                       height: 16,
                       child: Row(
                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
                         children: [
                           GetBuilder<HomeViewModel>(
                               init: HomeViewModel(),
                               builder: (v) {
                                 return Text(viewModel.device.value.lastUpdate?.localDateTime() ?? "-",
                                     style: TextStyle(color: text, fontSize: 10), textDirection: TextDirection.rtl);
                               }),
                           InkWell(
                             onTap: () async {
                               // if (viewModel.device.value.setting != null && viewModel.device.value.setting!.callOnAlert != null) {
                               //   viewModel.selectedPage.value = 0;
                               // } else {
                               viewModel.updateDevice();
                               // await viewModel.syncDevice();

                               // viewModel.selectedPage.value = 0;
                               // }
                             },
                             child: Row(
                               children: [
                                 Text("بروزرسانی", style: TextStyle(color: text, fontSize: 10), textDirection: TextDirection.rtl),
                                 Icon(
                                   Icons.refresh,
                                   color: text,
                                   size: 20,
                                 )
                               ],
                             ),
                           )
                         ],
                       ),
                     ),
                   ],
                 ),

                 /// profile
                 InkWell(
                   onTap: () {
                     showModalBottomSheet(
                         context: Get.context!,
                         elevation: 20,
                         backgroundColor: white,
                         useSafeArea: true,
                         isScrollControlled: true,
                         builder: (context) {
                           return buildDeviceNameModal(context);
                         });
                   },
                   child: Container(
                       margin: EdgeInsets.only(left: 8),
                       decoration: BoxDecoration(shape: BoxShape.circle, color: black),
                       width: 52,
                       padding: EdgeInsets.all(8),
                       child: SvgPicture.asset(
                         'asset/img/person.svg',
                         width: 30,
                         height: 30,
                         color: white,
                       )),
                 ),
               ],
             ),
           ),
           menu_item("تنظیمات"),
           menu_item(" + ثبت دستگاه جدید"),
         ],
       ),
     );
   }

   Widget menu_item(String title) => InkWell(
     onTap: () {
       Get.to(() => SimRegister());
     },
     child: Padding(
       padding: const EdgeInsets.all(16.0),
       child: Text(
         title,
         style: TextStyle(fontSize: 20, color: dark_black),
         textDirection: TextDirection.rtl,
       ),
     ),
   );

}

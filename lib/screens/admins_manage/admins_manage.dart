import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:gsm_relay/screens/admins_manage/admins_manage_viewmodel.dart';
import 'package:gsm_relay/screens/home/home_viewmodel.dart';

import '../../data/constants/constants.dart';
import '../../utils/widgets/font_family.dart';
import '../../utils/widgets/hint.dart';
import '../../utils/widgets/modal.dart';
import '../../utils/widgets/text_styles.dart';
import '../home/home.dart';

class AdminsManage extends StatelessWidget {
   AdminsManage({required this.viewModel,super.key});
   HomeViewModel viewModel;
   final AdminsManageViewModel _viewModel = Get.put(AdminsManageViewModel());
  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (r,_){
        Get.delete<AdminsManageViewModel>();
      },
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: white,

          title: Align(
            alignment: Alignment.centerRight,
            child: Text(
              "مدیران دستگاه",
              style: TextStyle(fontSize: 16, fontFamily: MyFont.bold),
            ),
          ),
        ),

        body: SizedBox(
            height: MediaQuery.of(context).size.height - MediaQuery.of(context).padding.top,
            child:
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [

                Container(
                  width: MediaQuery.of(context).size.width*.97,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(color: white,
                      border: Border.all(color: gradienr_5),
                      borderRadius: BorderRadius.circular(35)
                  ),
                  child: TabBar(
                    enableFeedback: true,
                    automaticIndicatorColorAdjustment: false,
                    indicatorWeight: 1,
                    indicator: BoxDecoration(
                      color: button_1,
                      borderRadius:  BorderRadius.circular(24),
                      boxShadow: [BoxShadow(color: gradienr_1,blurRadius: 4,spreadRadius: 0.5)]
                      ,
                      // border: Border.all(color: black)
                    ),
                    onTap: (p) {
                      // viewModel.tabIndex.value = p;
                    },
                    // labelColor: black,
                    unselectedLabelColor: grey,
                    labelColor: base,
                    labelStyle: TextStyle(fontFamily: MyFont.bold),
                    overlayColor: const WidgetStatePropertyAll(base),
                    indicatorPadding: const EdgeInsets.symmetric(horizontal: 4,vertical: 4),
                    padding: const EdgeInsets.symmetric(horizontal: 0,vertical: 0),
                    dividerColor: Colors.transparent,
                    indicatorColor:black,
                    dividerHeight: 0,
                    // labelStyle: TextStyle(color: button_1, fontFamily: MyFont.bold),
                    // dividerColor: white,
                    indicatorSize: TabBarIndicatorSize.tab,
                    tabAlignment: TabAlignment.fill,
                    controller: _viewModel.tabController,
                    tabs:

                  [
                    Tab(child:  Row(
                      mainAxisAlignment: MainAxisAlignment.center,

                      children: [
                        Hint(hint:  "لیست شماره هایی که دستگاه از طریق سیم کارت بعنوان مدیر شناسایی می کند",iconColor: base2,),
                        Text("مدیران پیامکی")
                      ],
                    )),
                    Tab(child:  Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Hint(hint:  "برای ایجاد دسترسی به پنل این دستگاه از طریق اپلیکیشن، باید شماره همراه کاربر مورد نظر را به این لیست اضافه کنید",iconColor: base2,),
                        Text("مدیران اینترنتی")
                      ],
                    )),
                    // Tab(text:   "مدیران پیامکی دستگاه",),
                    // Tab(text:  "مدیران اینترنتی دستگاه",),
                  ],

                  ),
                ),
                Expanded(
                  child: TabBarView(
                      controller: _viewModel.tabController,

                      children: [
                        // gsm admins
                    ListView.builder(
                      padding: EdgeInsets.symmetric(vertical: 8),
                      shrinkWrap: true,
                      itemCount: viewModel.device.value.admins?.length ?? 0,
                      itemBuilder: (BuildContext context, int index) {
                        var item = viewModel.device.value.admins?[index];
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Text(
                                  "${index + 1}",
                                  style: const TextStyle(fontSize: 14),
                                  textDirection: TextDirection.ltr,
                                ),
                                Text(
                                  ": ${item != null && item.isNotEmpty ? item : "----------"}",
                                  style: TextStyle(fontSize: 14),
                                  textDirection: TextDirection.ltr,
                                ),
                              ],
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                IconButton(
                                    onPressed: () {
                                      showModalBottomSheet(
                                          context: context,
                                          elevation: 20,
                                          isScrollControlled: true,
                                          backgroundColor: white,
                                          builder: (context) {
                                            return buildAdminPhoneModal(context, index);
                                          });
                                    },
                                    icon: const Icon(
                                      Icons.add,
                                      color: Colors.green,
                                    )),
                                IconButton(
                                    onPressed: () {
                                      viewModel.getAdminsPhones(index: index);
                                    },
                                    icon: const Icon(
                                      Icons.delete,
                                      color: Colors.red,
                                    )),
                              ],
                            ),
                          ],
                        );
                      },
                    ),

                    //net admins
                    Obx(()=>
                    _viewModel.isLoading.value?
                        Center(child: CircularProgressIndicator.adaptive()):
                        ListView.builder(
                          padding: EdgeInsets.symmetric(vertical: 8),
                          shrinkWrap: true,
                          itemCount: _viewModel.netAdmins.length+1,
                          itemBuilder: (c,index){
                            if(index == _viewModel.netAdmins.length){
                              return  InkWell(
                                onTap: (){
                                  showModalBottomSheet(
                                      context: context,
                                      elevation: 20,
                                      isScrollControlled: true,
                                      backgroundColor: white,
                                      builder: (context) {
                                        return buildNetAdminPhoneModal(context);
                                      });
                                },
                                child: Container(

                                  decoration: BoxDecoration(color: black.withAlpha(50),borderRadius: BorderRadius.circular(24),),
                                  alignment: Alignment.center,
                                  height: 72,
                                  margin: EdgeInsets.symmetric(horizontal: 16,vertical: 8),
                                  padding: EdgeInsets.symmetric(horizontal: 16),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(Icons.add,color: black,size: 24,),
                                      Text(
                                        "افزودن یک شماره",
                                        style: descStyle.copyWith(color: black, fontSize: 10),
                                      ),
                                    ],
                                  )),
                              );
                            }
                            return Container(
                              decoration: BoxDecoration(color: black,borderRadius: BorderRadius.circular(24),),
                            alignment: Alignment.center,
                            height: 72,
                            margin: EdgeInsets.symmetric(horizontal: 16,vertical: 8),
                            padding: EdgeInsets.symmetric(horizontal: 16),

                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  PopupMenuButton(
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                    child: const Icon(
                                      Icons.more_vert,
                                      color: base,
                                      size: 24,
                                    ),
                                    itemBuilder: (BuildContext c){
                                    return [PopupMenuItem(
                                        onTap: () {
                                          _viewModel.deleteDeviceShare(_viewModel.netAdmins[index].shared_with_user_phone??"");
                                        },
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            const Icon(
                                              Icons.delete_forever,
                                              color: primary,
                                              size: 18,
                                            ),
                                            Text(
                                              "حذف",
                                              style: descStyle.copyWith(color: primary, fontSize: 14),
                                            ),
                                          ],
                                        ))];

                                  }, ),
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Text("شماره همراه کاربر",style: TextStyle(color: base,fontSize: 12),),
                                      Text(_viewModel.netAdmins[index].shared_with_user_phone??"",style: TextStyle(color: base,fontSize: 14),),
                                    ],
                                  ),
                                ],
                              ),
                          );}) ,
                    )
                  ]),
                ),







              ],
            ),

        ),
        persistentFooterButtons:[             buildInfo(text: "با افزودن شماره مدیر، کاربر مورد نظر اجازه کنترل دستگاه شما را خوهد داشت ",)],

      ),
    );
  }


   Widget buildAdminPhoneModal(BuildContext context, int index) {
     return MyBottomSheet(
       title: "ثبت شماره مدیر ",
       body: Column(
         children: [
           Stack(
             alignment: Alignment.center,
             children: [
               Padding(
                 padding: const EdgeInsets.symmetric(vertical: 4.0),
                 child: Stack(
                   alignment: Alignment.center,
                   children: [
                     Container(
                       width: 300,
                       height: 68,
                       child: Directionality(
                         textDirection: TextDirection.rtl,
                         child: TextFormField(
                           controller: viewModel.phoneController,
                           keyboardType: TextInputType.phone,
                           textAlign: TextAlign.center,
                           style: TextStyle(
                             fontSize: 16,
                             color: grey,
                           ),
                           onChanged: (value) {},
                           maxLength: 11,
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
                             hintText: "09123456789",
                             //make hint text
                             hintStyle: TextStyle(
                               color: Colors.black26,
                               fontSize: 16,
                               fontFamily: MyFont.regular,
                               fontWeight: FontWeight.w400,
                             ),
                             //create lable
                             labelText: "شماره سیمکارت",

                             //lable style
                             labelStyle: TextStyle(
                               color: grey,
                               fontSize: 16,
                               fontFamily: MyFont.regular,
                               fontWeight: FontWeight.w400,
                             ),
                           ),
                         ),
                       ),
                     ),
                   ],
                 ),

                 // Text(
                 //   viewModel.device.relays![selectedRelay].label ?? "",
                 //   style: const TextStyle(fontSize: 32, color: primary),
               ),
             ],
           ),
           SizedBox(
             height: 24,
           ),
         ],
       ),
       onCloseTap: () {
         viewModel.phoneController.clear();
         Navigator.pop(context);
       },
       onSubmit: () {
       if(kDebugMode)  print(viewModel.phoneController.text);
         if (viewModel.isLoading.value) {
           return;
         }
         if (viewModel.phoneController.text.length == 11 ) {
           String phone = "+98${viewModel.phoneController.text.substring(1)}";
           viewModel.getAdminsPhones(index: index, phone: phone);
           viewModel.phoneController.clear();

         }

         Navigator.pop(context);

         // viewModel.editLabel(selectedRelay);
       },
     );
   }

   Widget buildNetAdminPhoneModal(BuildContext context) {
     return MyBottomSheet(
       title: "ثبت مدیر جدید ",
       body: Column(
         children: [
           Stack(
             alignment: Alignment.center,
             children: [
               Padding(
                 padding: const EdgeInsets.symmetric(vertical: 4.0),
                 child: Stack(
                   alignment: Alignment.center,
                   children: [
                     Container(
                       width: 300,
                       height: 68,
                       child: Directionality(
                         textDirection: TextDirection.rtl,
                         child: TextFormField(
                           textAlign: TextAlign.center,
                           textDirection: TextDirection.ltr,
                           textInputAction: TextInputAction.next,
                           controller: _viewModel.phoneController,
                           keyboardType: TextInputType.phone,
                           style: const TextStyle(
                             fontSize: 16,
                             color: grey,
                           ),
                           onChanged: (value) {},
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
                             hintText: "09121234567",
                             //make hint text
                             hintStyle: TextStyle(
                               color: Colors.black26,
                               fontSize: 16,
                               fontFamily: MyFont.regular,
                               fontWeight: FontWeight.w400,
                             ),
                             //create lable
                             labelText: "شماره همراه",

                             //lable style
                             labelStyle: TextStyle(
                               color: grey,
                               fontSize: 16,
                               fontFamily: MyFont.regular,
                               fontWeight: FontWeight.w400,
                             ),
                           ),
                         ),
                       ),
                     ),
                   ],
                 ),
                 // Text(
                 //   viewModel.device.relays![selectedRelay].label ?? "",
                 //   style: const TextStyle(fontSize: 32, color: primary),
               ),
             ],
           ),
           SizedBox(
             height: 24,
           ),
           buildInfo(
             text: "کاربر مورد نظر با نصب اپلیکیشن VIIO امکان دسترسی به دستگاه شما را خواهد داشت",
             color: grey,
             icon: Icons.warning_amber_rounded,
           ),
           SizedBox(
             height: 24,
           ),
         ],
       ),
       onCloseTap: () {
         _viewModel.phoneController.clear();
         Navigator.pop(context);
       },
       onSubmit: () {
       if(kDebugMode)  print(_viewModel.phoneController.text);
         if (viewModel.isLoading.value) {
           return;
         }
         _viewModel.addMyDeviceShare(_viewModel.phoneController.text,viewModel.device.value.id??-1);

         _viewModel.phoneController.clear();

         Navigator.pop(context);

         // viewModel.editLabel(selectedRelay);
       },
     );
   }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter/foundation.dart';

import '../../data/constants/constants.dart';
import '../../utils/widgets/dialog.dart';
import '../../utils/widgets/font_family.dart';
import '../../utils/widgets/modal.dart';
import '../home/home.dart';
import '../home/home_viewmodel.dart';

class RemoteManage extends StatelessWidget {
  RemoteManage({required this.viewModel, super.key});
  HomeViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: white,
        title: Align(
          alignment: Alignment.centerRight,
          child: Text(
            " مدیریت ریموت ها",
            style: TextStyle(fontSize: 16, fontFamily: MyFont.bold),
          ),
        ),
      ),
      body: SizedBox(
        height: MediaQuery.of(context).size.height - MediaQuery.of(context).padding.top,
        child: Obx(
          () => viewModel.rfList.isEmpty
              ? const Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.settings_remote_rounded,
                        color: gradienr_1,
                        size: 60,
                      ),
                      SizedBox(
                        height: 16,
                      ),
                      Text(
                        "هیچ ریموتی ثبت نشده",
                        style: TextStyle(color: grey),
                      ),
                    ],
                  ),
                )
              : ListView.builder(
                  itemCount: viewModel.rfList.length,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemBuilder: (c, i) {
                    return Stack(
                      children: [
                        Container(
                          alignment: Alignment.center,
                          padding: EdgeInsets.symmetric(horizontal: 16),
                          height: 74,
                          decoration: BoxDecoration(color: black, borderRadius: BorderRadius.circular(4)),
                          child: Row(

                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              InkWell(
                                  onTap: () {
                                    CustomDialog(
                                            title: 'حذف ریموت',
                                            subTitle: 'آیا از حذف ریموت اطمینان دارید؟',
                                            proceedCallBack: () {
                                              viewModel.removeRfGroup(i);
                                            },
                                            pText: "حذف",
                                            pColor: Colors.redAccent,
                                            cancelCallBack: () => Get.back(),
                                            cText: 'انصراف')
                                        .onWillPop();
                                  },
                                  child: const Icon(
                                    Icons.delete_forever_sharp,
                                    color: base,
                                    size: 20,
                                  )),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Text(
                                    "عنوان ",
                                    style: TextStyle(
                                      color: base,
                                    ),
                                    textDirection: TextDirection.rtl,
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(right:26.0),
                                    child: Text(
                                      "${viewModel.rfList[i].isNotEmpty ? viewModel.rfList[i].capitalize : "ریموت ${i + 1}"}",
                                      style: TextStyle(color: base,
                                          fontFamily: MyFont.bold,
                                        fontSize: 16

                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        Positioned(
                            top: 10,
                            right: 10,
                            child: Icon(Icons.settings_remote_rounded,size: 80,color: base.withAlpha(20),)),

                      ],
                    );
                  },
                ),
        ),
      ),
      persistentFooterButtons:[             buildInfo(text: 'ریموت های 433Mhz با دستگاه شما سازگار است',)],

      floatingActionButton: FloatingActionButton(
          backgroundColor: base,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
          child: const Icon(
            Icons.add,
            color: black,
            size: 34,
          ),
          onPressed: () {
            showModalBottomSheet(
                context: context,
                elevation: 20,
                isScrollControlled: true,
                backgroundColor: white,
                builder: (context) {
                  return buildAdminPhoneModal(context);
                });
          }),
    );
  }

  Widget buildAdminPhoneModal(BuildContext context) {
    return MyBottomSheet(
      title: "ثبت ریموت جدید ",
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
                          controller: viewModel.labelController,
                          keyboardType: TextInputType.text,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 16,
                            color: grey,
                          ),
                          onChanged: (value) {},
                          maxLength: 8,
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
                            hintText: "ریموت 1",

                            //make hint text
                            hintStyle: TextStyle(
                              color: Colors.black26,
                              fontSize: 16,
                              fontFamily: MyFont.regular,
                              fontWeight: FontWeight.w400,
                            ),
                            //create lable
                            labelText: "نام دلخواه",
                            alignLabelWithHint: true,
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
            text: "بعد از زدن دکمه ذخیره، با کمک نمایشگر دستگاه دکمه های ریموت را روی خروجی مورد نظر ثبت کنید",
            color: grey,
            icon: Icons.warning_amber_rounded,
          ),
        ],
      ),
      onCloseTap: () {
        viewModel.labelController.clear();
        Navigator.pop(context);
      },
      onSubmit: () {
      if(kDebugMode)  print(viewModel.labelController.text);
        if (viewModel.isLoading.value) {
          return;
        }
        viewModel.addRemote(label: viewModel.labelController.text);

        viewModel.labelController.clear();

        Navigator.pop(context);

        // viewModel.editLabel(selectedRelay);
      },
    );
  }
}

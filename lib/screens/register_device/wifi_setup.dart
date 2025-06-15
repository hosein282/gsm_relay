import 'dart:ffi';
import 'dart:math';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:gsm_relay/screens/register_device/wifi_setup_viewmodel.dart';
import 'package:gsm_relay/utils/widgets/snack_bar.dart';
import 'package:wifi_scan/wifi_scan.dart';
import '../../data/constants/constants.dart';
import '../../data/models/relay/model.dart';
import '../../data/models/relay/wifi.dart';
import '../../utils/widgets/bottom_button.dart';
import '../../utils/widgets/modal.dart';
import '../home/home.dart';

class WifiRegister extends StatelessWidget {
  WifiRegister({required this.deviceModel, super.key,this.isUpdate});
  bool? isUpdate ;
  Model deviceModel;
  WifiRegisterViewmodel viewModel = Get.put(WifiRegisterViewmodel());
  @override
  Widget build(BuildContext context) {
    viewModel.isUpdate= isUpdate??false;
    return PopScope(
      onPopInvokedWithResult: (_,a){
        print(a);
        Get.delete<WifiRegisterViewmodel>();
      },
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        body: Center(
          child: ListView(
            children: [
              SizedBox(
                height: MediaQuery.of(context).size.height - 80 - MediaQuery.of(context).viewInsets.bottom,
                child: Column(
                  children: [
                    Expanded(
                      child: Column(
                        children: [
                          const Padding(
                            padding: EdgeInsets.only(top: 60.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  "اتصال دستگاه",
                                  style: TextStyle(color: dark_black, fontSize: 16),
                                ),
                              ],
                            ),
                          ),
                          Obx(
                            () => viewModel.state.value == WifiSearchState.searching
                                ?  GetBuilder(
                              init: WifiRegisterViewmodel(),
                                  builder: (v) {
                                    return Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        const SizedBox(height: 260,),
                                        Transform.translate(
                                            offset: Offset(cos(viewModel.animation?.value??0.0)*10,sin(viewModel.animation?.value??0)*10),
                                            child: const Icon(Icons.search,size: 80,color: black,)),
                                      ],
                                    );

                                    //   Transform.translate(
                                    // offset: Offset(sin((viewModel.animation?.value??0.0))*10,-cos((viewModel.animation?.value??0.0))*10),
                                    // child: SizedBox(height: 340, child:   Icon(Icons.search,size: 120,color: button_1,)));
                                  }
                                )
                                :

                                /// Send First API
                                viewModel.state.value == WifiSearchState.connecting
                                    ? Column(
                                        children: [
                                          const SizedBox(
                                              height: 300,
                                              child: Icon(
                                                Icons.wifi_protected_setup,
                                                size: 80,
                                                color: button_1,
                                              )),
                                          Obx(
                                            () => Stack(
                                              children: [
                                                Container(
                                                  margin: EdgeInsets.symmetric(vertical: 16),
                                                  width: 300,
                                                  height: 4,
                                                  decoration: BoxDecoration(color: Colors.black12, borderRadius: BorderRadius.circular(12)),
                                                ),
                                                AnimatedContainer(
                                                  duration: Duration(seconds: 1),
                                                  margin: EdgeInsets.symmetric(vertical: 16),
                                                  width: (viewModel.progress.value * 300) / 7,
                                                  height: 4,
                                                  decoration: BoxDecoration(color: Colors.blue, borderRadius: BorderRadius.circular(12)),
                                                ),
                                              ],
                                            ),
                                          )
                                        ],
                                      )
                                    : viewModel.state.value == WifiSearchState.found
                                        ? Container(
                                            padding: EdgeInsets.symmetric(horizontal: 16,vertical: 24),
                                            height: 340,
                                            child: ListView.separated(
                                              separatorBuilder: (i, c) {
                                                return Divider();
                                              },
                                              padding: EdgeInsets.symmetric(horizontal: 20),
                                              shrinkWrap: true,
                                              itemCount: viewModel.list.length,
                                              itemBuilder: (context, index) {
                                                return InkWell(
                                                  onTap: () {
                                                    final item = viewModel.list[index];
                                                    showModalBottomSheet(
                                                        context: context,
                                                        elevation: 20,
                                                        backgroundColor: white,
                                                        useSafeArea: true,
                                                        isScrollControlled: true,
                                                        builder: (context) {
                                                          return selectWifiForDevice(context, item);
                                                        });
                                                  },
                                                  child: SizedBox(
                                                      height: 46,
                                                      child: Row(
                                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                        children: [
                                                          Text(
                                                            viewModel.list[index].ssid ?? "",
                                                            style: TextStyle(color: button_4),
                                                            textAlign: TextAlign.center,
                                                          ),
                                                          Icon(
                                                            viewModel.list[index].level < -80
                                                                ? Icons.network_wifi_1_bar_rounded
                                                                : viewModel.list[index].level < -70
                                                                    ? Icons.network_wifi_2_bar_rounded
                                                                    : viewModel.list[index].level < -60
                                                                        ? Icons.network_wifi_3_bar_rounded
                                                                        : Icons.network_wifi_sharp,
                                                            color: black,
                                                          )
                                                        ],
                                                      )),
                                                );
                                              },
                                            ),
                                          )
                                        : const SizedBox(),
                          ),
                        ],
                      ),
                    ),
                    Column(
                      children: [
                        // BottomButton(
                        //     title: "اتصال تست",
                        //     minWidth: 320,
                        //     onPressed: () async {
                        //       viewModel.internetListener();
                        //       viewModel.addDevice("D8:13:2A:7F:A2:29", Model(name: "G84-TR"));
                        //       // bool connected = await WiFiForIoTPlugin.findAndConnect( "DSL_7884_6035",password: "Ib6861946");
                        //       // bool connected = await WiFiForIoTPlugin.connect(
                        //       //    "DSL_7884_6035",
                        //       //    password: "Ib6861946",
                        //       //  );
                        //       // if(connected)print("CONNECTEDDDDDD");
                        //     }),
                        const SizedBox(
                          height: 16,
                        ),
                        BottomButton(
                            title: "جستجو",
                            minWidth: 320,
                            isLoading: viewModel.isLoading.value,
                            onPressed: () {
                              // Get.back();
                              // viewModel.addDevice("D7:13:2A:7F:A2:28");
                              viewModel.startScan();
                            }),
                        const SizedBox(
                          height: 16,
                        ),
                      ],
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget selectWifiForDevice(BuildContext context, WiFiAccessPoint device) {
    Rx<String> selected = "".obs;
    return MyBottomSheet(
      title: "انتخاب مودم",
      body: Column(
        children: [
          buildInfo(hPadding: 16, text: "دستگاه مودم خود را جهت اتصال به اینترنت انتخاب و ارسال را بزنید"),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: [
                Obx(
                  () => selected.value.isNotEmpty
                      ? SizedBox(
                          height: 38,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(left: 16.0,right: 8.0),
                                    child: Icon(Icons.wifi,color: grey,size: 16,),
                                  ),
                                  Text(
                                    selected.value ?? "",
                                    style: TextStyle(color: button_4),
                                    textAlign: TextAlign.center,
                                  ),
                                ],
                              ),
                              InkWell(
                                  onTap: () {
                                    selected.value = "";
                                  },
                                  child: Icon(Icons.close, color: Colors.red))
                            ],
                          ))
                      : SizedBox(
                          height: 140,
                          child: ListView.builder(
                            shrinkWrap: true,
                            itemCount: viewModel.fullList.length,
                            itemBuilder: (context, index) {
                              return InkWell(
                                onTap: () {
                                  selected.value = viewModel.fullList[index].ssid;
                                },
                                child: SizedBox(
                                    height: 46,
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          viewModel.fullList[index].ssid ?? "",
                                          style: TextStyle(color: button_4),
                                          textAlign: TextAlign.center,
                                        ),
                                        Icon(
                                          viewModel.fullList[index].level < -80
                                              ? Icons.network_wifi_1_bar_rounded
                                              : viewModel.fullList[index].level < -70
                                                  ? Icons.network_wifi_2_bar_rounded
                                                  : viewModel.fullList[index].level < -60
                                                      ? Icons.network_wifi_3_bar_rounded
                                                      : Icons.network_wifi_sharp,
                                          color: grey,
                                        )
                                      ],
                                    )),
                              );
                            },
                          ),
                        ),
                ),
                SizedBox(
                  height: 16,
                ),
                SizedBox(
                  height: 48,
                  child: TextFormField(
                    textAlign: TextAlign.left,
                    textAlignVertical: TextAlignVertical.top,
                    decoration: InputDecoration(
                      prefixIcon: Icon(Icons.lock,color: grey,size: 16,),
                        hintText: "رمز وایفای",
                        hintStyle: TextStyle(fontSize: 16, color: grey),
                        contentPadding: EdgeInsets.all(12),
                    ),
                    style: const TextStyle(fontSize: 16, color: sharp),
                    controller: viewModel.wifiPasswordController,
                    onChanged: (value) {},
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(
            height: 24,
          ),
        ],
      ),
      onCloseTap: () {},
      onSubmit: () {
        if (selected.value.isEmpty) {
          CustomSnackBar(status: SnackStatus.error, text: "یکی از گزینه ها را انتخاب نمایید");
          return;
        }
        if (viewModel.wifiPasswordController.text.isEmpty) {
          CustomSnackBar(status: SnackStatus.error, text: "رمز را وارد نمایید");
          return;
        }

        final net = Wifi(ssid: selected.value, password: viewModel.wifiPasswordController.text);
        Navigator.pop(context);
        if(isUpdate??false){
          viewModel.connectWifi(device, net, deviceModel);

        }else{
          showModalBottomSheet(
              context: context,
              elevation: 20,
              backgroundColor: white,
              useSafeArea: true,
              isScrollControlled: true,
              builder: (context) {
                if(deviceModel.name == null){
                }
                return formInputs(context, device, net, deviceModel);
              });
        }

      },
      submit: "ادامه",
    );
  }

  formInputs(BuildContext context, WiFiAccessPoint device, Wifi net, Model deviceModel) {
    return MyBottomSheet(
        title: 'تنظیمات اولیه',
        body: Column(
          children: [
            buildInfo(hPadding: 16, text: "بهتر است یک نام دلخواه برای دستگاه خود انتخاب نمایید"),
            const SizedBox(
              height: 24,
            ),
            SizedBox(
              height: 60,
              child: Directionality(
                textDirection: TextDirection.rtl,
                child: TextFormField(

                  textAlign: TextAlign.center,
                  textAlignVertical: TextAlignVertical.top,
                  textDirection: TextDirection.rtl,
                  decoration: InputDecoration(
                    label: Text('نام دستگاه'),

                      hintText: "نام دستگاه (مثلا : ویلا)",
                      hintStyle: TextStyle(fontSize: 16, color: grey),
                      contentPadding: EdgeInsets.all(12),
                      border: OutlineInputBorder()),
                  style: const TextStyle(fontSize: 16, color: sharp),
                  controller: viewModel.deviceLabelController,
                  onChanged: (value) {},
                ),
              ),
            ),
            const SizedBox(
              height: 24,
            ),
            buildInfo(hPadding: 16, text: "در صورتیکه در دستگاه خود سیم کارت قرار داده اید شماره آن را وارد نمایید"),
            const SizedBox(
              height: 24,
            ),
            SizedBox(
              height: 60,
              child: Directionality(
                textDirection: TextDirection.rtl,
                child: TextFormField(
                  textAlign: TextAlign.center,
                  textInputAction: TextInputAction.done,
                  textDirection: TextDirection.ltr,
                  maxLength: 13,
                  keyboardType: TextInputType.phone,
                  textAlignVertical: TextAlignVertical.top,
                  decoration: InputDecoration(
                      counter: SizedBox(),
                      label: Text('شماره سیم کارت'),

                      hintText: "شماره سیم کارت دستگاه",
                      hintStyle: TextStyle(fontSize: 16, color: grey),
                      contentPadding: EdgeInsets.all(12),
                      border: OutlineInputBorder()),
                  style: const TextStyle(fontSize: 16, color: sharp),
                  controller: viewModel.devicePhoneController,
                  onChanged: (value) {},
                ),
              ),
            ),
          ],
        ),
        onSubmit: () {
          Navigator.pop(context);
          viewModel.connectWifi(device, net, deviceModel);
        });
  }
}

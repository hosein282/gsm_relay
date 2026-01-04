import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:esp_smartconfig/esp_smartconfig.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get/get_rx/get_rx.dart';
import 'package:get_storage/get_storage.dart';
import 'package:gsm_relay/screens/splash/splash.dart';
import 'package:gsm_relay/utils/widgets/api_result.dart';
import 'package:gsm_relay/utils/widgets/dialog.dart';
import 'package:gsm_relay/utils/widgets/modal.dart';
import 'package:http/http.dart' as http;
import 'package:dio/dio.dart' as dio;

import 'package:permission_handler/permission_handler.dart';
import 'package:wifi_iot/wifi_iot.dart';
import 'package:wifi_scan/wifi_scan.dart';

import '../../data/constants/constants.dart';
import '../../data/models/relay/model.dart';
import '../../data/models/relay/profile.dart';
import '../../data/models/relay/wifi.dart';
import '../../data/models/user/user.dart';
import '../../data/repo/local/local_source_application_impl.dart';
import '../../data/repo/remote/api_constants.dart';
import '../../data/repo/remote/remote_repository_impl.dart';
import '../../main.dart';
import '../../utils/widgets/snack_bar.dart';
import '../../utils/widgets/splash_route.dart';
import '../home/home.dart';
import 'sim_register.dart';

class WifiRegisterViewmodel extends GetxController with GetSingleTickerProviderStateMixin {
  RemoteRepositoryImpl remoteRepository = Get.find(tag: "remote");
  LocalRepositoryApplicationImpl localRepository = Get.find(tag: "application");

  RxBool isLoading = false.obs;
  RxBool isConnecting = false.obs;
  RxBool isConnected = false.obs;
  bool isUpdate = false;

  bool useWifi = false;

  Rx<WifiSearchState> state = WifiSearchState.searching.obs;

  RxInt progress = 0.obs; // 0 to 8

  User? user;

  TextEditingController wifiPasswordController = TextEditingController();
  TextEditingController deviceLabelController = TextEditingController();
  TextEditingController devicePhoneController = TextEditingController();

  RxList<WiFiAccessPoint> list = <WiFiAccessPoint>[].obs;
  RxList<WiFiAccessPoint> fullList = <WiFiAccessPoint>[].obs;
  List<String> deviceSSID = [];
  // Animation<double> iconAnimation= AnimationController(vsync: this);
  StreamSubscription<List<ConnectivityResult>>? subscription;
  StreamSubscription<List<WiFiAccessPoint>>? subscriptionScan;

  Animation<double>? animation;
  late AnimationController controller;
  int randX = 10;
  int randY = -5;

  // final provisioner = Provisioner.espTouch();

  @override
  void onReady() {
    // TODO: implement onReady
    super.onReady();

    // internetListener();
    controller = AnimationController(vsync: this, duration: Duration(seconds: 3));
    animation = Tween<double>(begin: 0, end: 6.28319).animate(controller)
      ..addListener(() {
        if (controller.isCompleted) {
          randX = -20 + Random().nextInt(20);
          randY = -16 + Random().nextInt(18);
          // print(randX);
          // print(randY);
          controller.repeat();
        }
        update();
      });

    controller.forward();

    user = localRepository.getUser();
    startScan();
    internetListener();
  }

  @override
  onClose() {
    timer.cancel();
    controller.dispose();
    subscription?.cancel();
    subscriptionScan?.cancel();
    super.onClose();
  }

  late Timer timer;

  internetListener() async {
    // Received changes in available connectivity types!
    final List<ConnectivityResult> connectivityResult = await (Connectivity().checkConnectivity());

// This condition is for demo purposes only to explain every connection type.
// Use conditions which work for your requirements.
//   if(kDebugMode)  print(connectivityResult);
    if (connectivityResult.contains(ConnectivityResult.mobile)) {
      // Mobile network available.
    } else if (connectivityResult.contains(ConnectivityResult.wifi)) {
      useWifi = true;
      // Wi-fi is available.
      // Note for Android:
      // When both mobile and Wi-Fi are turned on system will return Wi-Fi only as active network type
    } else if (connectivityResult.contains(ConnectivityResult.ethernet)) {
      // Ethernet connection available.
    } else if (connectivityResult.contains(ConnectivityResult.vpn)) {
      // Vpn connection active.
      // Note for iOS and macOS:
      // There is no separate network interface type for [vpn].
      // It returns [other] on any device (also simulator)
    } else if (connectivityResult.contains(ConnectivityResult.bluetooth)) {
      // Bluetooth connection available.
    } else if (connectivityResult.contains(ConnectivityResult.other)) {
      // Connected to a network which is not in the above mentioned networks.
    } else if (connectivityResult.contains(ConnectivityResult.none)) {
      // No available network types
    }
  }

  void startScan() async {
    if (!await WiFiForIoTPlugin.isEnabled()) {
      await WiFiForIoTPlugin.setEnabled(true, shouldOpenSettings: true);
    }
    isConnecting.value = false;
    state.value = WifiSearchState.searching;
    // check platform support and necessary requirements
    final can = await WiFiScan.instance.canStartScan(askPermissions: true);
    if (can == CanStartScan.noLocationPermissionDenied) {
    } else if (can == CanStartScan.yes) {
      isLoading.value = true;
      WiFiScan.instance.startScan();

      timer = Timer.periodic(Duration(seconds: 5), (t) async {
        // final isScanning = await WiFiScan.instance.startScan();
        isLoading.value = true;

        // final temp = await WiFiScan.instance.getScannedResults();
        subscriptionScan = WiFiScan.instance.onScannedResultsAvailable.listen((temp) {
          fullList.clear();
          list.clear();
          fullList.addAll(temp);
          fullList.sort((a, b) => b.level.compareTo(a.level));

          temp.forEach((e) => print(e.ssid));
          for (var e in temp) {
            if (e.ssid.isNotEmpty && e.ssid.contains("VIIO-")) {
              list.add(e);
              fullList.remove(e);
              isLoading.value = false;
              subscriptionScan?.cancel();
            }
          }
          // subscriptionScan?.cancel();
          // isLoading.value = false;
          if (list.isNotEmpty) {
            state.value = WifiSearchState.found;
          }
        });
      });
    }
    //  list.value = await WiFiForIoTPlugin.loadWifiList();
  }

  Wifi prevWifi = Wifi();

  // connectWifi(WiFiAccessPoint device, Wifi wifi, Model deviceModel) async {
  //   state.value = WifiSearchState.connecting;
  //   subscription?.cancel();
  //   subscriptionScan?.cancel();
  //   prevWifi = wifi;
  //   progress.value = 1;
  //   timer.cancel();
  //   provisioner.listen((response) {
  //     print("esptouch V2 connected $response");
  //     var data = {"mac": response.bssidText};
  //
  //     if (isUpdate) {
  //       updateDevice(response.bssidText);
  //     } else {
  //       addDevice(response.bssidText, deviceModel);
  //     }
  //   });
  //   try {
  //     await provisioner.start(ProvisioningRequest.fromStrings(
  //       ssid: wifi.ssid ?? "",
  //       // bssid: wifi.bssid??"", // Optional
  //       password: wifi.password,
  //     ));
  //     await Future.delayed(Duration(seconds: 10));
  //   } catch (e) {
  //     print(e);
  //   }
  // }
  connectWifi(WiFiAccessPoint device, Wifi wifi, Model deviceModel) async {
    state.value = WifiSearchState.connecting;

    subscription?.cancel();
    subscriptionScan?.cancel();

    prevWifi = wifi;
    final selectedWifi = fullList.firstWhere((w) => w.ssid == wifi.ssid);

    progress.value = 1;
    timer.cancel();

    if (await WiFiForIoTPlugin.getSSID() != device.ssid) {
      await WiFiForIoTPlugin.disconnect();
    }
    for (int i = 0; i < 3; i++) {
      // print("try ${i + 1} to connect to ${device.ssid}");
      isConnecting.value = true;
      var connected = await WiFiForIoTPlugin.connect(
        device.ssid,
        bssid: device.bssid,
        password: "2NyTf21=",
        joinOnce: true,
        security: NetworkSecurity.WPA,
        withInternet: false,
      );
      String? connected_ssid = await WiFiForIoTPlugin.getSSID();
      if (connected && connected_ssid != null && connected_ssid == device.ssid) {
        await WiFiForIoTPlugin.forceWifiUsage(true);

        await Future.delayed(Duration(seconds: 2));

        progress.value = 2;
        postDeviceWifi(device, wifi, deviceModel);

        break;
      }
    }
  }

  gen() {
    // remoteRepository.setupDeviceWifi();
  }

  postDeviceWifi(WiFiAccessPoint wifi, Wifi netDevice, Model deviceModel) async {
    progress.value = 3;
    subscriptionScan?.cancel();

    await Future.delayed(Duration(seconds: 2), () {});

    ApiResult<http.Response> response = await remoteRepository.setupDeviceWifi(netDevice, deviceModel.name ?? "");
    switch (response.status) {
      case ApiStatus.success:
        if (response.data != null) {
          var data = jsonDecode(response.data!.body);
          // print(response.data!);
          if (data["status"] == "received") {
            progress.value = 5;
            // await WiFiForIoTPlugin.removeWifiNetwork(wifi.ssid);
            await WiFiForIoTPlugin.disconnect();
            // postDeviceSp();
            await Future.delayed(Duration(seconds: 3), () {});
            progress.value = 6;
            isConnecting.value = false;
            isConnected.value = true;
            subscriptionScan?.cancel();

            if (useWifi && prevWifi.ssid != null) {
               try{

              await WiFiForIoTPlugin.setEnabled(true);
              await Future.delayed(Duration(seconds: 3), () {});

              for(int i = 0 ; i <3 ; i++){

                 await WiFiForIoTPlugin.findAndConnect(prevWifi.ssid!,
                     password: prevWifi.password,  withInternet: true,timeoutInSeconds: 20,joinOnce: true);
                 if(await WiFiForIoTPlugin.isConnected()){
                   break;
                 }
                 await Future.delayed(Duration(seconds: 3), () {});

              }
               }catch(e){
                 print(e);
               }
              // await showModalBottomSheet(
              //     context: Get.context!,
              //     elevation: 20,
              //     backgroundColor: white,
              //     useSafeArea: true,
              //     isScrollControlled: true,
              //     builder: (context) {
              //       return connectToPrevWifi();
              //     });
            }
            await WiFiForIoTPlugin.forceWifiUsage(useWifi);
            await Future.delayed(Duration(seconds: 3), () {});

            if (isUpdate) {
              updateDevice(data["mac"]);
            } else {
              addDevice(data["mac"], deviceModel);
            }
            return;
          }
        }
        break;
      case ApiStatus.failure:
        await WiFiForIoTPlugin.disconnect();

        break;
      case null:
        await WiFiForIoTPlugin.disconnect();

      // TODO: Handle this case.
    }
  }

  addDevice(String mac, Model deviceModel) async {
    Profile profile = Profile(mac: mac, model: deviceModel.name);

    if (deviceLabelController.text.length > 2) {
      profile.label = deviceLabelController.text;
    }
    if (devicePhoneController.text.length == 11) {
      profile.phone = devicePhoneController.text;
    }
    ApiResult<dio.Response> result = await remoteRepository.addDevice(profile, user!.id!);
    switch (result.status) {
      case ApiStatus.success:
        if (result.data != null && result.data!.data["success"]) {
          progress.value = 7;
          Get.offAll(() => Splash());
          MyRouter().routeIntro();
          CustomSnackBar(status: SnackStatus.success, text: 'دستگاه با موفقیت ثبت شد');
          // print("Device Added Successfully!");
        }

        break;
      case ApiStatus.failure:
        // if (result.error != null && (result.error!.message! as String).contains("duplicate key value violates unique constraint \"devices_mac_key\"")) {
        // getMyDevices(supabase.auth.currentUser!.id);
        // }
        // print("Device Add Failed!");
        state.value = WifiSearchState.searching;
        CustomSnackBar(status: SnackStatus.error, text: "یک خطا رخ داده است");

        // TODO: Handle this case.
        break;
      case null:
        isConnecting.value = false;

        if (kDebugMode) print("Device Add Failed!");

        // TODO: Handle this case.
        break;
    }
  }

  updateDevice(String mac) async {
    Profile profile = Profile(
      mac: mac,
    );
    ApiResult<dio.Response> result = await remoteRepository.updateDevice(profile, user!.id!);
    switch (result.status) {
      case ApiStatus.success:
        if (result.data != null && result.data!.data["success"]) {
          progress.value = 7;
          MyRouter().routeIntro();
          CustomSnackBar(status: SnackStatus.success, text: 'دستگاه با موفقیت ثبت شد');
          if (kDebugMode) print("Device Added Successfully!");
        }

        break;
      case ApiStatus.failure:
        // if (result.error != null && (result.error!.message! as String).contains("duplicate key value violates unique constraint \"devices_mac_key\"")) {
        // getMyDevices(supabase.auth.currentUser!.id);
        // }
        if (kDebugMode) print("Device Add Failed!");
        state.value = WifiSearchState.searching;

        // TODO: Handle this case.
        break;
      case null:
        isConnecting.value = false;

        if (kDebugMode) print("Device Add Failed!");

        // TODO: Handle this case.
        break;
    }
  }

  Widget connectToPrevWifi() {
    return MyBottomSheet(
        title: "اتصال وایفای گوشی",
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24),
          child: SizedBox(
            height: 400,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                buildInfo(hPadding: 16, text: "با زدن دکمه تایید به تنظیمات گوشی رفته و در صورت نیاز به مودم وایفای خود متصل شوید"),
              ],
            ),
          ),
        ),
        submit: "تایید",
        onSubmit: () async {
          Get.back();
          await WiFiForIoTPlugin.setEnabled(true, shouldOpenSettings: true);
        });
  }

  Future<List<Map<String, dynamic>>?> getMyDevices(String id) async {
    // ApiResult<List<Map<String, dynamic>>> result = await remoteRepository.getMyDevices(id);
    // switch (result.status) {
    //   case ApiStatus.success:
    //     if (result.data != null) {
    //       MyRouter.routeIntro();
    //       isLoading.value = false;
    //       return result.data!;
    //     }
    //     return null;
    //
    //   case ApiStatus.failure:
    //     isLoading.value = false;
    //     Get.to(SimRegister());
    //     return null;
    //   case null:
    //     isLoading.value = false;
    //
    //     return null;
    // }
  }

  void startBleScan() async {
    // getPermissions();
    // isLoading.value = true;
    // // check platform support and necessary requirements
    // await FlutterBluePlus.startScan(timeout: const Duration(seconds: 4));
    // //  list.value = await WiFiForIoTPlugin.loadWifiList();
    // FlutterBluePlus.scanResults.listen((v) {
    // if(kDebugMode)  print(v);
    //   list.clear();
    //   // list.value = v;
    // });

    isLoading.value = false;
  }

  Future getPermissions() async {
    // var subscription = FlutterBluePlus.adapterState.listen((s) {
    //   if (s == BluetoothAdapterState.off) {
    //     FlutterBluePlus.turnOn();
    //   }
    // if(kDebugMode)  print(s);
    // });
    // try {
    //   await Permission.bluetooth.request();
    // } catch (e) {
    // if(kDebugMode)  print(e.toString());
    // }
    // subscription.cancel();
  }
}
